# ----------------------------
# VPC
# ----------------------------
resource "aws_vpc" "test" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "test-vpc"
  }
}

# ----------------------------
# Subnet 1
# ----------------------------
resource "aws_subnet" "subnet1" {
  vpc_id            = aws_vpc.test.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "subnet-1"
  }
}

# ----------------------------
# Subnet 2
# ----------------------------
resource "aws_subnet" "subnet2" {
  vpc_id            = aws_vpc.test.id
  cidr_block        = "10.0.2.0/24"
  availability_zone = "us-east-1b"

  tags = {
    Name = "subnet-2"
  }
}

# ----------------------------
# Security Group
# ----------------------------
resource "aws_security_group" "rds_sg" {
  name        = "rds-sg"
  description = "Allow MySQL"
  vpc_id      = aws_vpc.test.id

  ingress {
    from_port   = 3306
    to_port     = 3306
    protocol    = "tcp"

    # Change this to your IP in production
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "rds-sg"
  }
}

# ----------------------------
# DB Subnet Group
# ----------------------------
resource "aws_db_subnet_group" "default" {
  name = "test-subnet-group"

  subnet_ids = [
    aws_subnet.subnet1.id,
    aws_subnet.subnet2.id
  ]

  tags = {
    Name = "test-subnet-group"
  }
}

# ----------------------------
# RDS Instance
# ----------------------------
resource "aws_db_instance" "testdb" {

  identifier = "testdb"

  engine = "mysql"

  allocated_storage = 20
  storage_type      = "gp3"

  instance_class = "db.t3.micro"

  db_name  = "testdb"
  username = "admin"
  password = "Password123"

  db_subnet_group_name   = aws_db_subnet_group.default.name
  vpc_security_group_ids = [aws_security_group.rds_sg.id]

  publicly_accessible = false

  skip_final_snapshot     = true
  backup_retention_period = 7

  tags = {
    Name = "test-rds"
  }
}

resource "aws_db_instance" "replica" {
  identifier             = "testdb-replica"

  replicate_source_db    = aws_db_instance.testdb.arn

  instance_class         = "db.t3.micro"

  publicly_accessible    = false

  skip_final_snapshot    = true
}

resource "aws_security_group" "redis_sg" {
  name        = "redis-sg"
  description = "Allow Redis traffic"
  vpc_id      = aws_vpc.test.id

  ingress {
    from_port   = 6379
    to_port     = 6379
    protocol    = "tcp"

    # For demo purposes only.
    # In production, allow only your EC2/application security group.
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "redis-sg"
  }
}

resource "aws_elasticache_subnet_group" "redis_subnet_group" {
  name = "redis-subnet-group"

  subnet_ids = [
    aws_subnet.subnet1.id,
    aws_subnet.subnet2.id
  ]

  tags = {
    Name = "redis-subnet-group"
  }
}

resource "aws_elasticache_cluster" "redis" {

  cluster_id = "redis-cluster"

  engine         = "redis"
  engine_version = "7.1"

  node_type       = "cache.t3.micro"
  num_cache_nodes = 1

  port = 6379

  subnet_group_name = aws_elasticache_subnet_group.redis_subnet_group.name

  security_group_ids = [
    aws_security_group.redis_sg.id
  ]

  tags = {
    Name = "redis-cluster"
  }
}