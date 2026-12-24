W4EMVASH(JB) ; [ 12.05.23 15:03 ] [ 26.03.22 20:57 ] [ 25.03.22 14:15 ] 
 N (JB,%ARG,%REM) ; ------------------ EMV DEVICE UPDATE
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 S DV=$$^W4MYDVN
 S DT=$$^W4DZ
 ;
 S FLIND=DV_"_"_JB_"_"_DT
 ;
 S FL=$$PATH_"tmpash"_FLIND
 ;
 S IDASH=$O(@$$^W4GL("TRANL")@(999999),-1)
 I IDASH<1 S IDASH=1
 ;
 O FL:(NEWVERSION:REWIND) U FL
  W "{",!
   W """jsonrpc"": ""2.0"",",!
   W """method"": ""doPeriodic"","
   W """params"": [",! 
   W """ashrait"",",! 
   W "{}",!
   W "],",!
   W """id"": """_IDASH_""" ",!
  W "}",!
 C FL
 ;
 S GLEMV=$$^W4GL("W4POSEMV")
 K M
 S N="" F  S N=$O(@GLEMV@(N)) Q:N=""  D
 .S A=$G(^(N))
 .S ADR=$P(A,"\",2) Q:'ADR
 .S M(ADR)=""
 ;
 S ADR="" F  S ADR=$O(M(ADR)) Q:ADR=""  D SEND2EMV(ADR)
 ;
 Q
 ;
 ;
SEND2EMV(ADR) ;
 I ADR'[":" S ADR=ADR_":8080"
 S URL="http://"_ADR_"/SPICy"
 S FLOU=$$PATH_"tmpashou"_FLIND
 S CMD="curl -s -k -H ""Content-Type:application/json"" -d@"_FL_" "_URL_" -o "_FLOU
 S DZ=$$^W4DZ
 S ^[$$^W3MAIN]W4CMDEMV(DZ,$O(^W3CMDEMV(DZ,99999999),-1)+1)=CMD
 ZSY CMD
 S ER=$ZSY
 Q
 ;
 ;
PATH(STAM) ;
 Q "/tmp/" 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
