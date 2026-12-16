locals {
  ecs_trust_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action    = "sts:AssumeRole"
      Effect    = "Allow"
      Principal = { Service = "ecs-tasks.amazonaws.com" }
    }]
  })
}

resource "aws_ecs_cluster" "capstone" {
  name = "capstone-cluster"
}

resource "aws_iam_role" "execution" {
  name               = "capstone-ecs-execution-role"
  assume_role_policy = local.ecs_trust_policy
}

resource "aws_iam_role_policy_attachment" "execution" {
  role       = aws_iam_role.execution.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}

resource "aws_iam_role" "task" {
  name               = "capstone-ecs-task-role"
  assume_role_policy = local.ecs_trust_policy
}

resource "aws_iam_role_policy" "dynamodb" {
  name = "propertylite-dynamodb-read"
  role = aws_iam_role.task.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = ["dynamodb:GetItem", "dynamodb:Scan"]
      Resource = aws_dynamodb_table.properties.arn
    }]
  })
}

resource "aws_cloudwatch_log_group" "property_api" {
  name              = "/ecs/propertylite-capstone"
  retention_in_days = 7
}

resource "aws_ecs_task_definition" "blue" {
  family                   = "propertylite-blue"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"
  cpu                      = "256"
  memory                   = "512"
  execution_role_arn       = aws_iam_role.execution.arn
  task_role_arn            = aws_iam_role.task.arn

  container_definitions = jsonencode([{
    name      = "property-api"
    image     = "${aws_ecr_repository.property_api.repository_url}:blue"
    essential = true

    portMappings = [{
      containerPort = 8080
      hostPort      = 8080
    }]

    environment = [
      {
        name  = "PROPERTY_TABLE_NAME"
        value = aws_dynamodb_table.properties.name
      },
      {
        name  = "AWS_DEFAULT_REGION"
        value = "us-east-1"
      }
    ]

    logConfiguration = {
      logDriver = "awslogs"
      options = {
        awslogs-group         = aws_cloudwatch_log_group.property_api.name
        awslogs-region        = "us-east-1"
        awslogs-stream-prefix = "blue"
      }
    }
  }])
}

resource "aws_ecs_service" "blue" {
  name            = "property-api-blue"
  cluster         = aws_ecs_cluster.capstone.id
  task_definition = aws_ecs_task_definition.blue.arn
  desired_count   = 2
  launch_type     = "FARGATE"

  health_check_grace_period_seconds = 60

  network_configuration {
    subnets          = module.vpc.private_subnets
    assign_public_ip = false
    security_groups  = [aws_security_group.ecs.id]
  }

  load_balancer {
    target_group_arn = aws_lb_target_group.blue.arn
    container_name   = "property-api"
    container_port   = 8080
  }

  depends_on = [
    aws_iam_role_policy_attachment.execution,
    aws_iam_role_policy.dynamodb,
    aws_lb_listener.http
  ]
}