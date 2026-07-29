

resource "aws_launch_template" "web_server" {

  name_prefix            = "${var.project_name}-"
  image_id               = data.aws_ami.amazon_linux.id
  instance_type          = var.instance_type
  update_default_version = true

  vpc_security_group_ids = [
    aws_security_group.web_server_sg.id
  ]

  user_data = base64encode(file("${path.module}/userdata.sh"))


  monitoring {
    enabled = true
  }

  tag_specifications {

    resource_type = "instance"

    tags = {
      Name        = "${var.project_name}-web-server"
      Environment = var.environment
    }
  }

  tags = {
    Name = "${var.project_name}-launch-template"
  }
}