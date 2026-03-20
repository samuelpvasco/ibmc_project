resource "aws_ecs_cluster" "ibmc_cluster" {
  name = "${var.project_name}-cluster"
}

resource "aws_launch_template" "ibmc_launch_template" {
  image_id               = var.ami_id
  instance_type          = var.instance_type
  vpc_security_group_ids = [var.ec2_sg_id]

  user_data = base64encode(templatefile("${path.module}/user.sh", {
    cluster_name = aws_ecs_cluster.ibmc_cluster.name
  }))

  iam_instance_profile {
    arn = var.iam_instance_profile_arn
  }
}

resource "aws_autoscaling_group" "ibmc_autoscaling" {
  name                = "${var.project_name}-cluster-autoscaling"
  max_size            = 2
  min_size            = 1
  desired_capacity    = 1
  vpc_zone_identifier = [var.subnet_public_1_id, var.subnet_public_2_id]

  launch_template {
    id      = aws_launch_template.ibmc_launch_template.id
    version = "$Latest"
  }

  tag {
    key                 = "AmazonECSManaged"
    value               = "true"
    propagate_at_launch = true
  }
}

resource "aws_ecs_capacity_provider" "ibmc_cp" {
  name = "${var.project_name}-capacity-provider"

  auto_scaling_group_provider {
    auto_scaling_group_arn = aws_autoscaling_group.ibmc_autoscaling.arn
  }
}

resource "aws_ecs_cluster_capacity_providers" "ibmc_cluster_cp" {
  cluster_name       = aws_ecs_cluster.ibmc_cluster.name
  capacity_providers = [aws_ecs_capacity_provider.ibmc_cp.name]
}
