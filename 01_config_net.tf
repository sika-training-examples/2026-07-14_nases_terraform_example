locals {
  networks = [
    {
      name          = "foo"
      address_space = "10.33.0.0/16"
      subnets = {
        default = "10.33.0.0/24"
      }
    },
    {
      name          = "bar"
      address_space = "10.44.0.0/16"
      subnets = {
        private = "10.44.0.0/24"
        public  = "10.44.100.0/24"
      }
    },
    {
      name          = "baz"
      address_space = "10.55.0.0/16"
      subnets = {
        default = "10.55.0.0/24"
        private = "10.55.1.0/24"
        public  = "10.55.100.0/24"
      }
    },
  ]
}
