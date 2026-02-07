resource "aws_security_group" "ec2_sg" {
  vpc_id = var.vpc_id

  ingress {
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [var.alb_sg_id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "this" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.private_subnet
  key_name               = var.key_name          # ✅ PEM attached
  iam_instance_profile   = var.iam_profile
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]

  user_data = templatefile("${path.module}/user_data.sh", {
    NODE_ENV = var.node_env
  })
}

resource "aws_lb_target_group_attachment" "attach" {
  target_group_arn = var.tg_arn
  target_id        = aws_instance.this.id
  port             = 80
}
