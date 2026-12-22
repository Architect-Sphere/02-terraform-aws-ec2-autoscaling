
resource "aws_launch_template" "app" {
  name_prefix   = "${var.project_name}-lt-"
  image_id      = local.ami_id
  instance_type = var.instance_type

  update_default_version = true

  vpc_security_group_ids = [
    aws_security_group.ec2.id
  ]

  iam_instance_profile {
    name = aws_iam_instance_profile.ec2_profile.name
  }

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  block_device_mappings {
    device_name = "/dev/xvda"

    ebs {
      volume_size           = 8
      volume_type           = "gp3"
      encrypted             = true
      delete_on_termination = true
    }
  }

  user_data = filebase64(
    "${path.module}/user-data/install-nginx.sh"
  )

  tag_specifications {
    resource_type = "instance"

    tags = {
      Name = "${var.project_name}-application-server"
      Tier = "Application"
    }
  }

  tags = {
    Name = "${var.project_name}-launch-template"
  }
}
