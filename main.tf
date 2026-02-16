#main.tf
#считываем данные об образе ОС
data "yandex_compute_image" "ubuntu_2204_lts" {
  family = "ubuntu-2204-lts"
  
}

resource "yandex_compute_instance" "rabbitmq1" {
  name        = "rabbimq1" #Имя ВМ в облачной консоли
  hostname    = "rabbit1" #формирует FDQN имя хоста, без hostname будет сгенрировано случаное имя.
  platform_id = "standard-v3"
  zone        = "ru-central1-a" #зона ВМ должна совпадать с зоной subnet!!!

  resources {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu_2204_lts.image_id
      type     = "network-hdd"
      size     = 20
    }
  }

  metadata = {
    user-data          = file("./cloud-init.yml")
    serial-port-enable = 1
  }

  scheduling_policy { preemptible = true }

  network_interface {
    subnet_id          = yandex_vpc_subnet.develop_a.id #зона ВМ должна совпадать с зоной subnet!!!
    nat                = true
    security_group_ids = [yandex_vpc_security_group.rabbitmq_server_sg.id]
  }
}

resource "yandex_compute_instance" "rabbitmq2" {
  name        = "rabbitmq2" #Имя ВМ в облачной консоли
  hostname    = "rabbit2" #формирует FDQN имя хоста, без hostname будет сгенрировано случаное имя.
  platform_id = "standard-v3"
  zone        = "ru-central1-a" #зона ВМ должна совпадать с зоной subnet!!!

  resources {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu_2204_lts.image_id
      type     = "network-hdd"
      size     = 15
    }
  }

  metadata = {
    user-data          = file("./cloud-init.yml")
    serial-port-enable = 1
  }

  scheduling_policy { preemptible = true }

  network_interface {
    subnet_id          = yandex_vpc_subnet.develop_a.id #зона ВМ должна совпадать с зоной subnet!!!
    nat                = true
    security_group_ids = [yandex_vpc_security_group.rabbitmq_server_sg.id]
  }
}

resource "local_file" "inventory" {
  content  =  templatefile("${path.module}/inventory.tpl", {
    ip1 = yandex_compute_instance.rabbitmq1.network_interface[0].nat_ip_address
    ip2 = yandex_compute_instance.rabbitmq2.network_interface[0].nat_ip_address
  })
  filename = "./hosts.ini"
}


