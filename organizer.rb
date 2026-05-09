require 'fileutils'

# 1. Define the directory you want to clean up
# '.' means the current folder where the script is located
target_dir = './my_messy_folder'

# 2. Define the categories and their extensions
# You can add more formats here later!
CATEGORIES = {
  "Images"    => [".jpg", ".jpeg", ".png", ".gif", ".svg"],
  "Documents" => [".pdf", ".docx", ".txt", ".xlsx", ".pptx"],
  "Music"     => [".mp3", ".wav", ".flac"],
  "Videos"    => [".mp4", ".mov", ".avi"],
  "Archives"  => [".zip", ".rar", ".7z"]
}

def organize_files(path)
  # Check if directory exists
  if !Dir.exist?(path)
    puts "Error: Folder '#{path}' not found. Please create it or change the path in the script."
    return
  end

  puts "🧹 Starting the CleanSweep in: #{path}..."

  # 3. Loop through every file in the folder
  Dir.foreach(path) do |filename|
    # Skip directories and the script itself
    next if filename == "." || filename == ".." || filename == "organizer.rb"
    
    file_path = File.join(path, filename)
    next if File.directory?(file_path)

    # 4. Determine the file extension
    extension = File.extname(filename).downcase
    
    # 5. Find which category the file belongs to
    moved = false
    CATEGORIES.each do |category, extensions|
      if extensions.include?(extension)
        dest_dir = File.join(path, category)
        
        # Create the category folder if it doesn't exist
        Dir.mkdir(dest_dir) unless Dir.exist?(dest_dir)
        
        # Move the file
        FileUtils.move(file_path, File.join(dest_dir, filename))
        puts "✅ Moved: #{filename} -> #{category}/"
        moved = true
        break
      end
    end

    puts "❓ Skipped (Unknown type): #{filename}" unless moved
  end

  puts "\n✨ CleanSweep complete!"
end

# Run the program
organize_files(target_dir)