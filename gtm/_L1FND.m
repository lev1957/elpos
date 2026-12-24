%L1FND ; [ 29.10.25 12:44 ] [ 17.09.21 13:03 ] [ 06.09.21 15:10 ] 
 N (JB,%ARG,%REM) D ^%L1C
 S %SCRN="FND"
 D ^%L1SC
 I $G(DIR)="" Q
 ;
 S FL="/home/gtmuser/l1fnd"_$J
 I $$EXIST^%L1ZOS(FL) ZSY "rm "_FL
 S CMD="find "_DIR_" -type f"
 I $G(DEPTH) S CMD=CMD_" -maxdepth="+DEPTH
 I NAME'="" S CMD=CMD_" -name """_NAME_""" "
 I SIZE'="" D
 .I SIZE'["+",SIZE'["-" S SIZE="+"_SIZE
 .S CMD=CMD_" -size "_SIZE_" "
 I AGO S CMD=CMD_" -mtime "_AGO
 I EXEC'="" S CMD=CMD_" -exec "_EXEC_" {} \;"
 S CMD=CMD_" 2>/dev/null >> "_FL
 ZSY CMD
 ZSY "vi "_FL
 ZSY "rm "_FL
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
