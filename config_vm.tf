locals {
  vms = {
    gitlab = {
      name = "gitlab"
      net = "foo"
      ip = "10.10.101.101"
    }
    gitlab-runner = {
      name = "gitlab"
      net = "foo"
      ip = "10.10.101.111"
    }
    prometheus = {
      name = "prometheus"
      net = "bar"
      ip = "10.10.201.101"
    }
    grafna = {
      name = "grafana"
      net = "bar"
      ip = ""10.10.201.101"
    }
  }
}
