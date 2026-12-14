resource "local_file" "student_page"{
    filename = "${path.module}/student.txt"
    content = "hello, this is the student page in student modeule"
}