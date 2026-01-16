resource "local_file" "cat" {
  filename = var.cat_filename
  content  = var.cat_name
}