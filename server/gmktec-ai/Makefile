.PHONY: vm
vm:
	ANSIBLE_ROLES_PATH=$(PWD)/../ansible/roles ansible-playbook -J --ask-become-pass -i ./inventory.yml --limit gmktec-ai ./playbook.yml
