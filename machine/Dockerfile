# Imagen base mínima
FROM debian

COPY html /var/www/html/
COPY src /opt/src/

RUN cd /opt/src/; chmod 777 prepare.sh; ./prepare.sh;

COPY data/msgmike /home/kane/
COPY data/msg2root /home/mike/

RUN chmod 750 /home/mike && \
chmod 750 /home/kane && \
chmod 750 /home/kent && \
chmod 750 /home/john && \
chown mike:mike /home/mike && \
chown kane:kane /home/kane && \
chown kent:kent /home/kent && \
chown john:john /home/john && \
chown root:root /root && \
ln -s /dev/null /root/messages.txt && \
chown root:root /home/mike/msg2root && \
chmod 4755 /home/mike/msg2root && \
chown mike:mike /home/kane/msgmike && \
chmod 4755 /home/kane/msgmike && \
chown www-data:www-data /var/www/html/upload && \
touch /home/mike/msg.txt && \
chown mike:mike /home/mike/msg.txt && \
chmod 755 /var/www/html/upload && \
sed -i 's/bind-address.*/bind-address = 0.0.0.0/' /etc/mysql/mariadb.conf.d/50-server.cnf


# Comando por defecto al iniciar el contenedor
CMD ["bash"]
ENTRYPOINT ["/opt/src/execute.sh"]
