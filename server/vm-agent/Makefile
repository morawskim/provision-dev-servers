.PHONY: vagrant
vagrant:
	ansible-playbook -J -i ./inventory.yml --limit vagrant -e ansible_home=/home/vagrant ./playbook.yml

.PHONY: vm
vm:
	ansible-playbook -J -i ./inventory.yml --limit vm ./playbook.yml
