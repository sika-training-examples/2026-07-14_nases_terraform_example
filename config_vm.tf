locals {
  vms = {
    gitlab = {
      name = "gitlab"
      net = "foo"
      ip = ""10.10.101.101"
    }
    gitlab-runner = {
      name = "gitlab"
      net = "foo"
      ip = ""10.10.101.111"
    }
  }
}
