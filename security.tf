
# Private Application Security Group

resource "aws_security_group" "private_workload" {
  name        = "${var.project_name}-private-workload-sg"
  description = "Security group for private application workloads"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "Internal application communication"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = [var.allowed_application_cidr]
  }

  egress {
    description = "Outbound connectivity"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-private-sg"
  }
}

# VPC Endpoint Security Group

resource "aws_security_group" "endpoint" {
  name        = "${var.project_name}-endpoint-sg"
  description = "Security group for interface endpoints"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "HTTPS from private workloads"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    security_groups = [
      aws_security_group.private_workload.id
    ]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-endpoint-sg"
  }
}
