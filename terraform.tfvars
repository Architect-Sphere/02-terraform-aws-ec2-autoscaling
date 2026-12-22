
aws_region   = "us-east-1"
project_name = "enterprise-ec2"
environment  = "dev"

vpc_project_tag = "enterprise-network"

instance_type = "t3.micro"

min_size         = 2
desired_capacity = 2
max_size         = 4

target_cpu_utilization = 50

health_check_grace_period = 180

allowed_http_cidr = "0.0.0.0/0"
