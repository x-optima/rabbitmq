# Домашнее задание к занятию "Очереди RabbitMQ" - Кучин Виталий



### Инструкция по выполнению домашнего задания

   1. Сделайте `fork` данного репозитория к себе в Github и переименуйте его по названию или номеру занятия, например, https://github.com/имя-вашего-репозитория/git-hw или  https://github.com/имя-вашего-репозитория/7-1-ansible-hw).
   2. Выполните клонирование данного репозитория к себе на ПК с помощью команды `git clone`.
   3. Выполните домашнее задание и заполните у себя локально этот файл README.md:
      - впишите вверху название занятия и вашу фамилию и имя
      - в каждом задании добавьте решение в требуемом виде (текст/код/скриншоты/ссылка)
      - для корректного добавления скриншотов воспользуйтесь [инструкцией "Как вставить скриншот в шаблон с решением](https://github.com/netology-code/sys-pattern-homework/blob/main/screen-instruction.md)
      - при оформлении используйте возможности языка разметки md (коротко об этом можно посмотреть в [инструкции  по MarkDown](https://github.com/netology-code/sys-pattern-homework/blob/main/md-instruction.md))
   4. После завершения работы над домашним заданием сделайте коммит (`git commit -m "comment"`) и отправьте его на Github (`git push origin`);
   5. Для проверки домашнего задания преподавателем в личном кабинете прикрепите и отправьте ссылку на решение в виде md-файла в вашем Github.
   6. Любые вопросы по выполнению заданий спрашивайте в чате учебной группы и/или в разделе “Вопросы по заданию” в личном кабинете.
   
Желаем успехов в выполнении домашнего задания!
   
### Дополнительные материалы, которые могут быть полезны для выполнения задания

1. [Руководство по оформлению Markdown файлов](https://gist.github.com/Jekins/2bf2d0638163f1294637#Code)

---

### Задание 1
1) При помощи terraform в Yandex Cloud cозданы две ВМ, сеть, подсеть,группы безопаности, открыты порты и установлен RabbitMQ и Management Plugin.   


Ссылка на Ansible playbook.  

<a href="../playbook1.yml" target="_blank"> Файл playbook1.yml</a> 

Скриншоты.  
![Задание. Скриншот 1](screenshots/scr1_1.png)  
![Задание. Скриншот 2](screenshots/scr1_2.png)  

### Задание 2
1) Создаём в папке проекта файлы producer.py и consumer.py, меняем в них localhost на 93.77.189.93 и добавляем credentials.  
2) Устанавливаем pika.  
python3 -m venv ~/pika_env  
source ~/pika_env/bin/activate  
pip install pika  
3) Запускаем producer.py  
4) Запускаем consumer.py  
5) Запустим в разных терминалах. Видно что consumer ожидает и получает сообщения.    


Ссылка на скрипты producer.py и consumer.py.  

<a href="../producer.py" target="_blank"> Файл producer.py</a>   
<a href="../consumer.py" target="_blank"> Файл consumer.py</a> 

Скриншоты.  
![Задание. Скриншот 1](screenshots/scr2_1.png)  
![Задание. Скриншот 2](screenshots/scr2_2.png)
![Задание. Скриншот 3](screenshots/scr2_3.png)
![Задание. Скриншот 4](screenshots/scr2_4.png)
![Задание. Скриншот 5](screenshots/scr2_5.png)

### Задание 3
1) Объединяем ВМ в кластер. Пишем playbook2.yml.    
2) Проверяем веб-интерфейс.  
3) Проверяем команды.
4) Отключаем мастер ноду 93.77.189.93. 
5) Создаем файл consumer1.py и меняем IP на 93.77.187.84 (вторая нода).  
6) Отправляем в очередь много сообщений. Тестируем.  



Ссылка на Ansible playbook2.  

<a href="../playbook2.yml" target="_blank"> Файл playbook2.yml</a> 

Ссылка на скрипты consumer1.py.  

<a href="../consumer.py" target="_blank"> Файл consumer.py</a> 

Скриншоты.  
![Задание. Скриншот 1](screenshots/scr3_1.png)  
![Задание. Скриншот 2](screenshots/scr3_2.png)  
![Задание. Скриншот 3](screenshots/scr3_3.png)  
![Задание. Скриншот 4](screenshots/scr3_4.png)  
![Задание. Скриншот 5](screenshots/scr3_5.png)  
![Задание. Скриншот 6](screenshots/scr3_6.png)  
![Задание. Скриншот 7](screenshots/scr3_7.png)  
![Задание. Скриншот 6](screenshots/scr3_6.png)  
![Задание. Скриншот 7](screenshots/scr3_7.png)  
![Задание. Скриншот 8](screenshots/scr3_8.png)  
![Задание. Скриншот 9](screenshots/scr3_9.png)  