resource "aws_efs_file_system" "efs" {
  creation_token = "shared-efs"
}

resource "aws_efs_mount_target" "efs_mount" {
  file_system_id  = aws_efs_file_system.efs.id
  subnet_id       = data.aws_subnet_ids.default.ids[0]
  security_groups = [aws_security_group.web_sg.id]
}

data "aws_subnet_ids" "default" {
  vpc_id = aws_default_vpc.default.id
}