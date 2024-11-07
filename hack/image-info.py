#!/usr/bin/env python3

import os
import sys
import yaml
import argparse

def read_image_list(file_path):
    with open(file_path, 'r') as file:
        lines = file.readlines()

    for line in lines:
        line = line.strip()
        if line == '' or line[0] == '#':
            continue

        parts = line.split()
        if len(parts) == 3:
            yield {
                'imageSource': parts[0],
                'imageDestination': parts[1],
                'tag': parts[2]
            }


def read_images_overwrites(filename):
    with open(filename, 'r') as file:
        return yaml.safe_load(file)


def find_overwrite(overwrites, image):
    for o in overwrites.get('images'):
        if o.get('repository') == image['imageDestination'] and o.get('tag') == image['tag']:
           return o.get('targetVersion')


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('imagelist', help='Path to the osc-images.list file')
    parser.add_argument('-o', '--overwrites', help='Path to the images_overwrites.yaml')
    args = parser.parse_args()

    if not os.path.isfile(args.imagelist):
        sys.exit("Image list file not found")

    overwrites = None
    if args.overwrites:
        if not os.path.isfile(args.overwrites):
            sys.exit("Overwrites file not found")
        else:
            overwrites = read_images_overwrites(args.overwrites)

    images = []
    for image in read_image_list(args.imagelist):
        if overwrites:
            overwrite = find_overwrite(overwrites, image)
            if overwrite:
                image['targetVersion'] = overwrite
        images.append(image)

    print(yaml.safe_dump(images, default_flow_style=False, sort_keys=False, explicit_start=True))

if __name__ == '__main__':
    main()
