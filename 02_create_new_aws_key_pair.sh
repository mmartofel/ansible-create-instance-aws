ansible-playbook \
    -e ansible_python_interpreter=./venv/bin/python \
    -e key_name=ansible_key_rhel \
       create_new_aws_key_pair.yaml