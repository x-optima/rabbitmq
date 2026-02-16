#network.tf
resource "yandex_vpc_network" "develop" {
  name = "develop-fops-${var.flow}"
}

resource "yandex_vpc_gateway" "nat_gateway" {
  name               = "fops-gateway-${var.flow}"
  shared_egress_gateway {}
}

resource "yandex_vpc_route_table" "rt" {
  name       = "fops-route-table-${var.flow}"
  network_id = yandex_vpc_network.develop.id

  static_route {
    destination_prefix = "0.0.0.0/0"
    gateway_id         = yandex_vpc_gateway.nat_gateway.id
  }
}

resource "yandex_vpc_subnet" "develop_a" {
  name           = "develop-fops-${var.flow}-ru-central1-a"
  zone           = "ru-central1-a"
  network_id     = yandex_vpc_network.develop.id
  v4_cidr_blocks = ["192.168.0.0/24"]
  route_table_id = yandex_vpc_route_table.rt.id
}

resource "yandex_vpc_security_group" "rabbitmq_server_sg" {
  name       = "rabbitmq-server-${var.flow}"
  network_id = yandex_vpc_network.develop.id

  # SSH
  ingress {
    description    = "SSH 0.0.0.0/0"
    protocol       = "TCP"
    v4_cidr_blocks = ["0.0.0.0/0"]
    from_port      = 22
    to_port        = 22
  }
  
  # RabbitMQ Managment UI 15672
  ingress {
    description    = "RabbitMQ Management"
    protocol       = "TCP"
    v4_cidr_blocks = ["0.0.0.0/0"]
    from_port      = 15672
    to_port        = 15672
  }

  # RabbitMQ AMQP
  ingress {
    description    = "RabbitMQ AMQP"
    protocol       = "TCP"
    v4_cidr_blocks = ["0.0.0.0/0"]
    from_port      = 5672
    to_port        = 5672
  }

  # Erlang EPMD (кластеризация)
  ingress {
    description    = "Erlang EPMD"
    protocol       = "TCP"
    v4_cidr_blocks = ["0.0.0.0/0"]
    from_port      = 4369
    to_port        = 4369
  }

 # Erlang Distribution
  ingress {
    description    = "Erlang Dist"
    protocol       = "TCP"
    v4_cidr_blocks = ["0.0.0.0/0"]
    from_port      = 25672
    to_port        = 25672
  }

  # Egress полный
  egress {
    description    = "ANY outbound"
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

output "security_group_id" {
  value = yandex_vpc_security_group.rabbitmq_server_sg.id
}

output "subnets" {
  value = {
    a = yandex_vpc_subnet.develop_a.id
  }
}
