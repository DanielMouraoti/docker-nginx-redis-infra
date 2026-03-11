FROM debian:12-slim

# instalando o nginx junto com o vim
RUN apt -y update && apt -y install nginx vim

#Redireciona os arquivos de log para a saída padrão do Docker
RUN ln -sf /dev/stdout /var/log/nginx/acess.log \
    && ln -sf /dev/stderr /var/log/nginx/error.log

# expor a porta padrão do servidor web
EXPOSE 80

# Comando que mantém o nginx rodando em primeiro plano
CMD ["nginx", "-g", "daemon off;"] 
