resource "aws_s3_bucket" "my_bucket" {
  bucket = "kiran-terraform-demo-12345"   # MUST be globally unique

  tags = {
    Name        = "Kiran-Terraform-Bucket"
    Environment = "Dev"
  }
}

 resource "aws_instance" "my_ec2_terra" {
    count = 2
    ami="ami-0ff5003538b60d5ec"
    instance_type = "t2.micro"
    key_name = "Kiran_H"
    tags={
        Name="terra_ec2_new"
    }
 }