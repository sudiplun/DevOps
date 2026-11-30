[debian]
${DEBIAN_HOST} ansible_user=${SSH_DEBIAN_USER} ansible_port=${SSH_PORT} ansible_ssh_private_key_file=${SSH_KEY_DEBIAN}

[rhel]
${RHEL_HOST} ansible_user=${SSH_RHEL_USER} ansible_port=${SSH_PORT} ansible_ssh_private_key_file=${SSH_KEY_RHEL}
