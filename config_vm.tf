locals {
  vms = {
    gitlab = {
      name = "gitlab"
      net = "foo"
      cpu = 2
      memory = "16G"
      disks = {
        "/" = "50G"
        "/gitlab_data" = "500G"
      }
      ip = "10.10.101.101"
    }
    gitlab-runner = {
      name = "gitlab"
      cpu = 8
      net = "foo"
      ip = "10.10.101.111"
    }
    prometheus = {
      name = "prometheus"
      net = "bar"
      ip = "10.10.201.101"
    }
    grafana = {
      name = "grafana"
      net = "bar"
      cpu = 4
      mem = "8G"
      ip = "10.10.201.101"
      disks = {
        "/" = "200G"
      }
    }
  }
}
