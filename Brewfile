root = File.dirname(File.realpath(__FILE__))
lists = ["brew/base.Brewfile"]
lists << "work/Brewfile" if File.file?(File.join(root, ".local/work-enabled"))

lists.each do |relative|
  path = File.join(root, relative)
  raise "Missing #{path}. Restore the Brewfile before syncing packages." unless File.file?(path)
  instance_eval(File.read(path), path)
end
