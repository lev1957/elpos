W4DMPCON(FUNC,POST) ; [ 09.12.20 08:19 ] [ 13.09.16 12:05 ] [ 22.08.13 14:33 ] 
 N (JB,%ARG,%REM,FUNC,POST,ER,ER1)
 S ER=0,ER1=""
 S MAXDL=800
 ;
 S HEADER="""Content-Type:text/xml"""
 S HEADER1="""SOAPAction:http://shva.co.il/xmlwebservices/"_FUNC_""""
 ;
 S URL="https://www.shva-online.co.il/ash/test/abscheck/absrequest.asmx"
 I $G(@$$^W4PRM@("ASH","MASOF"))'["0962305" D
 .S URL="https://www.shva-online.co.il/ash/abscheck/absrequest.asmx"
 ;
 S MYDVN=$$^W4MYDVN
 S FLTO=$$DIR^W4SHV_"shvin"_MYDVN ; -- ADDR + PRM
 O FLTO:(NEWVERSION:REWIND)
 U FLTO W "url="_URL C FLTO
 ;
 S FLOUT=$$DIR^W4SHV_"shvout"_MYDVN
 C FLOUT:DELETE
 ;
 I $$^%L1ZOS(10,FLOUT)>0 ZSY "/bin/rm "_FLOUT
 ;
 S CMD="curl -s "_$$^W4IHTPPS_" -H "_HEADER_" -H "_HEADER1_" --data-binary @"_POST_" -o "_FLOUT_" -K "_FLTO
 ;;S CMD=CMD_" | xmllint --format - "
 ;
 ZSY CMD
 S ^DMP("CMD")=$ZSY
 ;
 S H=+$H
 N IND S IND=$O(@$$^W4GL("W4DMPCMD")@(H,JB,9999999),-1)+1
 S @$$^W4GL("W4DMPCMD")@(H,JB,IND,"CMD")=$E(CMD,1,MAXDL)
 S @$$^W4GL("W4DMPCMD")@(H,JB,IND,"CMD","ZSY")=$ZSY
 I $ZSY S ER=-$ZSY,ER1="CONNECTIONERROR" G ECON
 ;
 F JJ=1:1:10  Q:$$^%L1ZOS(10,FLOUT)'<0  H 1
 I $$^%L1ZOS(10,FLOUT)<0 S ER=-.2,ER1="NOANSWER" G ECON
 ;
 S CMD1="/bin/cat "_FLOUT_"|/usr/bin/xmllint --format --encode cp862 --output "_FLOUT_" -"
 ZSY CMD1
 S @$$^W4GL("W4DMPCMD")@(H,JB,IND,"CMD1")=$E(CMD1,1,MAXDL)
 S @$$^W4GL("W4DMPCMD")@(H,JB,IND,"CMD1","ZSY")=$ZSY
 H 1
 I $ZSY S ER=-$ZSY,ER1=" "_ER_"CONNECTIONERROR" G ECON
 ;
 D ^%L1TS
 D GL
 K @GL S I=0
 ;
 O FLOUT:(REWIND:READONLY)
 F  D  Q:$ZEOF
 .U FLOUT R A
 .S I=I+1,@GL@(I)=$TR($E(A,1,MAXDL),TSS,TS0)
 .I $L(A)>MAXDL D
 ..S @GL@(I)=@GL@(I)_">>>"
 ..N J F J=1:1 D  Q:$L(A)<((J+1)*MAXDL+1)
 ...S I=I+1,@GL@(I)=$TR($E(A,J*MAXDL+1,(J+1)*MAXDL),TSS,TS0)
 ...I $L(A)>((J+1)*MAXDL) S @GL@(I)=@GL@(I)_">>>"
 ...;
 C FLOUT
ECON Q
 ;
GL S GL=$$^W4MAIN("TMPDMP")
 Q
 
 
