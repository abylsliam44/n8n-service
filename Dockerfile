FROM n8nio/n8n:latest
VOLUME /home/node/.n8n
EXPOSE 5678
CMD ["start"]
