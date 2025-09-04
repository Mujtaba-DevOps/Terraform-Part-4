# --- Security Group ---
resource "aws_security_group" "my_sg" {

    name = "my-vpc-sg"
    description = "this will add a vpc genrated Security group"                                      
    vpc_id = module.vpc.vpc_id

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

    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
  }
}

# --- EC2 Instance ---
resource "aws_instance" "my_ec2" {
    ami                         = "ami-00ca32bbc84273381" # Amazon Linux us-east-1
    instance_type               = "t2.micro"
    subnet_id                   = module.vpc.public_subnets[0] # pick first public subnet
    vpc_security_group_ids      = [aws_security_group.my_sg.id]
    associate_public_ip_address = true
    key_name                    = "devops-key" 
    tags = {
        Name = "my-test-vpc-ec2"
    }
}