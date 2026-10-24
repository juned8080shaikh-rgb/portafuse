resource "aws_sqs_queue" "demo_dlq" {
  name = "${var.name_prefix}-jobs-dlq"

  message_retention_seconds = 1209600
  sqs_managed_sse_enabled   = true

  tags = {
    Name = "${var.name_prefix}-jobs-dlq"
  }
}

resource "aws_sqs_queue" "demo_jobs" {
  name = "${var.name_prefix}-jobs"

  visibility_timeout_seconds = 60
  receive_wait_time_seconds  = 20
  message_retention_seconds  = 345600
  sqs_managed_sse_enabled    = true

  tags = {
    Name = "${var.name_prefix}-jobs"
  }
}

resource "aws_sqs_queue_redrive_policy" "demo_jobs" {
  queue_url = aws_sqs_queue.demo_jobs.url

  redrive_policy = jsonencode({
    deadLetterTargetArn = aws_sqs_queue.demo_dlq.arn
    maxReceiveCount     = 5
  })
}

resource "aws_sqs_queue_redrive_allow_policy" "demo_dlq" {
  queue_url = aws_sqs_queue.demo_dlq.url

  redrive_allow_policy = jsonencode({
    redrivePermission = "byQueue"
    sourceQueueArns   = [aws_sqs_queue.demo_jobs.arn]
  })
}