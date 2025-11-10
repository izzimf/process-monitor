#  Process Monitor Script

##  Описание
Скрипт для мониторинга процесса `test` в Linux.  
Каждую минуту проверяет, запущен ли процесс, и отправляет запрос на сервер мониторинга.  
Все события (перезапуски, ошибки, недоступность сервера) записываются в `/var/log/monitoring.log`.

---

## Установка

```bash
sudo cp process_monitor.sh /usr/local/bin/
sudo chmod +x /usr/local/bin/process_monitor.sh
sudo cp process_monitor.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable process_monitor.service
sudo systemctl start process_monitor.service
```

---

##  Проверка
Лог-файл:
```bash
cat /var/log/monitoring.log
```

Статус службы:
```bash
systemctl status process_monitor.service
```
