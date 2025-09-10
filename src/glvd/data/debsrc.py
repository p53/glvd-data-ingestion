# SPDX-License-Identifier: MIT

from __future__ import annotations

import re
from typing import TextIO

from ..database import Debsrc

class BadMatching(Exception):
    def __init__(self, expected, actual):
        self.msg = 'Number of packages by substring match not same as by regex match, '
        self.msg += f'substring: {expected} vs regex: {actual}'
    def __str__(self):
        return self.msg

class DebsrcFile(dict[str, Debsrc]):
    __re = re.compile(r'''
        ^(?:
            Package:\s*(?P<source>[a-z0-9.\-\+]+)(:.*)*
            |
            Version:\s*(?P<version>[A-Za-z0-9.+~:-]+)
            |
            Extra-Source-Only:\s*(?P<eso>yes)
            |
            (?P<eoe>)
            |
            # All other fields
            [A-Za-z0-9-]+:.*
            |
            # Continuation field
            \s+.*
        )$
    ''', re.VERBOSE)

    def _read_source(self, source: str, version: str) -> None:
        self[source] = Debsrc(
            deb_source=source,
            deb_version=version,
        )

    def read(self, f: TextIO) -> None:
        expected_num_packages = 0
        regex_num_packages= 0
        current_source = current_version = None

        def finish():
            if current_source and current_version:
                self._read_source(current_source, current_version)

        for line in f.readlines():
            try:
                line.index('Package:')
                expected_num_packages+=1
            except ValueError as e:
                pass

            if match := self.__re.match(line):
                if i := match['source']:
                    current_source = i
                    regex_num_packages += 1
                elif i := match['version']:
                    current_version = i
                elif match['eso']:
                    current_source = current_version = None
                elif match['eoe'] is not None:
                    finish()
                    current_source = current_version = None
            else:
                raise RuntimeError(f'Unable to read line: {line}')

        if expected_num_packages != regex_num_packages:
            raise BadMatching(expected_num_packages, regex_num_packages)

        finish()

if __name__ == '__main__':
    import sys

    d = DebsrcFile()
    with open(sys.argv[1]) as f:
        d.read(f)

    for entry in d.values():
        print(f'{entry!r}')
