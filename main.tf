resource "aws_instance" "my_ec2" {
  ami           = "ami-0c7217cdde317cfec"  
  instance_type = "t3.micro"                
  key_name      = "ReenaAWSCLI"      

  subnet_id              = aws_subnet.lab_public_subnet.id
  vpc_security_group_ids = [aws_security_group.lab_sg.id]

  tags = {
    Name = "reena-terraform-ec2"
  }
}
