require 'byebug'
#!/usr/bin/env ruby

# Challenge: Treasure Hunt
#
# Searches the hunt_dir for files containing "treasure"
#
# Outputs the file path when "treasure" is found
# Example:
# "Found treasure! buried_treasure/swamp/old_crate.txt"
# require 'fileutils'

res = []

def look_for_file(file, text)
  File.foreach(file) do |line|
    if line.include?(text) && File.extname(file) == '.txt'
      return "#{file}"
    end
  end
end

Dir.glob('**/*').each do |entry|
  if File.file? entry
    result = look_for_file(entry, 'treasure')
    res << result if result
  end
end

p res

#variant 2 recursion
#
#
# def file_find(path, res)
#   Dir.foreach(path) do |entry|
#     next if entry == '.' || entry == '..'
#     full_path = File.join(path, entry)

#     if File.directory?(full_path)
#       file_find(full_path, res)
#     else
#       result = look_for_file(full_path, 'treasure')
#       res << result if result
#     end
#   end
# end

# file_find('.', res)
