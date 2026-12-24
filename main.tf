resource "aws_instance" "webs" {
	ami           = var.ami
	instance_type = "t3.micro"
	count         = var.ec2_count

	key_name      = aws_key_pair.aws_key.key_name
	vpc_security_group_ids = [aws_security_group.ssh_sg.id]

	provisioner "local-exec" {
   	 command = "echo EC2 Public IP is ${self.public_ip} > instance_ip.txt"
	}


	connection {
	 type = "ssh"
	 user = "ec2-user"
	 private_key = file("C:/Users/Admin/.ssh/id_ed25519")
	 host = aws_instance.webs[0].public_ip
	}

	provisioner "remote-exec" {
    		inline = [
	       	"echo EC2 Public IP is ${self.public_ip} > instance_ip.txt"
	   		 ]
	}

	provisioner	"file" {
		source = "main.tf"
		destination = "/tmp/test.txt"
	}
	
	tags = {
	  Name = "Webserver-${count.index+1}"
	}


}

resource "aws_ebs_volume" "extra_volume" {
		availability_zone = aws_instance.webs[0].availability_zone
		size = 20
		type = "gp3"

		tags = {
		Name = "Extra-ebs-volume"
		}
	}

resource "aws_volume_attachment" "attach_volume" {
	device_name = "/dev/xvdf"
	volume_id	= aws_ebs_volume.extra_volume.id
	instance_id	= aws_instance.webs[0].id
}