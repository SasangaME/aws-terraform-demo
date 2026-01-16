resource "local_file" "cat" {
  filename = "./cat.txt"
  content  = var.cat_name
}