resource "aws_key_pair" "deployer" {
  key_name   = "terra-automate-key"
  public_key = file("/home/abdul/.ssh/terra-key.pub")
}

resource "aws_default_vpc" "default" {

}
resource "aws_security_group" "Wanderweb-sg" {
  name        = "Wanderweb-sg"
  description = "Allow SSH, HTTP and HTTPS"
  vpc_id      = aws_default_vpc.default.id

  #inbound rules
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "port 443 allow"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  #outbound rules
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow all outbound traffic"
  }

  tags = {
    Name = "Wanderweb-sg"
  }
}


resource "aws_instance" "Wander-inst" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  key_name               = aws_key_pair.deployer.key_name
  vpc_security_group_ids = [aws_security_group.Wanderweb-sg.id]
  tags = {
    Name = "Wanderlust-web"
  }
  root_block_device {
    volume_size = var.ec2_root_storage_size
    volume_type = "gp3"
  }
}
