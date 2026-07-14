locals {
  location     = "germanywestcentral"
  email_suffix = "nases.sikademo.com"

  tags = {
    net  = merge(local.default_tags, local.team_tags.net)
    devs = merge(local.default_tags, local.team_tags.devs)
    db   = merge(local.default_tags, local.team_tags.db)
  }
  default_tags = {
    created_date = formatdate("YYYY-MM-DD", timestamp())
    created_time = formatdate("hh:mm:ss", timestamp())
  }
  team_tags = {
    net = {
      team         = "network"
      team_contact = "network@${local.email_suffix}"
    }
    devs = {
      team         = "devs"
      team_contact = "devs@${local.email_suffix}"
    }
    db = {
      team         = "db"
      team_contact = "db@${local.email_suffix}"
    }
  }
}
