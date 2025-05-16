# SPDX-License-Identifier: MIT

from __future__ import annotations

from collections.abc import Collection

from ..database import DistCpe


class DistCpeMapper:
    cpe_vendor: str
    cpe_product: str

    def __call__(self, codename: str) -> DistCpe:
        raise NotImplementedError

    @staticmethod
    def keys() -> Collection[str]:
        return {
            'debian',
            'gardenlinux',
        }

    @staticmethod
    def new(match: str) -> DistCpeMapper:
        return {
            'debian': DistCpeMapperDebian,
            'gardenlinux': DistCpeMapperGardenlinux,
        }[match]()


class DistCpeMapperDebian(DistCpeMapper):
    cpe_vendor = 'debian'
    cpe_product = 'debian_linux'

    def __call__(self, codename: str) -> DistCpe:
        version: str = {
            'woody': '3.0',
            'sarge': '3.1',
            'etch': '4.0',
            'lenny': '5.0',
            'squeeze': '6.0',
            'wheezy': '7',
            'jessie': '8',
            'stretch': '9',
            'buster': '10',
            'bullseye': '11',
            'bookworm': '12',
            'trixie': '13',
            'forky': '14',
            '': '',
        }[codename]
        return DistCpe(
            cpe_vendor='debian',
            cpe_product='debian_linux',
            cpe_version=version,
            deb_codename=codename,
        )

class DistCpeMapperGardenlinux(DistCpeMapper):
    cpe_vendor = 'osc'
    cpe_product = 'gardenlinux'

    def __call__(self, codename: str) -> DistCpe:
        version: str = {
            'kvm-cilium-k3s-1435.0-4a8f67f4': 'kvm-cilium-k3s-1435.0-4a8f67f4',
            'kvm-gardener-1435.0-4a8f67f4': 'kvm-gardener-1435.0-4a8f67f4',
            'kvm-cg2epc-gardener-1435.0-4a8f67f4': 'kvm-cg2epc-gardener-1435.0-4a8f67f4',
            'metal-cilium-k3s-osc-vhost-1435.0-4a8f67f4': 'metal-cilium-k3s-osc-vhost-1435.0-4a8f67f4',
            'metal-cilium-k3s-osc-1435.0-4a8f67f4': 'metal-cilium-k3s-osc-1435.0-4a8f67f4',
            'kvm-cilium-k3s-1461.0-e82c34ca': 'kvm-cilium-k3s-1461.0-e82c34ca',
            'kvm-gardener-1461.0-e82c34ca': 'kvm-gardener-1461.0-e82c34ca',
            'kvm-cg2epc-gardener-1461.0-e82c34ca': 'kvm-cg2epc-gardener-1461.0-e82c34ca',
            'metal-cilium-k3s-osc-vhost-1461.0-e82c34ca': 'metal-cilium-k3s-osc-vhost-1461.0-e82c34ca',
            'metal-cilium-k3s-osc-1461.0-e82c34ca': 'metal-cilium-k3s-osc-1461.0-e82c34ca',
            'kvm-cilium-k3s-1504.0-6aac186b': 'kvm-cilium-k3s-1504.0-6aac186b',
            'kvm-gardener-1504.0-6aac186b': 'kvm-gardener-1504.0-6aac186b',
            'kvm-cg2epc-gardener-1504.0-6aac186b': 'kvm-cg2epc-gardener-1504.0-6aac186b',
            'metal-cilium-k3s-osc-vhost-1504.0-6aac186b': 'metal-cilium-k3s-osc-vhost-1504.0-6aac186b',
            'metal-cilium-k3s-osc-1504.0-6aac186b': 'metal-cilium-k3s-osc-1504.0-6aac186b',
            'kvm-cilium-k3s-1510.0-0eb2d8b0': 'kvm-cilium-k3s-1510.0-0eb2d8b0',
            'kvm-gardener-1510.0-0eb2d8b0': 'kvm-gardener-1510.0-0eb2d8b0',
            'kvm-cg2epc-gardener-1510.0-0eb2d8b0': 'kvm-cg2epc-gardener-1510.0-0eb2d8b0',
            'metal-cilium-k3s-osc-vhost-1510.0-0eb2d8b0': 'metal-cilium-k3s-osc-vhost-1510.0-0eb2d8b0',
            'metal-cilium-k3s-osc-1510.0-0eb2d8b0': 'metal-cilium-k3s-osc-1510.0-0eb2d8b0',
            'kvm-cilium-k3s-1569.0-5a8afbfa': 'kvm-cilium-k3s-1569.0-5a8afbfa',
            'kvm-gardener-1569.0-5a8afbfa': 'kvm-gardener-1569.0-5a8afbfa',
            'kvm-cg2epc-gardener-1569.0-5a8afbfa': 'kvm-cg2epc-gardener-1569.0-5a8afbfa',
            'metal-cilium-k3s-osc-vhost-1569.0-5a8afbfa': 'metal-cilium-k3s-osc-vhost-1569.0-5a8afbfa',
            'metal-cilium-k3s-osc-1569.0-5a8afbfa': 'metal-cilium-k3s-osc-1569.0-5a8afbfa',
            'kvm-cilium-k3s-1605.0-490ed850': 'kvm-cilium-k3s-1605.0-490ed850',
            'kvm-gardener-1605.0-490ed850': 'kvm-gardener-1605.0-490ed850',
            'metal-cilium-k3s-osc-vhost-1605.0-490ed850': 'metal-cilium-k3s-osc-vhost-1605.0-490ed850',
            'metal-cilium-k3s-osc-1605.0-490ed850': 'metal-cilium-k3s-osc-1605.0-490ed850',
            'kvm-cilium-k3s-1721.0-9802b525': 'kvm-cilium-k3s-1721.0-9802b525',
            'kvm-gardener-1721.0-9802b525': 'kvm-gardener-1721.0-9802b525',
            'metal-cilium-k3s-osc-ucode-vhost-1721.0-9802b525' : 'metal-cilium-k3s-osc-ucode-vhost-1721.0-9802b525',
            'metal-cilium-k3s-osc-ucode-1721.0-9802b525' : 'metal-cilium-k3s-osc-ucode-1721.0-9802b525',
            'metal-cilium-k3s-osc-router-ucode-1721.0-9802b525' : 'metal-cilium-k3s-osc-router-ucode-1721.0-9802b525',
        }[codename]
        return DistCpe(
            cpe_vendor='osc',
            cpe_product='gardenlinux',
            cpe_version=codename,
            deb_codename=codename,
        )
