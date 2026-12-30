
# CEK
# keytool -list -v -keystore wildcard.pfx -storetype PKCS12
# openssl s_client -connect dbgis.planologi.kehutanan.go.id:443 -showcerts

# docker exec -it WEBADAPTOR curl -vk https://dbgis.planologi.kehutanan.go.id/portal/sharing/rest?f=json
# Pesan self-signed certificate in certificate chain (19) harus hilang 

openssl pkcs12 -export -out wildcard.pfx \
    -inkey privkey1.pem \
    -in cert1.pem \
    -certfile chain1.pem \
    -name "tomcat" \
    -passout pass:changeit
