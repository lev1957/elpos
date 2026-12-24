W4REPSHV(PRM) ; ----  SHIDUR SHVA DETAILS [ 18.06.26 11:09 ] [ 07.06.26 11:28 ] [ 04.06.26 15:24 ] 
 N (JB,%ARG,%REM,PRM)
 ;
 ;;S ^AA("W4REPSHV","PRM")=PRM
 D CR(PRM)
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 D DIVBTN
 ;
 W "<table width=""100%"">",!
  W "<tr>",!
   W "<td width=""6%"" align=""center"">",!
     W "<img id=""calcid"" src=""w3calc.jpg"" alt=""Calculator"" onClick=""BOCalc('','','1')"" style=""cursor:pointer"" />",!
   W "</td>"
   W "<td width=""6%"">"
    W "<img id=""findid"" src=""w4find.png"" alt=""Find"" onClick=""BOSearch('','','1')"" style=""cursor:pointer"" />",!
   W "</td>"
   W "<td width=""10%"">&nbsp;</td>"
   W "<td style=""text-align:center;font-size:"_$$^W3FSZ(16)_";width:60%"">"_$$H2U^%L1FRM(KOT)
   W "</td>"
   W "<td width=""10%"">&nbsp;</td>"
  W "</tr>",!
 W "</table>",!
 ;
 ;;I $$NOSND^W4SNDEMV D RKZSHVA G END; -- 06/08/25
 I $$EMV4^W4SNDEMV,'$$OLDSND4^W4SNDEMV D RKZSHVA G END
 ;
 S AFTER=(PRM?1N.N)
 I AFTER D RKZSHVA
 I 'AFTER D LISTSHVA
 W "<br /><br >",!
 ;
 D CR(PRM)
 I AFTER D LISTSHVA
 I 'AFTER D RKZSHVA
END ;
 W "<br /><br >",!
 D DIVBTN
 Q
 ;
 ;
