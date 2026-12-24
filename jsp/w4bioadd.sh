echo {\"cmd\":\"enroll\",  \"ipAddr\":\"$1\" , \"empID\":\"$2\"} |nc  -w 5 127.0.0.1 8888
