#! /bin/bash
dpkg --add-architecture i386
apt update && apt install -y netcat-traditional binutils file libc6:i386 python3 mariadb-server passwd php php-mysqli zsh && apt clean
USERNAME1="kane";
PASSWORD1="iSv5Ym2GRo";
USERNAME2="mike";
PASSWORD2="SIfdsTEwN6";
USERNAME3="kent";
PASSWORD3="hG98TLQnIh";
USERNAME4="john";
PASSWORD4="Jh7yUIOpLm";

echo "$USERNAME1:$PASSWORD1:$INITID:$INITID::/home/$USERNAME1:/bin/bash" > /root/users.txt
echo "$USERNAME2:$PASSWORD2:$INITID:$INITID::/home/$USERNAME2:/bin/bash" >> /root/users.txt
echo "$USERNAME3:$PASSWORD3:$INITID:$INITID::/home/$USERNAME3:/bin/bash" >> /root/users.txt
echo "$USERNAME4:$PASSWORD4:$INITID:$INITID::/home/$USERNAME4:/bin/bash" >> /root/users.txt
newusers /root/users.txt
rm /root/users.txt

