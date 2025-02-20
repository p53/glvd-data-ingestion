# Function to convert the package list format
convert_osc_images() {

    # Path to the file containing image names, maybe use /usr/local/src ?
    file_path="$1"

    # Loop through each line in the file
    while IFS= read -r line; do

      osc_image=$( echo ${line} | awk '{print $1}')
      osc_tag=$( echo ${line} | awk '{print $2}')

      echo "Downloading manifest for: $osc_image"
      curl -s https://obs.eu-de.otc.t-systems.com/osc-gardenlinux-release/${osc_image}.manifest > gardenlinux-packages/${osc_image}_tmp

      local input_file="gardenlinux-packages/${osc_image}_tmp"

      ## remove suffix "-tmp"
      local output_file=$(echo $input_file | awk -F "_" '{print $1}')

      ## Clear the output file to start fresh - maybe not necessary as far as job start from fresh, but just to be sure
      > "$output_file"

      ## Loop through each line of the input file
      while IFS= read -r line
      do
        # Use awk to split the line by space and extract the package and version
        package=$(echo "$line" | awk '{print $1}')
        version=$(echo "$line" | awk '{print $2}')

        # Output the formatted result to the output file
        echo "Package: $package" >> "$output_file"
        echo "Version: $version" >> "$output_file"
        echo "" >> "$output_file"  # Add a blank line between entries
      done < "$input_file"

      echo "Conversion complete. Check the output in '$output_file'."

      echo "Run data ingestion (ingest-debsrc - gardenlinux $osc_image)"
      python3 -m glvd.cli.data.ingest_debsrc gardenlinux $osc_image gardenlinux-packages/${osc_image}

    done < $file_path
}