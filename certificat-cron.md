```
crontab -e
```


```
0 3 * * * docker run --rm --network host -v "/opt/gateway/html:/var/www/html" -v "/opt/gateway/certs:/etc/letsencrypt" certbot/certbot renew --webroot -w /var/www/html && docker exec gateway-nginx-1 nginx -s reload
```
