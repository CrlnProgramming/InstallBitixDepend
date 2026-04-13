#!/bin/bash
set -e
set -x

#============forCentOS9=============
dnf clean all && dnf update -y
wget http://repo.bitrix.info/dnf/bitrix-env-9.sh && chmod +x bitrix-env-9.sh && ./bitrix-env-9.sh
#wget http://repo.bitrix.info/dnf/bitrix-env-9.sh && chmod +x bitrix-env-9.sh && ./bitrix-env-9.sh -s -p -H your.domain.com -P -M 'YourStrongMySQLRootPass'

cd /home/bitrix/www/ & curl -sLO https://www.1c-bitrix.ru/download/scripts/bitrixsetup.php

#==========pipeline============
