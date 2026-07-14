locals {
  location     = "germanywestcentral"
  email_suffix = "nases.sikademo.com"
  team_tags = {
    net = {
      team         = "network"
      team_contact = "network@${local.email_suffix}"
    }
    devs = {
      team         = "devs"
      team_contact = "devs@${local.email_suffix}"
    }
  }
}
