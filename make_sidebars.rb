MAX_OFFSET = 1

# Read the base sidebar
base_sidebar = File.read("_Sidebar.md")

# Create the correct Sidebar in Each directory
Dir.foreach(".") do |dir|
  if dir[0] != '.' and File.directory?(dir)
    puts "Creating sidebar for #{dir}"
    file_data = nil
    found_filename = nil
    Dir.foreach(dir) do |filename|
      if filename[0] != '_' and filename[0] != '.' and filename[-3..-1] == '.md'
        puts "  Found #{filename}"
        found_filename = filename
        file_data = File.read(File.join(dir, filename))
        break
      end
    end

    if file_data
      page_sidebar = found_filename.gsub("-", " ")[0..-4] + "\n"
      in_code_block = false
      first = true
      offset = 1
      file_data.each_line do |line|
        if line =~ /^\s*```.*```/
          # Inline code block - skip
        elsif line =~ /^\s*```/
          in_code_block = !in_code_block
        elsif line =~ /^\s*(#+) (.*)/ and !in_code_block
          if first
            offset = $1.length
            first = false
          end
          current_offset = $1.length - offset
          current_offset = 0 if current_offset < 0
          current_offset = MAX_OFFSET if current_offset > MAX_OFFSET
          page_sidebar << "#{(" " * (current_offset * 4))}* [#{$2}](##{$2.downcase.strip.gsub(" ", "-")})\n"
        end
      end

      # Create _Sidebar.md for this directory
      File.open(File.join(dir, "_Sidebar.md"), "w") do |file|
        file.write(base_sidebar + "\n" + page_sidebar)
      end
    else
      puts "No files found for #{dir}"
    end
  end
end
