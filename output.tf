output "public_ip" {
	value = aws_instance.webs[*].public_ip
}

output "private_ip" {
	value = aws_instance.webs[*].private_ip
}

output "s3_bucket_name" {
  value = aws_s3_bucket.my_bucket.bucket
}

output "s3_bucket_arn" {
  value = aws_s3_bucket.my_bucket.arn
}