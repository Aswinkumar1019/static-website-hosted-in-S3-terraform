variable "name" {
    description  = "name of the instances"
    default = "test-server"
  
}

variable "environment" {
    description = "environment of the instances"
    default = "dev"
}



variable "numberofinstances" {
    description = "number of the instances"
    type = string
    default = "2"
  
}

variable "cidr_block" {
    description = "cidr_block for the vpc"
    type = object({
      cidr_block_1 = string,
      cidr_block_2 = string,
      cidr_block_3 = string
    })
    default = {
      cidr_block_1 = "192.168.0.0/28"
      cidr_block_2 = "193.168.0.0/28"
      cidr_block_3 = "194.168.0.0/28"
    }
}

variable "s3bucket_name" {
  description = "naming for s3 bucket"
  type = list(string)
  default = [ "aswintestbucket01012001" , "aswintestbucket01012002" , "aswaswintestbucket01012003"]
}

variable "ingress_rules" {
    description = "list of ingress rule for a security group"
    type = list(object({
        from_port = number
        to_port = number
        ip_protocol = string
        cidr_block = list(string)
        description = string
    }))

    default = [ {
        from_port = 80
        to_port = 80
        ip_protocol = "tcp"
        cidr_block = [ "0.0.0.0/0" ]
        description = "http"
      
    },
    {
        from_port = 443
        to_port = 443
        ip_protocol = "tcp"
        cidr_block = [ "0.0.0.0/0" ]
        description = "https"
    } ]
}

variable "instance_type" {
    description = "instance type"
    default = "t2.medium"

    validation {
      condition = length(var.instance_type) > 2 && length(var.instance_type) < 20
      error_message = "the instances type is incorrect"

    } 

    validation {
      condition = endswith(var.instance_type,"medium")
      error_message = "only t3 and t3 instances type are allowed"
    }

}

variable "keychain" {
    description = "passwd of the user"
    default = "bad"
    sensitive = true
  
}
