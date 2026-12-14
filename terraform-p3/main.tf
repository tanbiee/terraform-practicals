terraform{
    required_providers{
        local={
            source = "hashicorp/local"
            version = "~>2.0"
        }
    }
}

resource "local_file" "practical_3_1"{
    filename = "${path.module}/practical3"
    content = <<-EOT
        this is the file for state management
    EOT
}