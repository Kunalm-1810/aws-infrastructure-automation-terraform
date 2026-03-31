        variable "vpc_id" {}
        variable "private_subnets" {}
        variable "target_group_arn" {}
        variable "alb_sg_id" {}
        variable "instance_type" {
          default = "t3.medium" 
        }
        variable "desired_count" {
          default = 2
        }
        variable "ecs_cluster_name" {
          default = "ecs-cluster"
        }
        variable "aws_region" {
          default = "ap-south-1"
        }   
        