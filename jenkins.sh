# STEP 1:Install Git and Maven
sudo dnf install -y git maven

# STEP 2:Add the jenkins LTS repository
sudo wget -O /etc/yum.repos.d/jenkins.repo \
https://pkg.jenkins.io/redhat-stable/jenkins.repo

# STEP 3:Impact Jenkins signing key
sudo rpm --import https://pkg.jenkins.io/redhat-stable/jenkins.io-2023.key

# STEP 4:Install Java 21
sudo dnf install -y java-21-amazon-corretto

#STEP 5:Insatll Docker
sudo dnf update -y
sudo dnf install -y docker

#STEP 6:Add the user group
sudo usermod -aG docker ec2-user
sudo usermod -aG docker jenkins


# Verify JAva
java --version
# insatll Jenkins
sudo dnf install -y jenkins
#start the jenkins service
systemctl start jenkins
#check status of jenkins
systectl status jenkins
# Restart Docker
sudo systemctl restart docker
# Start Docker
sudo systemctl enable docker
sudo systemctl start docker
# Verify
sudo systemctl status docker
docker --version
