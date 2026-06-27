resource "aws_instance" "MyFirstInstnace" {
  count         = var.instance_count
  ami           = var.ami
  instance_type = var.instance_type

  tags = {
    Name = "${var.instance_name_prefix}-${count.index}"
  }
}
