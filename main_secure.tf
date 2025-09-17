# Ejemplo seguro de Terraform: bucket S3 privado
# Este recurso crea un bucket S3 con acceso privado y acceso público bloqueado.
# Es seguro porque solo usuarios autenticados pueden acceder al bucket.
resource "aws_s3_bucket" "seguro" {
  bucket = "ejemplo-bucket-privado"
  acl    = "private"
}

resource "aws_s3_bucket_public_access_block" "seguro" {
  bucket = aws_s3_bucket.seguro.id
  block_public_acls   = true
  block_public_policy = true
  ignore_public_acls  = true
  restrict_public_buckets = true
}
