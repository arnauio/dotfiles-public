root = File.dirname(File.realpath(__FILE__))
lists = ["brew/base.Brewfile"]
personal = File.file?(File.join(root, ".local/personal-enabled"))
work = File.file?(File.join(root, ".local/work-enabled"))
raise "Select only one machine profile in .local/" if personal && work
lists << "brew/personal.Brewfile" if personal
lists << "work/Brewfile" if work

lists.each do |relative|
  path = File.join(root, relative)
  raise "Missing #{path}. Restore the Brewfile before syncing packages." unless File.file?(path)
  instance_eval(File.read(path), path)
end
