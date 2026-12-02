locals {
  instances = {
    web-01 = {
      subnet_id         = aws_subnet.private_a.id
      security_group_id = aws_security_group.web.id
    }
    web-02 = {
      subnet_id         = aws_subnet.private_b.id
      security_group_id = aws_security_group.web.id
    }
    db-01 = {
      subnet_id         = aws_subnet.private_c.id
      security_group_id = aws_security_group.database.id
    }
    db-02 = {
      subnet_id         = aws_subnet.private_d.id
      security_group_id = aws_security_group.database.id
    }

  }
}


resource "aws_instance" "servers" {

  for_each = local.instances

  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  subnet_id              = each.value.subnet_id
  vpc_security_group_ids = [each.value.security_group_id]


  iam_instance_profile = aws_iam_instance_profile.ec2_profile.name

  associate_public_ip_address = false


  user_data = each.key == "web-01" || each.key == "web-02" ? templatefile("${path.module}/user-data.sh", {}) : null

  user_data_replace_on_change = true

  root_block_device {
    volume_size = 8
    volume_type = "gp3"
    encrypted   = true
  }

  tags = {
    Name        = each.key
    Environment = "production"
  }





}