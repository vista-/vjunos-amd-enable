#!/usr/bin/env bash

virt-edit -a /vJunos.qcow2 /home/pfe/junos/start-junos.sh -e 's@CPU_FLAG=.*@CPU_FLAG=\$(cat /proc/cpuinfo | grep -ci "vmx\\|svm")@'
