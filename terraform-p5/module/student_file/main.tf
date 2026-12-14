resource "local_file" "student"{
    filename = "${path.module}/student.txt"
    content = <<-EOT
      Name: ${var.student_name}
      Course: ${var.course}
    EOT
}