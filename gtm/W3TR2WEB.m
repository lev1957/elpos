W3TR2WEB(MSD,HZM) ; [ 29.12.21 07:13 ] [ 29.10.17 09:02 ] [ 24.10.17 09:57 ] 
 N (MRK,MSD,HZM)
 S JB=$$^%W1SsID("W3TR2WEB")
 ;
 S %ARG("GLORD")="^[$$^W3MAIN]HZ2WEB("""_MSD_""","""_HZM_""")"
 ;
 S SNIF=+$G(^[$$^W3MAIN]HZ2WEB(MSD,HZM,"SNIF"))
 ;
 K ^[$$^W3MAIN]HZ2WEB0(MSD,HZM)
 M ^[$$^W3MAIN]HZ2WEB0(MSD,HZM)=^[$$^W3MAIN]HZ2WEB(MSD,HZM)
 ;
 S %ARG("MSD")=MSD
 ;
 S OLDDLV=$G(^[$$^W3MAIN]HZ2WEBA(MSD,SNIF_"-"_HZM,"WEB"))
 S OLDORD=$P(OLDDLV,";")
 ;
 S %ARG("DLVCSR")="WEB"
 ;
 I '$$^W4GETHZ(HZM) G ER  ; ^HZ2WEB(MSD,HZM) --> ^TMPORD(JB)
 ;
 I $D(@%ARG("GLORD")@("MKBN"))#2 D
 .S @$$^W3TMPORD@(JB,"MKBN")=@%ARG("GLORD")@("MKBN")
 ;
 I $D(@%ARG("GLORD")@("PSLN"))#2 D
 .S @$$^W3TMPORD@(JB,"PSLN")=@%ARG("GLORD")@("PSLN")
 ;
 K DLV
 S ST=$G(@%ARG("GLORD"))
 S DLV=$G(@%ARG("GLORD")@("WEB"))
 ;
 S HZW=+$P(DLV,";")
 ;
 I HZW,$D(@$$^W3ORD@(HZW)) D
 .N HD,HD0 S HD=$G(@$$^W3TMPORD@(JB))
 .S HD0=$G(@$$^W3ORD@(HZW))
 .N J F J=1:1:$L(HD0,"~") D
 ..I $P(HD,"~",J)="",$P(HD0,"~",J)'="" S $P(HD,"~",J)=$P(HD0,"~",J)
 .S @$$^W3TMPORD@(JB)=HD
 .
 .I $D(@%ARG("GLORD")@("MSDTO")) Q
 .
 .N N S N="" F  S N=$O(@$$^W3ORD@(HZW,N)) Q:N=""  I N'?1N.E D
 ..I '$D(@$$^W3TMPORD@(JB,N)) M @$$^W3TMPORD@(JB,N)=@$$^W3ORD@(HZW,N)
 ;
 D PUT^%W3DEB("W3TR2WEB","DLV0=DLV")
 ;
 I $D(@%ARG("GLORD")@("DBF"))#2 D
 .S @$$^W3TMPORD@(JB,"DBF")=@%ARG("GLORD")@("DBF")
 ;
 M @$$^W3TMPORD@(JB,"F")=@%ARG("GLORD")@("F")
 ;
 S $P(DLV,";",4)=HZM
 S $P(DLV,";",5)=$G(@%ARG("GLORD")@("SNIF"))
 ;
 I $D(@%ARG("GLORD")@("MSDTO")) D  ; -- PERENOS IZ SNIFA V SNIF
 .S MSD=$G(^("MSDTO"))
 .S @$$^W3TMPORD@(JB,"MSDFROM")=$G(@$$^W3TMPORD@(JB,"MSD"))
 .K @$$^W3TMPORD@(JB,"MSD")
 .K @$$^W3TMPORD@(JB,"WEB")
 .K @$$^W3TMPORD@(JB,"S")
 .K @$$^W3TMPORD@(JB,"D")
 .S OLDORD=""
 .S $P(DLV,";",1)=""
 .S $P(DLV,";",4)=""
 ;
 D PUT^%W1PRM("MSD",MSD)
 I 'DLV S $P(DLV,";")=$S(OLDORD:OLDORD,1:JB)
 ;
 S $P(@$$^W3TMPORD@(JB),"~",34)="" ; -- HEARA
 S $P(@$$^W3TMPORD@(JB),"~",27)=$P(@$$^W3TMPORD@(JB),"~",1)
 ;
 S $P(DLV,";",10,200)=$$INVH^%L1FRM($P(DLV,";",10,200))
 D PUT^%W3DEB("W3TR2WEB","DLV=DLV")
 ;
 S ^[$$^W3MAIN]HZ2WEB(MSD,HZM,"WEB")=DLV
 ;
 D TERM^W3ORDVW
 ;
 ;;I '$$ISHUR(DLV) D TERM^W3ORDVW
 ;;I $$ISHUR(DLV) D:OLDORD SNDISHUR(MSD,DLV) G END
 ;
 M ^[$$^W3MAIN]HZ2WEBA(MSD,SNIF_"-"_HZM)=^[$$^W3MAIN]HZ2WEB(MSD,HZM)
 K ^[$$^W3MAIN]HZ2WEB(MSD,HZM)
 ;
END Q
 ;
 ;
ER ;
 S SNIF=+$G(^[$$^W3MAIN]HZ2WEB(MSD,HZM,"SNIF"))
 M ^[$$^W3MAIN]HZ2WEBE(MSD,SNIF_"-"_HZM)=^[$$^W3MAIN]HZ2WEB(MSD,HZM)
 K ^[$$^W3MAIN]HZ2WEB(MSD)
 G END
 ;
PRCOFR(GL)
 N I,A,CD
 N UCI S UCI=^[$$^W3MAIN]UCI(MSD)
 S OK=0
 F I=1:1 Q:'$D(@GL@(I))  D  Q:OK
 .S A=$G(^(I)) Q:A=""
 .S CD=$P(A,"\") Q:CD=""
 .I CD=$G(^[UCI]W3PRM("HZMH2")) S OK=2 Q
 .I CD=$G(^[UCI]W3PRM("HZMH")) S OK=1 Q
 Q OK
 ;
ISHUR(DLV) ;
 I $P(DLV,";",9)?1N Q 1
 Q 0
 ;
SNDISHUR(MSD,DLV) ;
 D PUT^%W3DEB("W3TR2WEB-SNDISHUR","MSD=MSD&DLV=DLV")
 N SND,FAX,EMAIL,LINK,DET,ORD,HZRSD,ISHUR
 S ORD=$P(DLV,";") Q:'ORD
 S SND=$P($P(DLV,";",2),"-")
 S DET=$P($P(DLV,";",2),"-",2)
 S EMAIL=$P(DLV,";",3) Q:'$L(EMAIL)
 S HZRSD=$P(DLV,";",4)
 S ISHUR=$P(DLV,";",9)
 S LINK=$P($$WEB^W3MAIN,"//",2,20)_"w3ordvw.jsp?MSD="_MSD_"&W3ORDLS="_ORD_"&RCV=1"
 I $$SNDM^W3SNDHMH(MSD,ORD,EMAIL_";"_LINK_";"_DET,ISHUR)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
