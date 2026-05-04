# Development Environment Variables
aws_region    = "us-east-1"
project_name  = "web-platform"
environment   = "dev"

vpc_cidr             = "10.0.0.0/16"
public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnet_cidrs = ["10.0.3.0/24", "10.0.4.0/24"]

instance_type    = "t3.micro"
db_instance_class = "db.t3.micro"
db_name          = "appdb"

min_instances = 1
max_instances = 2

alarm_email = "chinzorig11222@gmail.com"
