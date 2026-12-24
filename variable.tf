variable "ami" {
	type = string
	default = "ami-038d9ed45b4acbc36"
}
variable "AWS_ACCESS_KEY" {
	type = string
}

variable "AWS_SECRET_KEY" {
	type = string
	sensitive = true
}

variable "AWS_REGION" {
	type = string
	default = "ap-southeast-2"
}

variable "ec2_count" {
    type = number
	default = 1
}

variable "s3_bucket_name" {
	type = string
}