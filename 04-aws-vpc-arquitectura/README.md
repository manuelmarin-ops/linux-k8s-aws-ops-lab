# 04 - Arquitectura VPC Multi-AZ e IAM en AWS

Plantilla declarativa (`vpc-multiaz.yaml`) y política IAM de privilegio mínimo (`iam-least-privilege.json`) con identificadores ficticios (`111122223333`, `lab-ops-ejemplo-datos`):

- **Alta disponibilidad:** subredes públicas y privadas repartidas en dos zonas de disponibilidad con `ALB` público y `Auto Scaling Group` en subredes privadas.
- **Defensa en profundidad:** `AppSecurityGroup` solo acepta TCP `80` desde `AlbSecurityGroup` (*stateful*); `PrivateNacl` aplica filtrado *stateless* a nivel de subred, por lo que incluye puertos efímeros (`1024-65535`) para respuestas.
- **Ahorro de red hacia S3:** `S3GatewayEndpoint` inyecta la ruta por lista de prefijos en `PrivateRouteTable` sin coste por hora ni tráfico por `NAT Gateway`.
