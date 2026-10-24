resource "aws_instance" "demo" {
  ami           = var.ami_id
  instance_type = "t3.small"

  subnet_id                   = aws_subnet.public.id
  vpc_security_group_ids      = [aws_security_group.demo.id]
  associate_public_ip_address = true

  iam_instance_profile = aws_iam_instance_profile.demo.name

  # Standard mode avoids surplus CPU-credit charges.
  credit_specification {
    cpu_credits = "standard"
  }

  # Require IMDSv2. Allow the extra network hop used by containers.
  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 2
    instance_metadata_tags      = "disabled"
  }

  root_block_device {
    volume_type           = "gp3"
    volume_size           = 20
    encrypted             = true
    delete_on_termination = true

    tags = {
      Name        = "${var.name_prefix}-root"
      Project     = "Portafuse"
      Environment = "demo"
      ManagedBy   = "Terraform"
    }
  }

  # Basic monitoring; detailed monitoring is not enabled.
  monitoring = false

  # Prepare the server on its first boot.
  user_data = <<-EOF
    #!/bin/bash
    set -euo pipefail

    dnf install -y docker
    systemctl enable --now docker
    systemctl enable --now amazon-ssm-agent

    install -d -m 0750 /opt/portafuse
  EOF

  user_data_replace_on_change = true

  tags = {
    Name = "${var.name_prefix}-server"
  }

  depends_on = [
    aws_route.internet,
    aws_route_table_association.public,
    aws_vpc_security_group_egress_rule.http,
    aws_vpc_security_group_egress_rule.https,
    aws_iam_role_policy_attachment.ssm,
    aws_iam_role_policy.ecr_pull
  ]
}