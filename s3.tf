resource "aws_s3_bucket" "my_bucket" {
	
	bucket = var.s3_bucket_name

	tags = {
		Name = "My-s3-bucket"
	}
}
	resource "aws_s3_bucket_versioning" "versioning" {
		bucket = aws_s3_bucket.my_bucket.id

		versioning_configuration {
			status = "Enabled"
		}
	}

	resource "aws_s3_bucket_server_side_encryption_configuration" "encryption" {

		bucket = aws_s3_bucket.my_bucket.id

		rule{

			apply_server_side_encryption_by_default {
				sse_algorithm = "AES256"
			}
		}
	}

	resource "aws_s3_object" "upload_file"{

		bucket = aws_s3_bucket.my_bucket.id
		key = "main.tf"
		source = "${path.module}/main.tf"

		etag = filemd5("${path.module}/main.tf")
	}