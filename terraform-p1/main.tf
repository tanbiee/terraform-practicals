terraform{
  required_providers{
    local={
      source = "hashicorp/local"
      version = "~>2.0"
    }
  }
}

resource "local_file" "practical_2"{
  filename = "${path.module}/student"
  content = <<-EOT
    Name = tanvi
    course = BTech

  EOT
}

resource "local_file" "practical2"{
  filename = "${path.module}/student2"
  content = <<-EOT
    profile file is created at ${local_file.filename}
  EOT
}