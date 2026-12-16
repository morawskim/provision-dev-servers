.PHONY: vagrant
vagrant:
	ansible-playbook -i ./inventory.yml --limit vagrant -e ansible_home=/home/vagrant ./playbook.yml
