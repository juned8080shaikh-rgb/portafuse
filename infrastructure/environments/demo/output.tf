output "vpc_id" {
  description = "ID of the Portafuse demo VPC."
  value       = aws_vpc.demo.id
}

output "public_subnet_id" {
  description = "Subnet where the demo instance will run."
  value       = aws_subnet.public.id
}

output "availability_zone" {
  description = "Availability Zone selected for the demo."
  value       = aws_subnet.public.availability_zone
}

output "security_group_id" {
  description = "Security group for the demo EC2 instance."
  value       = aws_security_group.demo.id
}

output "instance_profile_name" {
  description = "Instance profile used to attach the IAM role to EC2."
  value       = aws_iam_instance_profile.demo.name
}

output "instance_id" {
  description = "EC2 instance ID used for management and Session Manager."
  value       = aws_instance.demo.id
}

output "public_ip" {
  description = "Public IPv4 address; it can change after stop/start."
  value       = aws_instance.demo.public_ip
}

output "server_ami_id" {
  description = "AMI used to launch the demo server."
  value       = aws_instance.demo.ami
}

output "demo_queue_url" {
  description = "Set this as SQS_QUEUE_URL for the demo containers."
  value       = aws_sqs_queue.demo_jobs.url
}

output "demo_dlq_url" {
  description = "Dead-letter queue for investigating failed demo jobs."
  value       = aws_sqs_queue.demo_dlq.url
}