echo "{\"cmd\":\"verify\",  \"ipAddr\":\"$1\"}" |nc -i 1 -w 3  127.0.0.1 8888
