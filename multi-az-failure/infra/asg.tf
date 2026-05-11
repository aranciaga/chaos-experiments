resource "aws_autoscaling_group" "lab" {
  name                = "fis-lab-asg"
  min_size            = 3
  max_size            = 6
  desired_capacity    = 3
  health_check_grace_period = 30
  vpc_zone_identifier = [aws_subnet.az_a.id, aws_subnet.az_b.id, aws_subnet.az_c.id]

  tag {
    key                 = "Name"
    value               = "fis-lab-instance"
    propagate_at_launch = true
  }

  launch_template {
    id      = aws_launch_template.lab.id
    version = "$Latest"
  }

  target_group_arns = [aws_lb_target_group.lab.arn]
}

resource "aws_launch_template" "lab" {
  name_prefix   = "fis-lab-"
  image_id      = "ami-0c02fb55956c7d316" # Amazon Linux 2
  instance_type = "t3.micro"

  network_interfaces {
    associate_public_ip_address = true
    security_groups             = [aws_security_group.ec2.id]
  }

  user_data = base64encode(<<-EOF
    #!/bin/bash
    amazon-linux-extras install -y nginx1
    echo "<h1>$(hostname) - $(curl -s http://169.254.169.254/latest/meta-data/placement/availability-zone)</h1>" > /usr/share/nginx/html/index.html
    systemctl start nginx
  EOF
  )
}

