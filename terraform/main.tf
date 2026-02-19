# LANZAMIENTO ec2
resource "aws_launch_template" "rabbitmq" {
  name_prefix   = "lt-rabbitmq-"
  image_id      = "ami-0c7217cdde317cfec" 
  instance_type = "t3.medium"
  key_name      = vockey

  network_interfaces {
    associate_public_ip_address = true
    security_groups             = [aws_security_group.sg_rabbit_nodes.id]
  }
  }
  