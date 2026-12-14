terraform{
    required_providers{
        local={
            source = "hashicorp/local"
            version  = "~>2.0"
        }
    }
}

module "student_page"{
    source = "./modules/student_file"
}