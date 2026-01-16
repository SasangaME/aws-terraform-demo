output "cat_file_path" {
  description = "Path to the created cat file"
  value       = local_file.cat.filename
}

output "cat_file_content" {
  description = "Content of the cat file"
  value       = local_file.cat.content
}
