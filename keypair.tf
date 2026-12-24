resource "aws_key_pair" "aws_key" {
	key_name = "aws_tf"
	public_key = file("C:/Users/Admin/.ssh/id_ed25519.pub")
}