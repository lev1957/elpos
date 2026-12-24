W4SMSCON(FUNC,POST); ; [ 29.12.24 12:09 ] [ 18.12.18 06:38 ] [ 13.09.16 12:08 ] 
 N HEADER,HEADER1,URL,CMD,PROT,COUNTER
 S COUNTER=$O(@$$^W4GL("W4SMSGP")@("CON",""),-1)+1
 S PROT=$$^W4GL("W4SMSGP")_"(""CON"",COUNTER)"
 S SMSER=0,SMSER1=""
 S HEADER="""Content-Type:text/xml"""
 S HEADER1="""SOAPAction:http://www.smscenter.co.il/"_FUNC_""""
 S URL="https://www.smscenter.co.il/Web/WebServices/SendMessage.asmx"
 ;
 S FLOUT=POST_".o"
 C FLOUT:(DELETE) ; *** LEV 26/12
 S CMD="curl -m 30 "_$$^W4IHTPPS_" -s -H "_HEADER_" -H "_HEADER1_" -d@"_POST_" "_URL_" -o "_FLOUT
 ;;X "ZSY CMD"
 ;;Q
 ;;S CMD1="cat "_FLOUT_"|xmllint --format --encode cp862 -  > "_FLOUT
 S CMD1="export TERM=linux;/usr/bin/xmllint --format --encode cp862 "_FLOUT_" -o "_FLOUT
 ;
 S MYDVN=$$^W4MYDVN,UR=1,H=+$H
 ;
 D PROT("CMD",CMD)
 D PROT("CMD1",CMD1)
 D PROT("FLOUT",FLOUT)
 ;
 ZSY CMD ;;SUCCESS OF THIS COMMAND SHOULD BE CHECKED BEFORE CMD1
 D PROT("ZSY",$ZSY)
 I $ZSY S SMSER=-$ZSY,SMSER1="SMS zxeywza d`iby" G END
 ;
 F JJ=1:1:20  Q:$$^%L1ZOS(10,FLOUT)'<0  H 1
 I $$^%L1ZOS(10,FLOUT)<0 S SMSER=-.2,SMSER1="dlawzd `l daeyz" D  G END
 .D PROT("SMSER",SMSER)
 ;
 ZSY CMD1
 H 1
 I $ZSY S SMSER=-$ZSY,SMSER1=SMSER_" d`iby" D  G END
 .D PROT("SMSER-1",SMSER)
 ;
 D GL
 K @GL S I=0
 ;
 C FLOUT
 O FLOUT:(REWIND:READONLY)
 F  D  Q:$ZEOF
 .U FLOUT R A Q:$ZEOF
 .S I=I+1,@GL@(I)=$E(A,1,450)
 ;
 D PROTGT
 C FLOUT:(DELETE) ; *** LEV 26/12
END Q
 ;
 ;
PROT(NM,VL) ;
 Q:'$G(SMSDEB)
 S @PROT@(FUNC,POST,NM)=VL
 Q
 ;
PROTGT ;
 Q:'$G(SMSDEB)
 M @PROT@("SMSGT")=@GL
 Q
GL ;
 S GL=$$GLCON
 Q
 ;
GLCON(STAM) ;
 Q $$^W4GL("W4SMSGT")_"(MYDVN,UR)"
 
 
 
 
 
 
 
 
 
 
 
