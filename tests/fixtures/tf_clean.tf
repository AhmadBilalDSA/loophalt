# Clean Terraform fixture — no IaC rule may fire.
# The public ACL below is commented out and must stay silent.
# acl = "public-read"
resource "aws_s3_bucket" "uploads" {
  bucket = "my-uploads"
  acl    = "private"
}

resource "aws_route" "public" {
  route_table_id         = "rtb-123"
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = "igw-123"
}

resource "aws_security_group" "web" {
  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_db_instance" "main" {
  engine            = "postgres"
  storage_encrypted = true
}

# A private instance stays silent, and so do the commented-out and
# string-literal occurrences of the public-IP setting.
resource "aws_instance" "private" {
  ami                         = "ami-12345678"
  associate_public_ip_address = false
  # associate_public_ip_address = true
  description                 = "associate_public_ip_address = true"
}

resource "aws_iam_policy" "reader" {
  policy = <<JSON
{
  "Statement": [{
    "Action": "s3:GetObject",
    "Effect": "Allow",
    "Resource": "arn:aws:s3:::my-uploads/*"
  }]
}
JSON
}
# reference, not a literal: reads from a variable or data source
resource "aws_db_instance" "main" {
  password = var.db_password
}

resource "aws_s3_bucket_public_access_block" "safe" {
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# block_public_acls = false
resource "aws_s3_bucket_public_access_block" "commented" {
  bucket = "x"
  # block_public_policy = false
}

resource "aws_lambda_function_url" "safe" {
  function_name      = "f"
  authorization_type = "AWS_IAM"
}

# Public blob access off, commented out, and named only in a string
# must all stay silent, as must the flag on another resource type.
resource "azurerm_storage_account" "safe" {
  name                            = "safestore"
  allow_nested_items_to_be_public = false
  allow_blob_public_access        = false
  # allow_nested_items_to_be_public = true
  description                     = "allow_nested_items_to_be_public = true"
}

resource "azurerm_storage_container" "c" {
  name                            = "c"
  allow_nested_items_to_be_public = true
}
