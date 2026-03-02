#create a sucurity group
resource "aws_security_group" "sg1" {
    name = "sg1"
    description = "Allow SSH and HTTP traffic"
    vpc_id = "vpc-0c9b8f8e5d9a2b3c4"

    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"] 
    }  
   
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
    
}
#create a ec2 instance and attach security group
resource "aws_instance" "First_instance"{
    ami = "ami-051a31ab2f4d498f5"
    instance_type = "t3.micro"
    subnet_id = "subnet-02fc0fddbd38f4f9e"
    vpc_security_group_ids = [aws_security_group.sg1.id]
    tags = { 
        Name = "websercver1"
    }
}