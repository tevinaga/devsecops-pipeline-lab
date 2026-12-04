# SSH is limited to the internal network instead of the whole internet.
resource "aws_security_group" "demo" {
  #checkov:skip=CKV2_AWS_5:Lab example only, not attached to a real resource
  name        = "demo-sg"
  description = "Demo security group"

  ingress {
    description = "SSH from the internal network only"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/8"]
  }
}
