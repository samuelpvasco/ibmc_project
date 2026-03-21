resource "aws_ecs_task_definition" "ibmc_task" {
  family                   = "${var.project_name}-task"
  requires_compatibilities = ["EC2"]
  network_mode             = "bridge"


  container_definitions = jsonencode([
    {
      name      = "${var.project_name}-mysql"
      image     = "mysql:8.0"
      essential = true

      environment = [
        { name = "MYSQL_ROOT_PASSWORD", value = var.mysql_root_password },
        { name = "MYSQL_DATABASE", value = var.mysql_database },
        { name = "MYSQL_USER", value = var.mysql_user },
        { name = "MYSQL_PASSWORD", value = var.mysql_password },
      ]

      portMappings = [
        {
          containerPort = 3306
          hostPort      = 3306
        }
      ]

      healthCheck = {
        command     = ["CMD-SHELL", "mysqladmin ping -h localhost -u root -p$MYSQL_ROOT_PASSWORD || exit 1"]
        interval    = 30
        timeout     = 5
        retries     = 3
        startPeriod = 30
      }
    },
    {
      name      = "${var.project_name}-api"
      image     = var.api_image_url
      essential = true

      dependsOn = [
        {
          containerName = "${var.project_name}-mysql"
          condition     = "HEALTHY"
        }
      ]

      portMappings = [
        {
          containerPort = 80
          hostPort      = 80
        }


      ]
      environment = [
        {
          name  = "ConnectionStrings__DefaultConnection"
          value = "Server=${var.project_name}-mysql;Port=3306;Database=${var.mysql_database};Uid=${var.mysql_user};Pwd=${var.mysql_password};"
        }
      ]
    }
  ])
}

resource "aws_ecs_service" "ibmc_ecs_service" {
  name            = "${var.project_name}-service"
  cluster         = var.ecs_cluster_id
  task_definition = aws_ecs_task_definition.ibmc_task.id
  desired_count   = 1
  launch_type     = "EC2"

  load_balancer {
    target_group_arn = var.target_group_arn
    container_name   = "${var.project_name}-api"
    container_port   = 80
  }

}