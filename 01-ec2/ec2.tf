resource "aws_instance" "web" {
    instance_type = "t3.micro"
    ami           = "ami-0055977a6e828a4f4"
    subnet_id     = "subnet-048a967ae46eb356b"
    vpc_security_group_ids = [aws_security_group.web.id]

    tags = {
        Name = "roboshop-web"
    }
}
resource "aws_security_group" "web" {
    name        = "web"
    description = "Allow TLS inbound traffic and all outbound traffic"
    vpc_id      = "vpc-09b13865c2b75c3c5"

    ingress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
    tags = {
        Name = "roboshop-web"
    }
}