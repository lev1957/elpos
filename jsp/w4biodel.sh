echo {\"cmd\":\"delete\",  \"ipAddr\":\"$1\" , \"empID\":\"$2\"} |nc -i 1 -w 1 127.0.0.1 8888
