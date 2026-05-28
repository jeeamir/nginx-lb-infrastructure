resource "aws_key_pair" "devops_key" {
    key_name = "devops-key"
    public_key = file("~/.ssh/devops-key.pub")
}

resource "aws_instance" "lb" {
    ami = "ami-067bcf851477ebb78"
    instance_type = var.instance_type
    subnet_id = aws_subnet.public.id
    vpc_security_group_ids = [aws_security_group.lb.id]
    key_name = aws_key_pair.devops_key.key_name
    associate_public_ip_address = true
    availability_zone = var.availability_zone

    tags = {
        Name = "${var.project_name}-lb"
    }
}

resource "aws_instance" "backend1" {
    ami = "ami-067bcf851477ebb78"
    instance_type = var.instance_type
    subnet_id = aws_subnet.private.id
    vpc_security_group_ids = [aws_security_group.backend.id]
    key_name = aws_key_pair.devops_key.key_name
    associate_public_ip_address = false

    availability_zone = var.availability_zone


    tags = {
        Name = "${var.project_name}-backend1"
    }
}

resource "aws_instance" "backend2" {
    ami = "ami-067bcf851477ebb78"
    instance_type = var.instance_type
    subnet_id = aws_subnet.private.id
    vpc_security_group_ids = [aws_security_group.backend.id]
    key_name = aws_key_pair.devops_key.key_name
    associate_public_ip_address = false

    availability_zone = var.availability_zone


    tags = {
        Name = "${var.project_name}-backend2"
    }
}

