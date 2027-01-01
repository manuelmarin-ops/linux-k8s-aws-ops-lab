# 01 - Base Linux y endurecimiento

Configuración reproducible para nodos Ubuntu 24.04 LTS antes de desplegar Kubernetes:

- `hardening-nodo.sh`: instala `nftables` y `chrony`, deshabilita acceso SSH de `root` y por contraseña, valida sintaxis (`sshd -t` y `nft -c -f`) y aplica las reglas.
- `nftables.conf`: política por defecto `drop` en `input`, permitiendo tráfico de gestión y puertos de control de Kubernetes únicamente dentro de `LAB_SUBNET` (marcador RFC 5737 `192.0.2.0/24` en el repositorio).

## Uso

    ./hardening-nodo.sh 192.0.2.0/24
