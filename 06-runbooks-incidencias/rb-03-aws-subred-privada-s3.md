# RB-03: Corte de acceso a S3 desde subred privada en AWS

## Síntoma
Una instancia EC2 en subred privada recibe *timeout* o `AccessDenied` al acceder a un bucket S3 sin pasar por `NAT Gateway`.

## Comprobación
1. Verificar que existe el `Gateway VPC Endpoint` (`com.amazonaws.<region>.s3`) en estado `Available`.
2. Comprobar que la tabla de rutas asociada a la subred privada incluye la ruta con lista de prefijos (`pl-...`) apuntando al endpoint (`vpce-...`).
3. Revisar salida en `Security Group` y reglas *stateless* de la `NACL` (puertos efímeros `1024-65535` de entrada para el tráfico de retorno).
4. Si devuelve `AccessDenied` (no *timeout*), revisar tres políticas a la vez: política IAM del rol de la instancia, política del `VPC Endpoint` y política del bucket S3 (más permisos KMS si el objeto usa `SSE-KMS`).
