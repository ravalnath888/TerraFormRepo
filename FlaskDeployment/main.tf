provider "aws" {
  region = var.region
}

# ECS Cluster
resource "aws_ecs_cluster" "main" {
  name = var.app_name
}

# ECS Task Definition
resource "aws_ecs_task_definition" "flask_frontend" {
  family                   = var.app_name
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  cpu                      = "512"
  memory                   = "1024"
  execution_role_arn       ="arn:aws:iam::765936999594:role/flask_ecr_ecs"

  container_definitions = jsonencode([
    {
      name      = "flask-backend"
      image     = var.backend_image
      cpu       = 256
      memory    = 512
      essential = true
      portMappings = [
        { containerPort = 5000, hostPort = 5000 }
      ]
    },
    {
      name      = "frontend-ui"
      image     = var.frontend_image
      cpu       = 256
      memory    = 512
      essential = true
      portMappings = [
        { containerPort = 3000, hostPort = 3000 }
      ]
    }
  ])
}

# ECS Service
resource "aws_ecs_service" "main" {
  name            = "rahul"
  cluster         = aws_ecs_cluster.main.id
  task_definition = aws_ecs_task_definition.flask_frontend.arn
  launch_type     = "FARGATE"
  desired_count   = 1

  network_configuration {
    subnets         = ["subnet-0378606a66d6e5e45", "subnet-0714320e8733cbabf"]
    security_groups = [var.security_group_id]
    assign_public_ip = true
  }
}