
# Ansible Configuration Management Automations

My Ansible learnings from the basics to advance level explorations which are related to my DevOpsHunter blog.

```bash
git clone https://github.com/BhavaniShekhar/ansible-automations.git
cd ansible-automations
```

Worked examples of Basic learnings included into these Playbooks mostly targeted on Ubuntu as managed machine. Exploring as many as possible modules and roles in the Ansible are covered in this repo.

To run on the killercoda lab you can run the following commands to have Ansible playground ready to use:

```bash
sudo apt update
sudo apt install software-properties-common
sudo add-apt-repository --yes --update ppa:ansible/ansible
sudo apt install ansible
```


1 Start the three node containers with Docker Compose

```bash
cd ansible-automations && bash docker-nodes.sh  
cd /root && (docker compose up -d || docker-compose up -d)
docker ps --filter "name=node-"
```
2. Run the script to generate inventory.ini and ansible.cfg

```bash
/root/generate_inventory.sh
```
Verification: The script prints /root/inventory.ini listing node-1 (8081), node-2 (8082), and node-3 (8083) without errors.

3. Verify reachability across 3 nodes using ping module

```bash
cd /root && ansible all -m ping -o
```
Verification: All three nodes (node-1, node-2, node-3) return SUCCESS with "ping": "pong".

More detailed learnings available on my blog links given here:

## **Ansible Automation**

1. [Ansible Installation on Linux](https://devopshunter.blogspot.com/2021/07/installation-of-ansible-on-centos-7.html)
2. [Ansible Config and inventory setup](https://devopshunter.blogspot.com/2021/12/ansible-inventorylets-do-all-inventory.html)
3. [Writing a playbook](https://devopshunter.blogspot.com/2021/07/ansible-2-writing-playbook.html)
4. [Variables and Facts](https://devopshunter.blogspot.com/2021/12/ansible-variables-and-facts.html)
5. [Package and service Modules](https://devopshunter.blogspot.com/2021/12/ansible-packages-and-service-modules.html)
6. [Ansible task tags to control](https://devopshunter.blogspot.com/2022/11/ansible-tags-controls-tasks.html)
7. [Ansible Modules](https://devopshunter.blogspot.com/2021/07/ansible-3-exploring-with-file-module.html)
8. [Reboot servers](https://devopshunter.blogspot.com/2021/07/ansible-4-reboot-remote-servers.html)
9. [Command examples](https://devopshunter.blogspot.com/2021/08/ansible-5-commands-and-their-examples.html)
10. [Ansible Jinja2 templates](https://devopshunter.blogspot.com/2021/08/ansible-jinja-templates.html)
11. [Ansible host_vars and group_vars](https://devopshunter.blogspot.com/2021/08/asible-hostvars-and-groupvars.html)
12. [Ansible Galaxy](https://devopshunter.blogspot.com/2021/08/ansible-roles-and-ansible-galaxy.html)
13. [Custom roles reusability](https://devopshunter.blogspot.com/2021/08/ansible-custom-roles-reusability.html)
14. [Shell vs Command module](https://devopshunter.blogspot.com/2021/08/ansible-10-shell-vs-command-module.html)
15. [The uri module](https://devopshunter.blogspot.com/2021/08/ansible-11-uri-module-with-examples.html)
16. [Ansible Operators](https://devopshunter.blogspot.com/2021/08/ansible-12-operators.html)
17. [lineinfile blockinfile modules](https://devopshunter.blogspot.com/2021/09/ansible-13-lineinfile-vs-replace-modules.html)
18. [Best Practices](https://devopshunter.blogspot.com/2022/10/ansible-best-practices-tricks-and-tips.html)
