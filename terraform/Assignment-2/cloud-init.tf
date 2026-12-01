data "cloudinit_config" "wordpress" {
  gzip          = false
  base64_encode = false

  part {
    filename     = "user-data.sh"
    content_type = "text/x-shellscript"

    content = templatefile("${path.module}/templates/user-data.sh", {
        db_name = var.db_name
        db_user = var.db_user
        db_password = var.db_password
        db_root_password  = var.db_root_password
        wp_admin_user = var.wp_admin_user
        wp_admin_password = var.wp_admin_password
        wp_admin_email= var.wp_admin_email
  
    })
        }
  part {
    filename     = "cloud-config.yaml"
    content_type = "text/cloud-config"

    content = file("${path.module}/templates/cloud-config.yaml")
  }
}
