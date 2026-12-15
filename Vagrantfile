Vagrant.configure("2") do |config|
  config.vm.box = "generic/debian12"
  config.vm.box_version = "4.3.12"

  config.vm.provision "file", source: "/Users/marcobucci/Documents/prog/obs-headlamp.yaml", destination: "/home/vagrant/obs-headlamp.yaml"
  config.vm.provision "file", source: "/Users/marcobucci/Documents/prog/playbook.yaml", destination: "/home/vagrant/playbook.yaml"
  
  config.vm.provision "shell", inline: <<-SHELL
    apt-get update
    apt-get install -y ansible
    ansible-playbook /home/vagrant/playbook.yaml
  SHELL

end

