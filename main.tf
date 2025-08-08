module "backend" {
    source = "git::https://github.com/royal-surnoi/terraform-aws-ec2?ref=main"
    ami_id = data.aws_ami.custom_ami.id
    instance_type = var.instance_type
    security_group_id = data.aws_ssm_parameter.allow_all_sg_id.value
    project = var.project
    environment = var.environment
    component = var.component
    username = var.username
    password = var.password
    script_file = var.script_file
}