DIVBTN
 W " <div id=""divbut"" align=""center"">",!
 W "<table dir="""_$$^%W1DIR_""" >"
 W " <tr>",!
 W "  <td>"
 D ROUNDBUT^%W1JS("Print",$$^%W1DICT("BIGPRINT"),"Print()","color:green",",,,160")
 W "  </td>",!
 W "  <td>&nbsp;</td>",!
 W "  <td>"
 D ROUNDBUT^%W1JS("CSRPrint",$$^%W1DICT("CSRPRINT"),"CSRPrint('"_$G(ASM)_"','"_$P($G(ZMAN)," ")_"')","color:darkgreen",",,,160")
 W "  </td>",!
 W "  <td>&nbsp;</td>",!
 W "  <td>"
 D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red",",,,60")
 W "  </td>",!
 W " </tr>",!
 W "</table>",!
 W " </div>",!
 W "</div>",!
 ;
 Q
 ;
 ;
CR(PRM) ;
 K @$$^W4MAIN("TMPREP")
 ;
 S (SHHB,SHHK,SIHB,SIHK,SVHB,SVHK,SDHB,SDHK,SAHB,SAHK,SJHB,SJHK,SLHB,SLHK,SKHB,SKHK,SFHB,SFHK)=0
 S (SHZB,SHZK,SIZB,SIZK,SVZB,SVZK,SDZB,SDZK,SAZB,SAZK,SJZB,SJZK,SLZB,SLZK,SKZK,SKZB,SKZK,SFZB,SFZK)=0
 ;
 S KOT=" xeciyl zepken `ay zerepz "
 ;
 ;;I $$NOSND^W4SNDEMV D  Q  ; -- PELECARD ; -- 06/08/25
 I $$EMV4^W4SNDEMV&'$$OLDSND4^W4SNDEMV D  Q  ; -- PELECARD
 .I $G(PRM)="" Q
 .D GETDMP^W4EMVREP(PRM); --> MBC
 .D SETDMPPC^W4EMVREP(PRM)
 .S ZMAN=$G(MBC(PRM,"DAT"))_" "_$G(MBC(PRM,"TIME"))
 .S KOT=" "_PRM_" `zknq`  "_ZMAN_" -a "_$G(@$$^W4PRM@("ASH","MASOF"))
 .S KOT=KOT_" seqnn exceyy `ay zerepz zniyx "
 .N N S N="" F  S N=$O(MBC(PRM,N)) Q:N=""  S @N=MBC(PRM,N)
 .S SHHB=$G(MBC(PRM,"SUMH"))
 .S SHZB=$G(MBC(PRM,"SUMZ"))
 .S INDMP=PRM
 .S ASM=PRM
 ;
 S GLOB=$$^W4GL("TRAN")
 S OK=1
 S (IND,INDMP)=0
 ;
 I PRM?1N.N D
 .S INDMP=$P($G(@($$^W4GL("TRANL")_"(""ASM"","""_PRM_""")")),"^") ; IND V DUMP
 .S IND=$P($G(@($$^W4GL("TRANL")_"(""ASM"","""_PRM_""")")),"^",2) ; IND V TRANL
 .;;S ^LV("W4REPSHV","IND")=IND
 .;;S ^LV("W4REPSHV","INDMP")=INDMP
 .I 'IND S IND=$O(@GLOB@(9999999),-1)
 .I 'IND S IND=0
 .S GLOB=$$^W4GL("TRANL")_"("_IND_")"
 ;
 I GLOB["TRANL" D
 .S ASM=$P($G(@GLOB),"^",10)
 .S KVZ=$P($G(@GLOB),"^",8)
 .S ZMAN=$P($G(@GLOB),"^",11)
 .I ZMAN[":" D
 ..S KOT=" "_ASM_" `zknq`  "_ZMAN_" -a "_$G(@$$^W4PRM@("ASH","MASOF"))
 ..S KOT=KOT_" seqnn exceyy `ay zerepz zniyx "
 ;
 I $G(PRM)'=0 D CRTMP(GLOB)
 Q
 ;
 ;
CRTMP(GLOB) ;
 N N,N1,I,A,CARD,SID,MG,HEV,HEV1,SUM,SUM1,SUM2,ISKA,KOHAV,TS
 ;
 S N="",I=0 F  S N=$O(@GLOB@(N)) Q:N=""  D
 .S N1="" F  S N1=$O(@GLOB@(N,N1)) Q:N1=""  D
 ..S A=$G(^(N1)) S SID=$E(A,1,6)
 ..I $L(A)>200 Q
 ..
 ..S CARD=$P($E(A,32,50),"="),MG=$E(A,32,68)
 ..I (($E(MG,1,2)="12")!($E(MG,1,2)="20")!($E(MG,1,2)="31")),$E(MG,18)="=" D
 ...S CARD=$E(MG,37)_$E(MG,20,27) ;****10.04
 ..S CARD=$E(CARD,$L(CARD)-15,255)
 ..
 ..S HEV=$E(A,69)
 ..S HEV1=$S(HEV=1:"yi",HEV=2:"ie",HEV=3:"ic",HEV=4:"n`",HEV=5:"JC",HEV=6:"nl",1:"")
 ..S SUM=$J($TR($E(A,12,19)," ","")*.01,2,2)
 ..S KOHAV=$J($TR($E(A,20,27)," ","")*.01,2,2)
 ..S TS=+$TR($E(A,114,116)," ","") S:'TS TS=""
 ..S SUM1=+$TR($E(A,98,105)," ","") S:'SUM1 SUM1=""
 ..S SUM2=+$TR($E(A,106,113)," ","") S:'SUM2 SUM2=""
 ..S ISKA=$E(A,7,8)
 ..
 ..I ISKA<50 S SHHB=SHHB+SUM,SHHK=SHHK+KOHAV D
 ...I HEV=1 S SIHB=SIHB+SUM,SIHK=SIHK+KOHAV
 ...I HEV=2 S SVHB=SVHB+SUM,SVHK=SVHK+KOHAV
 ...I HEV=3 S SDHB=SDHB+SUM,SDHK=SDHK+KOHAV
 ...I HEV=4 S SAHB=SAHB+SUM,SAHK=SAHK+KOHAV
 ...I HEV=5 S SJHB=SJHB+SUM,SJHK=SJHK+KOHAV
 ...I HEV=6 S SLHB=SLHB+SUM,SLHK=SLHK+KOHAV
 ...I HEV=7 S SKHB=SKHB+SUM,SKHK=SKHK+KOHAV
 ...I HEV=9 S SFHB=SFHB+SUM,SFHK=SFHK+KOHAV
 ..
 ..I ISKA>50 S SHZB=SHZB+SUM,SHZK=SHZK+KOHAV D
 ...I HEV=1 S SIZB=SIZB+SUM,SIZK=SIZK+KOHAV
 ...I HEV=2 S SVZB=SVZB+SUM,SVZK=SVZK+KOHAV
 ...I HEV=3 S SDZB=SDZB+SUM,SDZK=SDZK+KOHAV
 ...I HEV=4 S SAZB=SAZB+SUM,SAZK=SAZK+KOHAV
 ...I HEV=5 S SJZB=SJZB+SUM,SJZK=SJZK+KOHAV
 ...I HEV=6 S SLZB=SLZB+SUM,SLZK=SLZK+KOHAV
 ...I HEV=7 S SKZB=SKZB+SUM,SKZK=SKZK+KOHAV
 ...I HEV=9 S SFZB=SFZB+SUM,SFZK=SFZK+KOHAV
 ..
 ..Q:$D(W4RKZSHD)
 ..
 ..N FULL S FULL=1
 ..N PSW5 S PSW5=$G(@$$^W4PRM@("PSW5"))
 ..I $$PAPJ^W4PRM,$$GETP^%W1PRM("LASTPSW")'=PSW5 S FULL=0
 ..
 ..S MB=$E(A,28) S MB1=$S(MB=1:"y",MB=2:"c",MB=4:"cv",MB=5:"nv",1:"  ")
 ..S ISKA1=$S(ISKA="00":"meqg",ISKA="01":"bx eg",ISKA="02":"yn eg",ISKA="03":"ln eg",ISKA="51":"bx kf",ISKA="52":"hia",ISKA=53:"yn kf",1:"")
 ..S ISKA1=$S($E(A,9,10)="50":"lh",$E(A,9,10)="51":"ag",1:"")_" "_ISKA1
 ..S SUMCA=SUM
 ..I ISKA>50 S SUMCA=-SUM
 ..I 'FULL S CARD="..."_$E(CARD,$L(CARD)-3,$L(CARD))
 ..S ST=SID_"\"_CARD_"\"_HEV1_"\"_SUMCA_"\"_KOHAV_"\"_ISKA1_"\"_$E(A,29)_"\"_TS_"\"_(SUM1*.01)_"\"_(SUM2*.01)_"\"_MB1
 ..S I=I+1
 ..S @$$^W4MAIN("TMPREP")@("G",I)=ST
 Q
 ;
RKZSHVA ;
 S %SCRN="W4REPSHV"
 ;
 I $G(INDMP),$D(@$$^W4GL("DUMP")@(INDMP,"PC"))>9 D
 .S %SCRN="W4REPEMV"
 .K @$$^W4MAIN("TMPREP")@("G")
 .N N,I,ST
 .S I=0,N="" F  S N=$O(@$$^W4GL("DUMP")@(INDMP,"PC",N)) Q:N=""  I N D
 ..S ST=$G(^(N))
 ..S I=I+1 
 ..S @$$^W4MAIN("TMPREP")@("G",I)=$J(ST,40)
 ;
 S %ARG("NONEXTPG")=1
 D PC1^W4DMANY
 Q
 ;
LISTSHVA ;
 S %SCRN="W4REPSHD"
 D PC1^W4DMANY
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
