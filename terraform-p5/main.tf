terraform {
    required_providers{
        local = {
            source = "hashicorp/local"
            version = "~>2.5"
        }
    }
}


module "student_page"{
    source = "./module/student_file"
    student_name = var.student_name
    course = var.course
}