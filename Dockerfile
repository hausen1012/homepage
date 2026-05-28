FROM nginx:alpine

# 安装 envsubst 用于环境变量替换
RUN apk add --no-cache gettext

# 复制模板文件
COPY index.html /usr/share/nginx/html/index.html.template
COPY nginx.conf /etc/nginx/conf.d/default.conf

# 启动时用 sed 替换环境变量（有值则用环境变量，无值则用默认值）
CMD ["/bin/sh", "-c", \
  "cp /usr/share/nginx/html/index.html.template /usr/share/nginx/html/index.html && \
   sed -i \"s/夜影/${NAME:-夜影}/g\" /usr/share/nginx/html/index.html && \
   sed -i \"s/ICP/${ICP:-ICP}/g\" /usr/share/nginx/html/index.html && \
   nginx -g 'daemon off;'"]
