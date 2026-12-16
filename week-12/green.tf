variable "active_color" {
  type    = string
  default = "blue"

  validation {
    condition     = contains(["blue", "green"], var.active_color)
    error_message = "Active color must be blue or green."
  }
}

resource "aws_lb_target_group" "green" {
  name        = "propertylite-green"
  port        = 8080
  protocol    = "HTTP"
  target_type = "ip"
  vpc_id      = module.vpc.vpc_id

  health_check {
    path                = "/health"
    interval            = 30
    healthy_threshold   = 2
    unhealthy_threshold = 2
    matcher             = "200"
  }
}

resource "aws_lb_listener" "preview" {
  load_balancer_arn = aws_lb.property_api.arn
  port              = 8081
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = var.active_color == "blue" ? aws_lb_target_group.green.arn : aws_lb_target_group.blue.arn
  }
}

resource "aws_ecs_task_definition" "green" {
  family                   = "propertylite-green"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"
  cpu                      = "256"
  memory                   = "512"
  execution_role_arn       = aws_iam_role.execution.arn
  task_role_arn            = aws_iam_role.task.arn

  container_definitions = jsonencode([{
    name      = "property-api"
    image     = "${aws_ecr_repository.property_api.repository_url}:green"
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
        awslogs-stream-prefix = "green"
      }
    }
  }])
}

resource "aws_ecs_service" "green" {
  name            = "property-api-green"
  cluster         = aws_ecs_cluster.capstone.id
  task_definition = aws_ecs_task_definition.green.arn
  desired_count   = 0
  launch_type     = "FARGATE"

  health_check_grace_period_seconds = 60

  network_configuration {
    subnets          = module.vpc.private_subnets
    assign_public_ip = false
    security_groups  = [aws_security_group.ecs.id]
  }

  load_balancer {
    target_group_arn = aws_lb_target_group.green.arn
    container_name   = "property-api"
    container_port   = 8080
  }

  depends_on = [
    aws_iam_role_policy_attachment.execution,
    aws_iam_role_policy.dynamodb,
    aws_lb_listener.preview,
    aws_lb_listener.http
  ]
}