###### Terraform ##############

An EC2 key pair is used for SSH authentication (password-less login).
It consists of:
Public key → stored in AWS


Private key (.pem) → stored only with you

AWS:
Never stores the private key
Uses the public key to verify SSH access


##### Terraform → tls_private_key → aws_key_pair → EC2  #####

Flow:
Terraform generates RSA key
Public key is sent to AWS
Private key is saved locally
EC2 uses the AWS-stored public key

##### tls_private_key – Generate Key Pair Locally #####
resource "tls_private_key" "ec2_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

Generates RSA 4096-bit key pair
Happens locally on your system
AWS is NOT involved yet
