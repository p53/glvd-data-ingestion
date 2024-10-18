import yaml

def read_image_list(file_path):
    with open(file_path, 'r') as file:
        lines = file.readlines()
    
    images = []
    for line in lines:
        parts = line.strip().split()
        if len(parts) == 3:
            image_dict = {
                'imageSource': parts[0],
                'imageDestination': parts[1],
                'version': parts[2]
            }
            images.append(image_dict)
    
    return images

def write_yaml(images, output_file):
    with open(output_file, 'w') as file:
        for image in images:
            yaml.dump([image], file, default_flow_style=False, sort_keys=False)
            file.write('---\n')

def main():
    image_list_path = 'osc-images.list'
    output_yaml_path = 'osc-images.yaml'
    images = read_image_list(image_list_path)
    write_yaml(images, output_yaml_path)
    print(f"YAML file '{output_yaml_path}' has been created successfully.")

if __name__ == '__main__':
    main()
