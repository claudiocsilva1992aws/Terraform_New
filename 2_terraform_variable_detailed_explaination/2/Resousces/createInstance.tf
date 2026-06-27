resource "aws_instance" "MyFirstInstnace" {
  ami                    = lookup(var.AMIS, var.AWS_REGION)
  instance_type          = var.instance_type
  vpc_security_group_ids = [var.Security_Group[0]]

  tags = {
    Name = var.instance_name
  }
}
