# Ejemplo inseguro de Terraform: bucket S3 público
# Este recurso crea un bucket S3 con acceso público habilitado.
# ¡Esto es inseguro porque cualquier persona en Internet puede leer y escribir en el bucket!
resource "aws_s3_bucket" "inseguro" {
  bucket = "ejemplo-bucket-publico"
  acl    = "public-read"
}

resource "aws_s3_bucket_public_access_block" "inseguro" {
  bucket = aws_s3_bucket.inseguro.id
  block_public_acls   = false
  block_public_policy = false
  ignore_public_acls  = false
  restrict_public_buckets = false
}
