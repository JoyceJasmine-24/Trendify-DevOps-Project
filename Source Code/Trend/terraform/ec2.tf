resource "aws_instance" "jenkins_server" {
  ami                    = "ami-0f58b397bc5c1f2e8"
  instance_type          = "t3.micro"

  subnet_id              = aws_subnet.public_1.id
  vpc_security_group_ids = [aws_security_group.jenkins_sg.id]

  associate_public_ip_address = true

  key_name = "jenkins-key"

  user_data = <<-EOF
#!/bin/bash

apt update -y

# Install Java
apt install openjdk-17-jdk -y

# Add Jenkins Repository
curl -fsSL https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key | tee \
/usr/share/keyrings/jenkins-keyring.asc > /dev/null

echo deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc] \
https://pkg.jenkins.io/debian-stable binary/ | tee \
/etc/apt/sources.list.d/jenkins.list > /dev/null

apt update -y

# Install Jenkins
apt install jenkins -y

systemctl enable jenkins
systemctl start jenkins

# Install Docker
apt install docker.io -y

systemctl enable docker
systemctl start docker

# Install AWS CLI
apt install awscli -y

# Install Snap
apt install snapd -y

# Install kubectl
snap install kubectl --classic

# Docker permissions
usermod -aG docker ubuntu
usermod -aG docker jenkins

EOF

  tags = {
    Name = "jenkins-server"
  }
}