W4PRTHRK ; [ 10.06.23 16:18 ] [ 21.06.22 10:35 ] [ 05.12.21 15:17 ] 
 N (JB,%ARG)
 S JB=+$G(JB)
 S SRCH=$G(%ARG("SRCH"))
 D KILL^%W3DEB("W4PRTHRK")
 D PUT^%W3DEB("W4PRTHRK","%ARG=[%ARG")
 ;
 I $G(JB)="" W " JB number is not defined ! " Q
 ;
 I $G(%ARG("CDKV"))="" S %ARG("CDKV")=$O(@$$^W4GL("PARSUG")@(""))
 D PUT^%W1PRM("CDKV",%ARG("CDKV"))
 S FIRST=1
 W "<div id=""maindiv"" align=""center"" >",!
 W "<table id=""TblKvz"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" style=""background-color:white;color:black"" width="""_$S($$^W4TABLET=2:98,1:80)_"%"">",!
 ;
 N N,NN,I
 D GLP
 ;
 N I S I=0
 K @GLP
 I $L($G(SRCH)) S %ARG("CDKV")=""
 S N="" F  S N=$O(@$$GL@(N)) Q:N=""  D
 .I $G(%ARG("CDKV")),$$SUG^W4P(N)'=%ARG("CDKV") Q
 .I $L($G(SRCH)),'$$^W1SRCH(SRCH,N) Q
 .I $D(@$$^W4GL("P1EZH")@(N))>9 Q
 .;
 .I FIRST D KOT S FIRST=0
 .W "<tr "
 . W $$STYLE^W4PRTVW(N)
 . W ">" S I=I+1
 . W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
 .
 . W "<td align=""center"">&nbsp;"_$$NAME(N)_"&nbsp;</td>"
 . W "<td align=""center"" >"
 . W "<input type=""text"" size=""36"" id=""cmnt"_N_""" "
 . W " onChange=""SetCmnt(this)"" "
 . S HRA=$$H2U^%L1FRM($$HRA^W4P(N))
 . W " value="""_HRA_""" />",!
 . W "</td>",!
 .W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 ;
 I $$KBVRT^W4PRM D ^W4KBABCL
 Q
 ;
 ;
SAVEND(PRM) ;
 D GLP
 S PRM=$G(PRM)
 N KV
 S KV=$P(PRM,";")
 N A,N S N="" F  S N=$O(@GLP@(N)) Q:N=""  D
 .S A=$G(^(N))
 .S $P(@$$^W4GL("PAR")@(N),"**",13)=A
 ;
 K @GLP
 Q
 ;
 ;
GLP S GLP="^[$$^W3MAIN]TMPPAR(JB)"
 Q
 ;
FIRSTGR(STAM) ;
 Q $$^W3FRSTGR
 ;
SETCMNT(PRM) ;
 D PUT^%W3DEB("W4PRTHRK-SETCMNT","PRM=PRM")
 N CD,GLP,VL
 D GLP
 S CD=$P(PRM,"~")
 S CD=$P(CD,"cmnt",2) I 'CD Q 0
 S VL=$P(PRM,"~",2)
 S VL=$$CNWEB^%L1FRM(VL)
 S VL=$$INVH^%L1FRM(VL)
 S VL=$$SPA^%L1FRM(VL)
 ;
 S @GLP@(CD)=VL
 Q 1
 ;
 ;
GL(STAM) ;
 Q $$^W4GL("PAR")
 ;
NAME(N) ;
 Q $$H2U^%L1FRM($$SHEM^W4P(N))
 ;
KOT ;
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 S NMCD="ITEMCODE"
 S NMNM="ITEMNAME"
 ;
 W "<th width=""10%"">"_$$^%W1DICT(NMCD)_"</th>"
 W "<th width=""50%"">"_$$^%W1DICT(NMNM)_"</th>"
 W "<th width=""40%"">"_$$^%W1DICT("COMMENT")_"</th>"
 W "</tr>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
