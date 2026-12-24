W4SNDSRV(FUNC,JSP,ST,RESP,ER,TMOUT) ; [ 17.06.26 10:59 ] [ 26.09.25 09:11 ] [ 21.09.25 09:35 ] 
 N (JB,%ARG,%REM,FUNC,JSP,ST,RESP,ER,TMOUT)
 S ER=0
 K RESP S RESP=""
 I '$G(TMOUT) S TMOUT=35
 I JSP'[".",$L(JSP) S JSP=JSP_".jsp"
 D ^%L1TS
 S MYDVN=$$^W4MYDVN
 N FILEOU S FILEOU=$$FLOU
 I $$^%L1ZOS(2,FILEOU)
 N FILEIN
 S FILEIN=$$FLIN
 S ST=$$RPL^%L1FRM(ST," ","%20")
 ;
 ;--- FORM-E ZAPROSA
 O FILEIN:(NEWVERSION:REWIND)
 S SRVADR="http://"_$$SRVADR_"/mumps-examples/jsp/"
 S URL=SRVADR_JSP_"?"
 S ST=$$RPL^%L1FRM(ST," ","%20")
 S PRM="MSDR="_$$MSDR_"&MSD="_$$MSD_"&PSW="_$$PSW_"&FUNC="_FUNC_"&FDB="_ST
 ;
 U FILEIN W "url="_URL_PRM
 C FILEIN
 ;
 S CMD="curl -s -m "_TMOUT
 ;;S CMD=CMD_" -w ""HTTP_CODE:%{http_code}"""
 S CMD=CMD_" -K "_FILEIN
 S CMD=CMD_" -o "_FILEOU
 ;;S ^AA("W4SNDSRV","CMD")=CMD
 ZSY CMD
 I $ZSY S ER=-$ZSY G END
 ;
 I $$EXIST^%L1ZOS(FILEOU) D
 .O FILEOU:(REWIND:READONLY)
 .F  U FILEOU R A Q:$ZEOF  D
 ..S RESP=RESP_$$RPL^%L1FRM(A,"%20"," ")_$C(9)
 .C FILEOU
 ;
END ; 
 ;;S ^AA("W4SNDSRV","CMD")=CMD
 ;;S ^AA("W4SNDSRV","RESP")=$E($G(RESP),1,3000)
 ;;S ^AA("W4SNDSRV","ER")=ER
 ;
 ZSY "rm "_FILEOU
 Q
 ;
 ;
SRVADR(STAM) ;
 N A S A=$G(@$$^W4PRM@("WEB","SRVADR"))
 I A="",$L($G(@$$^W4PRM@("IT4WEB","SRVADR"))) S A=^("SRVADR")
 Q A 
 ;
MSDR(STAM) ; 
 N A S A=$G(@$$^W4PRM@("WEB","MSDR"))
 I A="",$L($G(@$$^W4PRM@("IT4WEB","MSDR"))) S A=^("MSDR")
 Q A 
 ;
MSD(STAM) ; 
 N A S A=$G(@$$^W4PRM@("WEB","MSD"))
 I A="",$L($G(@$$^W4PRM@("IT4WEB","MSD"))) S A=^("MSD")
 Q A 
 ;
PSW(STAM) ;
 N A S A=$G(@$$^W4PRM@("WEB","PSW"))
 I A="",$L($G(@$$^W4PRM@("IT4WEB","PSW"))) S A=^("PSW")
 Q A 
 ;
FLIN(STAM) ; 
 Q "/tmp/tmpsnd"_+$H_"_"_$$^W4MYDVN_"_"_$P($H,",",2)
 ;
FLOU(STAM) ; 
 Q $$FLIN_".ou"
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
