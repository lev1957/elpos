W4HZGSH ; [ 17.12.26 18:04 ] [ 25.11.26 19:22 ] [ 08.09.25 04:44 ] 
 N (JB,%ARG,%BS,%REM)
 D INIT
 D SCANER^W4HZGMLZ
 ;
 S SHULH=$$SHULH
 S MLZR=$$MLZR I 'MLZR D  Q
 .W "<script>",!
 . W "Exit()",!
 .W "</script>",!
 ;
 S TAWSH=$$TAWSH
 S PG=$$PG I PG<1 S PG=1
 S BEG=$$BEG
 ;
 I $G(%ARG("NEW")) D SETCURSUG(MLZR)
 ;
 S CURSUG=$$CURSUG
 ;
 S LASTSHUL=$O(@$$^W4GL("LKH")@(1000),-1)
 ;
 I $D(SHULH),SHULH>999 K SHULH
 I $D(SHULH),SHULH>LASTSHUL K SHULH
 ;
 I $$ULAM^W4PRM,'$$GETP^%W1PRM("OLDSHOW"),'$$^W4SMALL D  Q  ;,'$$^W4TABLET
 .I $$MGR D ALL
 .D ^W4HZGULM
 ;
 S COLX=7,COLY=5,SH=1,US="1=1"
 I $$^W4SMALL D
 .S COLX=$$COLXSH^W4PRM
 .S COLY=$$COLYSH^W4PRM
 ;
 I $$^W4TABLET=1 D
 .S COLX=7
 .S COLY=4
 ;
 I $$^W4TABLET=2 D
 .S COLX=5
 .S COLY=8
 ;
 S SUGSV=0
 ;
 K BARMAN
 I $D(@$$^W4GL("P1BARMAN")@(MLZR)),$G(@$$^W4PRM@("MSD")) D  Q
 .S BARMAN="" D ^W4HZGSHB
 ;
LOOP K MTXT S I=1,J=0,N=BEG
 S SHULH=$$SHULH
 ;
 D KOT
 ;
 F  S N=$O(@$$^W4GL("LKH")@(N)) Q:N=""  Q:N>999  D:$$^W4MSD(N)  Q:I>COLY
 .N HZM S HZM=$$HZ(N)
 .I $$W6NMB(N) Q
 .I $$MOVEFROM,N=$$MOVEFROM Q
 .I $$STATUS="FREE",HZM Q
 .I $$STATUS="BUSY",'HZM Q
 .I $$NOISHUR(HZM) Q
 .;;I $$^W4ISORD(HZM),'$$MGR,'$$MNL,$$MLZRONLY,$$MKBL^W4HZMST(HZM)'=$$MLZR Q  ; POK-T TOLKO SHULH ETOGO MELZ
 .S SUGSH=$$SUGS^W4L(N)
 .I $TR($$CURSUG,",",""),(","_$$CURSUG_",")'[(","_SUGSH_",") Q  ; - POK-T TOLKO VYBR SUG SHULH
 .I $$ME,N<$$ME Q
 .I $$AD,N>$$AD Q
 .
 .S J=J+1 I J>COLX S J=1,I=I+1 Q:I>COLY
 .S LSH=N,LASTI=I,LASTJ=J
 .S MTXT(I,J,"I")=N
 .S MTXT(I,J,"TO")="ClickTable('"_N_"')"
 .
LHZG .I $$HZ(N) D  Q  ; -- OTKR HAZM
 ..N HZM,H,MLZ,MLZ1,SOAD
 ..S HZM=$$HZ(N),H=$G(@GLORD),MLZ1=""
 ..S MLZ=$P(H,"\",18) I MLZ S MLZ1=$$SHORT^W4NAME(MLZ)
 ..S SOAD=$P(H,"\",24)
 ..D MTXT(N,"BUSY")
 ..S MTXT(I,J,"STAT")=HZM_";"_SUGSH_";"_MLZ
 ..S MTXT(I,J,"BG")="white"
 ..I $$NOPAID(HZM) D
 ...S MTXT(I,J,"BORDER")="5px red solid"
 .
 .I '$$HZ(N),'$D(@$$^W4GL("FLAG")@(N)) D  Q  ;-- FREE
 ..D MTXT(N,"FREE")
 ..S MTXT(I,J,"STAT")="0;"_SUGSH
 .
 .I '$$HZ(N),$D(@$$^W4GL("FLAG")@(N)) D  Q  ;-- NEW
 ..D MTXT(N,"FREE")
 ..S MTXT(I,J,"STAT")="0;"_SUGSH
 ..S MTXT(I,J,"BORDER")="3px green solid"
 ;
MET ;
 I $L($G(LSH))>3 S LSH=""
 S LAST=$G(LSH)
 I N=""!($L(N)>3) S LAST=""
 I $G(PG) D
 .S @TMPS@("PG")=PG
 .S @TMPS@("LSH",PG)=LAST
 S @TMPS@("LSH")=LAST
 S @TMPS@("LASTI")=$G(LASTI)
 S @TMPS@("LASTJ")=$G(LASTJ)
 ;
 I $G(%ARG("NEW")),$G(SHULH),SHULH>LSH,SHULH<LASTSHUL,LAST'="" D  G LOOP
 .S (BEG,@TMPS@("BEG"))=LAST
 .S PG=PG+1,@TMPS@("PG")=PG
 ;
 D GROUP
 ;
 D FUNC
 ;
P1 ;
 D VIEW
 ;
 D ^W4PCACNT
 ;
 I '$$MOVEFROM D
 .W "<script>",!
 .W " TestStatus()",!
 .W "</script>",!
END ;
 Q
 ;
 ;
KOT ;
 S KOTMLZ=$$^W4KOTMLZ
 I $$^W4SMALL S KOTMLZ=KOTMLZ_$$NBSP^%L1FRM(10)_$$KOTTIME^W4HZGMLZ(KOTMLZ) Q
 ;
 I $$MOVEFROM D
 .S KOTMLZ=KOTMLZ_" - "_$$^%W1DICT("MOVINGITEMSFROMTABLE",$$MOVEFROM)_" : "_$$^%W1DICT("CHOICETABLE")
 ;
 I '$$MOVEFROM D
 .S KOTMLZ=$$KOTTIME^W4HZGMLZ(KOTMLZ)
 ;
 I $$MGR D
 .N SSSUM,SSSUMS,SSSOAD,SSSOADS
 .D FRMSHOW0
 .
 .N TB S TB="" ;;I '$$SYS^W4DLVCSR S TB="<hr>"
 .S TB=TB_"<table width=""98%"" align=""center"" style=""border-top:solid grey 1px"">"
 .
 .D SHOW(0)
 .I $$SYS^W4DLVCSR D SHOW(1)
 .
 .S TB=TB_"</table>"
 .S KOTMLZ(1)=TB
 .S KOTMLZ("ALIGN")="center"
 Q
 ;
 ;
MTXT(N,STAT) ;
 N HESH,FIRE
 S MTXT(I,J)="<table id=""tbl"_N_""" dir="""_$$^%W1DIR_""" "
 S MTXT(I,J)=MTXT(I,J)_" width=""100%"" height=""100%"""
 ;
 N STYLE S STYLE=""
 S STYLE=STYLE_$$RAD^W3CSM("5px")_";"
 I $$BGCOLOR(N)'="" S STYLE=STYLE_"background-color:"_$$BGCOLOR(N)_";"
 I $$FGCOLOR(N)'="" S STYLE=STYLE_"color:"_$$FGCOLOR(N)_";"
 ;
 I N=$$GETP^%W1PRM("LASTNMB") D
 .S STYLE=STYLE_";border:solid 1px red"
 I N'=$$GETP^%W1PRM("LASTNMB") D
 .S STYLE=STYLE_";border:solid 1px lightgrey"
 ;
 I STAT="BUSY" D
 .I STYLE="" S STYLE="background-color:#eaeaea"
 ;
 S MTXT(I,J)=MTXT(I,J)_" style="""_STYLE_""""
 S MTXT(I,J)=MTXT(I,J)_">"
 ;
 S MTXT(I,J)=MTXT(I,J)_"<tr><td colspan=""2"" class=""cellhd"""
 ;
 I +N=+$G(SHULH) D
 .S MTXT(I,J)=MTXT(I,J)_" style=""text-decoration:underline"""
 ;
 S HESH=""
 I $$HSBP^W4HZMST(HZM) D
 .N CLR S CLR="red"
 .I $$BGCOLOR(N)="red"!($$FUNC^%UCASE($$BGCOLOR(N))["FF0000") S CLR="white"
 .S HESH="&nbsp;<span style=""font-size:"_$$^W3FSZ(7)_";color:"_CLR_";text-decoration:underline"">"_$$^%W1DICT("ACNT")_" "_$$T^%L1TIME($$HSBP^W4HZMST(HZM))_"</span>"
 ;
 S FIRE=""
 I $$FIRE^W4HZMST(HZM)'="" D
 .N CLR S CLR="red"
 .I $$BGCOLOR(N)="red"!($$FUNC^%UCASE($$BGCOLOR(N))["FF0000") S CLR="white"
 .S FIRE="<img src=""w4fire.jpg"" style=""width:9px;height:12px"">"
 .S FIRE=FIRE_"&nbsp;<span style=""font-size:"_$$^W3FSZ(8)_";color:"_CLR_";text-decoration:underline"">"
 .S FIRE=FIRE_$P($$FIRE^W4HZMST(HZM),"[")_"</span>"
 ;
 N DESC S DESCR=$$DESCR(N)
 ;
 I FIRE'=""!(HESH'="") D
 .S MTXT(I,J)=MTXT(I,J)_" ><table><tr>"
 .S MTXT(I,J)=MTXT(I,J)_"<td width=""46%"">"_FIRE_"</td>"
 .S MTXT(I,J)=MTXT(I,J)_"<td>"_N_"</td>"
 .S MTXT(I,J)=MTXT(I,J)_"<td width=""44%"">"_HESH_"</td>"
 .S MTXT(I,J)=MTXT(I,J)_"</tr></table></td></tr>"
 ;
 I FIRE="",HESH="" D
 .S MTXT(I,J)=MTXT(I,J)_" > "_" "_N_" "_DESCR_" </td></tr>"
 ;
 I STAT="BUSY" D
 .S MTXT(I,J)=MTXT(I,J)_"<tr class=""busy""><td colspan=""2"" align=""center"">"
 .N COLOR S COLOR=";color:brown"
 .S MTXT(I,J)=MTXT(I,J)_"<span style=""font-weight:bold"_COLOR_""">"_$$H2U^%L1FRM(MLZ1)_"</span>"
 .S MTXT(I,J)=MTXT(I,J)_" "_$$^%W1DICT("SOAD")_": <span class=""celldata"">"_SOAD_"</span></td></tr>"
 .Q:$$^W4SMALL  ;
 .S MTXT(I,J)=MTXT(I,J)_"<tr class=""busy""><td>&nbsp;"_$$^%W1DICT("TOPAY")
 . S MTXT(I,J)=MTXT(I,J)_" </td><td class=""celldata"">"
 . S MTXT(I,J)=MTXT(I,J)_$J($$TSHL^W4HZMST(HZM),6,1)
 . S MTXT(I,J)=MTXT(I,J)_"</td></tr>"
 .I +$$TSHL^W4HZMST(HZM)'=+$$ITRA^W4HZMST(HZM) D
 ..S MTXT(I,J)=MTXT(I,J)_"<tr class=""busy""><td>&nbsp;"_$$^%W1DICT("ITRA")
 .. S MTXT(I,J)=MTXT(I,J)_" </td><td class=""celldata"">"
 .. S MTXT(I,J)=MTXT(I,J)_$J($$ITRA^W4HZMST(HZM),6,1)
 .. S MTXT(I,J)=MTXT(I,J)_"</td></tr>"
 .I $$HRAED^W4HZMST(HZM)'?.P D  Q
 ..S MTXT(I,J)=MTXT(I,J)_"<tr><td colspan=""2"" class=""celldata"" style=""color:"_$$CUSTCOLOR($$BGCOLOR(N))_"""> [ "_$$H2U^%L1FRM($$HRAED^W4HZMST(HZM))_" ] </td></tr>"
 .I +$$TSHL^W4HZMST(HZM)=+$$ITRA^W4HZMST(HZM),'$$FAST^W4MTAW(N) D  ; -- LO SHULAM
 ..S SOAD=$$SOAD^W4HZMST(HZM) I 'SOAD D  Q
 ...S MTXT(I,J)=MTXT(I,J)_"<tr><td>&nbsp;</td></tr>"
 ..S MTXT(I,J)=MTXT(I,J)_"<tr class=""busy""><td>&nbsp;"_$$^%W1DICT("AVMSD")_" </td>"
 ..S MTXT(I,J)=MTXT(I,J)_"<td class=""celldata"">"_$J($$TSHL^W4HZMST(HZM)/SOAD,2,2)_"</td></tr>"
 .I +$$TSHL^W4HZMST(HZM)=+$$ITRA^W4HZMST(HZM),$$FAST^W4MTAW(N) D  ; -- LO SHULAM
 ..S MTXT(I,J)=MTXT(I,J)_"<tr class=""busy""><td>&nbsp;"_$$^%W1DICT("QNITEMS")_" </td>"
 ..S MTXT(I,J)=MTXT(I,J)_"<td class=""celldata"">"_$J($$TOTQN^W4HZMST(HZM),2)_"</td></tr>"
 ;
 I STAT="FREE",'$$^W4SMALL D
 .I $L($$ORDPLC(N)) D
 ..S MTXT(I,J)=MTXT(I,J)_"<tr><td style=""font-size:"_$$^W3FSZ(8)_""" >"
 ..S MTXT(I,J)=MTXT(I,J)_"<img src=""w3telblack.jpg"" width=""20"" height=""20"" />"
 ..S MTXT(I,J)=MTXT(I,J)_$$^%W1DICT("ORDEREDTO",$$ORDPLC(N))
 ..S MTXT(I,J)=MTXT(I,J)_"</td></tr>"
 .
 .I '$$MGR S MTXT(I,J)=MTXT(I,J)_"<tr><td>&nbsp;</td></tr>"
 .
 .S MTXT(I,J)=MTXT(I,J)_"<tr><td>&nbsp;</td></tr>"
 .I $$MGR D
 ..N LHL S LHL=$O(@$$^W4GL("P1HL")@(+N,99999999),-1)
 ..Q:'LHL
 ..I +$G(@$$^W4GL("P1HL")@(+N,LHL))'=P1DZ Q
 ..S MTXT(I,J)=MTXT(I,J)_"<tr><td style=""text-align:center;font-weight:bold"">"_$$^%W1DICT("SHOWHISTORY")_"</td></tr>"
 .
 .I '$L($$ORDPLC(N)) D
 ..S MTXT(I,J)=MTXT(I,J)_"<tr><td>&nbsp;</td></tr>"
 ;
 S MTXT(I,J)=MTXT(I,J)_"</table>"
 ;;S ^MTXT(I,J)=$E(MTXT(I,J),1,400)
 Q
 ;
 ;
GROUP ;
 S MGROUP(1,"I")="ALL"
 S MGROUP(1)=$$^%W1DICT("ALLKINDS")
 S MGROUP(1,"TO")="ClickGroup('ALL')"
 ;
 N COLOR,SUGS S COLOR=0
 S SUGS="" F I=2:1 S SUGS=$O(@$$^W4GL("SUGS")@(SUGS)) Q:SUGS=""  D
 .N BGCOLOR S BGCOLOR=$$BGCOLORS(SUGS)
 .N FGCOLOR S FGCOLOR=$$FGCOLORS(SUGS)
 .I $L(BGCOLOR),BGCOLOR'="FFFFFF" S COLOR=1
 .I $L(FGCOLOR),FGCOLOR'="000000" S COLOR=1
 D
 .S SUGS="" F I=2:1 S SUGS=$O(@$$^W4GL("SUGS")@(SUGS)) Q:SUGS=""  D
 ..N SUGS1 S SUGS1=$G(@$$^W4GL("SUGS")@(SUGS))
 ..D
 ...I $$TMPENG^%W1LNG,SUGS1["=" S SUGS1=$$SPA^%L1FRM($P(SUGS1,"=")),MGROUP(I)=SUGS1 Q
 ...I SUGS1["=",$L($P(SUGS1,"=",2,20)) S SUGS1=$P(SUGS1,"=",2,20)
 ...S MGROUP(I)=$$H2U^%L1FRM(SUGS1)
 ..S MGROUP(I,"I")=SUGS
 ..S MGROUP(I,"TO")="ClickGroup('"_SUGS_"')"
 ..I COLOR D
 ...S MGROUP(I,"BG")=$$BGCOLORS(SUGS)
 ...S MGROUP(I,"FG")=$$FGCOLORS(SUGS)
 Q
 ;
 ;
FUNC ;
 N NF S NF=0
 I '$D(HZGULM) D
 .I $G(@TMPS@("LSH"))="" Q
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("PGDN")
 .S MFUNC(NF,"TO")="PageDown()"
 .I $G(@TMPS@("PG"))<2 Q
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("PGUP")
 .S MFUNC(NF,"TO")="PageUp()"
 ;
 I $D(HZGULM),'$$GETP^%W1PRM("OLDSHOW") D
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("OLDSHOW")
 .S MFUNC(NF,"TO")="OldShow()"
 .S MFUNC(NF,"BG")="orange"
 .S MFUNC(NF,"FG")="black"
 ;
 I $$ULAM^W4PRM,$$GETP^%W1PRM("OLDSHOW") D
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("HOWEVERSHOW")
 .S MFUNC(NF,"TO")="HoweverShow()"
 .S MFUNC(NF,"BG")="orange"
 .S MFUNC(NF,"FG")="black"
 ;
 I '$$MOVEFROM,'$$^W4SMALL D
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("SEARCHORDER")
 .S MFUNC(NF,"TO")="FindOrder()"
 .S MFUNC(NF,"I")="FIND"
 .
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("PRESENTWATCH")
 .S MFUNC(NF,"TO")="Shaon()"
 .
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("MISC")
 .S MFUNC(NF,"TO")="Misc()"
 .S MFUNC(NF,"BG")="orange"
 .S MFUNC(NF,"FG")="black"
 ;
 I '$$POS^W4MTAW D
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("FREETABLES")
 .S MFUNC(NF,"TO")="FreeTables()"
 .S MFUNC(NF,"I")="FREE"
 .I $$STATUS="FREE" D
 ..S MFUNC(NF,"FG")=$$DAGESH
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("BUSYTABLES")
 .S MFUNC(NF,"TO")="BusyTables()"
 .S MFUNC(NF,"I")="BUSY"
 .I $$STATUS="BUSY" D
 ..S MFUNC(NF,"FG")=$$DAGESH
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("ALLTABLES")
 .S MFUNC(NF,"I")="ALL"
 .S MFUNC(NF,"TO")="AllTables()"
 .I $$STATUS="ALL" D
 ..S MFUNC(NF,"FG")=$$DAGESH
 ;
 I $$SUPER^W3PRM!$$TAW^W4PRM!$$CREDFUNC^W4PRM D CREDFUNC
 ;
 I $$MGR,'$G(@$$^W4PRM@("NOCLSMGR")) D  Q
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("DAYCLOSING")
 .S MFUNC(NF,"TO")="CloseDay()"
 .S MFUNC(NF,"BG")="red"
 .S MFUNC(NF,"FG")="white"
 ;
 I $$MSL^W4PRM D
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("TAKEAWAYORDERS")
 .S MFUNC(NF,"TO")="TakeAwayOrders()"
 .S MFUNC(NF,"BG")="orange"
 .S MFUNC(NF,"FG")="black"
 ;
 I $$MKBL^W4SETSUG(MLZR),'$$^W4SMALL,$$SYS^W4DLVCSR D
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("TODLV")
 .S MFUNC(NF,"TO")="ToDlv('"_MLZR_"')"
 .S MFUNC(NF,"BG")="orange"
 .S MFUNC(NF,"FG")="black"
 ;
 Q
 ;
CREDFUNC ;
 S NF=NF+1
 S MFUNC(NF)=$$^%W1DICT("ISSUEINVOICE")
 S MFUNC(NF,"TO")="IssueInvoice()"
 S MFUNC(NF,"BG")="lightblue"
 S MFUNC(NF,"FG")="black"
 ;
 S NF=NF+1
 S MFUNC(NF)=$$^%W1DICT("PAY4CREDIT")
 S MFUNC(NF,"TO")="Pay4Credit()"
 S MFUNC(NF,"BG")="lightblue"
 S MFUNC(NF,"FG")="black"
 ;
 I $G(@$$^W4PRM@("TMLAK")) D
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("DELIVERYDOC")
 .S MFUNC(NF,"TO")="ShippingRecord()"
 .S MFUNC(NF,"BG")="lightblue"
 .S MFUNC(NF,"FG")="black"
 ;
 I $G(@$$^W4PRM@("SPKKUP")) D
 .S NF=NF+1
 .S MFUNC(NF)=$$^%W1DICT("BACK2MLY")
 .S MFUNC(NF,"TO")="Back2Mly()"
 .S MFUNC(NF,"BG")="lightblue"
 .S MFUNC(NF,"FG")="black"
 Q
 ;
DAGESH(STAM) ;
 Q "red;text-decoration:underline"
 ;
TMPS ;
 S TMPS="^[$$^W3MAIN]TMPS(JB)"
 Q
 ;
TMPSB ;
 S TMPSB="^[$$^W3MAIN]TMPSB(JB)"
 Q
 ;
VIEW ;
 N HG S HG=75
 I $$MGR S HG=69
 I '$$MGR S KOTMLZ("MSD")=""
 S KOTMLZ("MRQ")=""
 S %ARG("GRAD")="#EFEFEF<>#FFFFFF"
 I $$^W4TABLET,'$$MGR K KOTMLZ
 D ^W4SHEET(.KOTMLZ,$$CURSUG,"","",HG)
 I '$$^W4SMALL D ^W4STAMP
 I $D(MTXT)<10,'$$MGR^W4KOTMLZ D
 .W "<script>",!
 .W "MsgI('THISKINDOFTABLENOTFINDED')",!
 .W "</script>",!
 Q
 ;
PG(STAM) D TMPS
 I $G(@TMPS@("PG"))="" Q 1
 Q $G(@TMPS@("PG"))
 ;
PGDN(PRM) ;
 N LAST,PG
 D TMPS
 S PG=$G(@TMPS@("PG"))
 I PG<1 S PG=1
 S LAST=$G(@TMPS@("LSH"))
 I LAST="" Q "END"
 S @TMPS@("BEG")=LAST
 S PG=PG+1
 S @TMPS@("PG")=PG
 Q 1
 ;
PGUP(PRM) ;
 N LAST,PG,N
 D TMPS
 S PG=$G(@TMPS@("PG"))
 I PG<2 Q "START"
 S @TMPS@("PG")=PG-1
 S @TMPS@("BEG")=$G(@TMPS@("LSH",PG-2))
 Q 1
 ;
 ;
PGBG ;
 S N=PG(PG)-1
 Q N
 ;
ESC K %L1SC(HZSCR)
 S %BS=1 G END
 ;
FREE ;
 D TMPS,TMPSB
 S @TMPS@("STATUS")="FREE"
 S @TMPSB@("STATUS")="FREE"
 S @TMPS@("PG")=1
 K @TMPS@("LSH")
 Q
BUSY ;
 D TMPS,TMPSB
 S @TMPS@("STATUS")="BUSY"
 S @TMPSB@("STATUS")="BUSY"
 S @TMPS@("PG")=1
 K @TMPS@("LSH")
 Q
ALL ;
 D TMPS,TMPSB
 S @TMPS@("STATUS")="ALL"
 S @TMPSB@("STATUS")="ALL"
 S @TMPS@("PG")=1
 K @TMPS@("LSH")
 Q
SETRNG ;
 I $$HZGSHALL^W4PRM D ALL Q
 D BUSY
 Q
 ;
HZ(NMB) ;
 N HZ S HZ=$$^W4HZFR(NMB)
 N HZM S HZM=$O(@$$^W4GL("P1HL")@(NMB,""),-1)
 I HZM="ycg"!(HZM="NEW"),$G(@$$^W4GL("P1HL")@(NMB,HZM,"POS"))=$$^W4MYDVN D  Q 0
 .K @$$^W4GL("P1HL")@(NMB,HZM)
 Q HZ
 ;
FIND ;
 S @TMPS@("STATUS")="FIND"
 S @TMPS@("PG")=1
 K @TMPS@("LSH")
 Q
 ;
HISTORY ;
 Q
 ;
SHULH(STAM) D TMPS
 Q $G(@TMPS@("SHULH"))
 ;
BEG(STAM) D TMPS
 Q $G(@TMPS@("BEG"))
 ;
LASTI(STAM) D TMPS
 Q $G(@TMPS@("LASTI"))
 ;
LASTJ(STAM) D TMPS
 Q $G(@TMPS@("LASTJ"))
 ;
TAWSH(STAM) D TMPS
 Q $G(@TMPS@("TAWSH"))
 ;
STATUS(STAM) D TMPS
 Q $G(@TMPS@("STATUS"))
 ;
MLZRONLY(STAM)
 Q (+$G(@$$^W4PRM@("MLZ"))=0)
 D TMPS
 Q $G(@TMPS@("MLZRONLY"))
 ;
MLZR(STAM)
 I $G(%ARG("MLZR")) Q %ARG("MLZR")
 Q $$GET^%W1PRM("MLZR")
 ;
MGR(STAM) ;
 I +$$MLZR=+$G(@$$^W4PRM@("PSW")) Q 1
 Q 0
 ;
MNL(STAM) ;
 N OV S OV=$$GETP^%W1PRM("MLZR") I 'OV Q 0
 I $$MNL^W4SETSUG(OV) Q 1
 Q 0 
 ;
CURSUG(STAM)
 D TMPS
 I $G(@TMPS@("CURSUG"))="" Q "ALL"
 Q $G(@TMPS@("CURSUG"))
 ;
SETSUG(GR,PR)
 D TMPS
 I '$G(PR) S @TMPS@("CURSUG")=GR
 I $G(PR) S @TMPS@("CURSUG")=$G(@TMPS@("CURSUG"))_","_GR
 S @TMPS@("PG")=1
 K @TMPS@("LSH")
 K @TMPS@("BEG")
 K @TMPS@("LASTI")
 K @TMPS@("LASTJ")
 K @TMPS@("SHULH")
 Q
 ;
SETCURSUG(MLZR) ;
 D ^W4SETSUG(MLZR)
 Q
 ;
POS(STAM)
 Q %REM
 ;
ME(STAM)
 Q $G(@$$^W4GL("P1MSMKS")@($$POS))
 ;
AD(STAM)
 Q $G(@$$^W4GL("P1MSMKS")@($$POS,"AD"))
 ;
CLEARFLAG(JB) ;
 D CLEARPOS^W4KLFL
 N MYDV S MYDV=$$^W4MYDVN
 N N S N="" F  S N=$O(@$$^W4GL("LKH")@(N)) Q:N=""  Q:N>999  D
 .N HZN S HZN=$$HZ(N)
 .I 'HZN K @$$^W4GL("W4TBSTAT")@(MYDV,N) Q
 .S @$$^W4GL("W4TBSTAT")@(MYDV,N)=HZN
 Q
 ;
CHANGE(MYDV) ;
 I $G(MYDV)="" Q 0
 N TMPS D TMPS
 N TB S TB=""
 N OK S OK=0
 N LAST S LAST=$G(@TMPS@("LSH"))
 I 'LAST S LAST=999
 N PG S PG=$G(@TMPS@("PG")) I PG<1 S PG=1
 N PREVLAST S PREVLAST=$G(@TMPS@("LSH",PG-1))
 ;
 N N S N=PREVLAST F  S N=$O(@$$^W4GL("LKH")@(N)) Q:N=""  Q:N>999  Q:N>LAST  D
 .N HZN S HZN=$$HZ(N)
 .I 'HZN,'$D(@$$^W4GL("W4TBSTAT")@(MYDV,N)) Q
 .I HZN,$G(@$$^W4GL("W4TBSTAT")@(MYDV,N))=HZN Q
 .S OK=1
 ;
 Q OK
 ;
MOVEFROM(STAM) ;
 Q $$^W4MVFROM
 ;
MVALLFREE(NMBTO) ;
 I '$G(NMBTO) Q -1
 N A,ORD,ORDTO,NMBFROM,MLZFROM,MLZTO
 S ORD=$$ORD^W4MVFROM I 'ORD Q $$MVERR(-2)
 S MLZFROM=$$MLZ^W4MVFROM I 'MLZFROM Q $$MVERR(-2.5)
 S NMBFROM=$$^W4MVFROM I 'NMBFROM Q $$MVERR(-2.7)
 S MLZTO=$$GETP^%W1PRM("MLZR") I 'MLZTO Q $$MVERR(-3)
 N LASTHZ S LASTHZ=$O(@$$^W4GL("P1HL")@(NMBTO,99999999),-1)
 ;
 I LASTHZ>ORD D  Q $S(A>0:A,1:$$MVERR(A))
 .S A=$$^W4GETHZ(ORD) I A<0 S A=A-10 Q
 .D PUT^%W1PRM("NMB",NMBTO)
 .N A1 S A1=$$GETP^%W1PRM("MOVEFROM") S $P(A1,";",4)=2
 .D PUT^%W1PRM("MOVEFROM",A1)
 .D PUT^%W1PRM("HZM",0)
 .D PUT^%W1PRM("DELROW",1)
 .S A=$$TVMVAB^W4ORDVFN(ORD,MLZFROM) I A<1 S A=A-50 Q
 .S $P(@$$^W4MAIN("TMPMV")@("HD"),"~",1)=NMBTO
 .S $P(@$$^W4MAIN("TMPMV")@("HD"),"~",18)=MLZTO
 .S ORDTO=$$MVFROM^W4ORDVFN(3) ; 2
 .I ORDTO<0 S A=ORDTO-100 Q
 .S A="9;"_ORDTO
 ;
 D KILL^W4MVFROM
 D KILLVD0^W4MVFROM
 Q $$^W4MVTBA(ORD,NMBFROM,NMBTO,MLZTO)
 ;
 ;
MVERR(ER)
 D KILL^W4MVFROM
 D KILLVD0^W4MVFROM
 Q ER
 ;
SETMLZR ;
 Q:'$G(%ARG("MLZR"))
 N OV S OV=%ARG("MLZR")
 N MLZRO S MLZRO=$$GET^%W1PRM("MLZR")
 I MLZRO'=OV D
 .D KILL^%W1PRM("HZM")
 .D KILL^%W1PRM("NMB")
 D PUT^%W1PRM("MLZR",$$DOP^W4NAME(OV))
 N LNGDF S LNGDF=$$^W4GL("W1LNG")
 I LNGDF=""!(LNGDF="H") D PUT^%W1PRM("LNG","H")
 I $D(@$$^W4GL("W4WRKENG")@(OV)) D PUT^%W1PRM("LNG","E")
 Q
 ;
DESCR(N) ;
 N DESCR S DESCR=$$SPA^%L1FRM($$LKH^W4L(N))
 I '$L(DESCR) Q ""
 I DESCR?1N.N Q ""
 N TBL S TBL=$$TV^%W1DICT($$^%W1LNG,"SHULHAN")
 I $$^W4SMALL!$$MTAW^W4MTAW,$P(DESCR," ")?1N.N,$P(DESCR," ",2)=TBL Q ""
 I $$^W4SMALL!$$MTAW^W4MTAW,$P(DESCR," ",2)?1N.N,$P(DESCR," ",1)=TBL Q ""
 I DESCR?1TBL Q ""
 I $$^%W1LNG'="H" Q ""
 Q "<span style=""font-size:"_$$^W3FSZ(8)_";color:black"">"_$$H2U^%L1FRM(DESCR)_"</span>"
 ;
BGCOLOR(SHULH) ;
 N SUGS S SUGS=$$SUGS^W4L(SHULH)
 I SUGS="" Q ""
 Q $$BGCOLORS(SUGS)
 ;
BGCOLORS(SUGS) N CV S CV=$P($G(@$$^W4GL("SUGS")@(SUGS,1)),"\")
 Q $$^W1CV(CV)
 ;
 ;
FGCOLOR(SHULH) ;
 N SUGS S SUGS=$$SUGS^W4L(SHULH)
 I SUGS="" Q ""
 Q $$FGCOLORS(SUGS)
 ;
FGCOLORS(SUGS) N FG S FG=$P($G(@$$^W4GL("SUGS")@(SUGS,1)),"\",2)
 I FG="",$L($$BGCOLORS(SUGS)) S FG="000000"
 Q $$^W1CV(FG)
 ;
RKV(RKV,COLOR) ;
 I $G(COLOR)="" S COLOR="green"
 Q "&nbsp;&nbsp;<span style=""color:"_COLOR_";font-weight:bold"">"_RKV_"</span>"
 ;
INIT ;
 N MYDVN S MYDVN=$$^W4MYDVN
 D ^W4IN
 D TMPS,TMPSB
 D GLORD^W4HZMST
 K @$$^W4GL("W4TBSTAT")@(MYDVN)
 ;
 J CLEARFLAG(JB)
 D KILL^%W1PRM("PRSNLSET")
 D KILL^%W1PRM("PRSNLMENU")
 D KILL^%W1PRM("PRSNLCUR")
 ;
 I '$$VOZVR2MLZ,'$$PSWDRG^W4PRM,'$$ASKWAITERNUMBER^W4PRM D
 .D KILL^%W1PRM("MNL")
 ;
 D ^W4CLEAR
 I $G(%ARG("NEW")) K ^[$$^W3MAIN]TMPS(JB)
 ;
 D GETTBL^W4ORDPLC($$^W4DZ)
 ;
 I $G(%ARG("FIRST")) K @TMPSB
 D PUT^%W1PRM("MZVHSB",+$G(%ARG("MZVHSB")))
 ;
 I $G(%ARG("NEW")) D
 .D KILL^%W1PRM("WASPSW")
 .K @TMPS
 .S (SHULH,@TMPS@("SHULH"))=""
 .N OLDSHOW S OLDSHOW=$$GETP^%W1PRM("OLDSHOW")
 .;;S STATDFLT=$S($$ULAM^W4PRM&(OLDSHOW=2!(OLDSHOW=1&'$$HZGSHALL^W4PRM)):"BUSY",'$$ULAM^W4PRM&'$$HZGSHALL^W4PRM:"BUSY",1:"ALL")
 .S STATDFLT=$S($$ULAM^W4PRM&(OLDSHOW=2!(OLDSHOW=1&'$$HZGSHALL^W4PRM)):"BUSY",$G(@$$^W4PRM@("DFLTBUSY")):"BUSY",1:"ALL")
 .I OLDSHOW=2 D PUT^%W1PRM("OLDSHOW",1)
 .;;S STATDFLT="ALL"
 .S (GR,@TMPS@("STATUS"))=STATDFLT
 .S (CURSUG,@TMPS@("CURSUG"))=STATDFLT
 .N POSGRT S POSGRT=+$G(@$$^W4GL("W4POSGRT")@(MYDVN))
 .I POSGRT D SETSUG(POSGRT)
 .I $$ALL^W4MVFROM=1!($$ALL^W4MVFROM=3) D FREE
 .I $$ALL^W4MVFROM=2 D BUSY
 .I $$MGR D
 ..I $L($G(@TMPSB@("STATUS"))) S @TMPS@("STATUS")=@TMPSB@("STATUS") Q
 ..D BUSY
 .S (PG,@TMPS@("PG"))=1
 .N HZM S HZM=$$GET^%W1PRM("HZM")
 .I $$^W4ISORD(HZM),'$$MOVEFROM S SHULH=$$NMB^W4HZMST(HZM) S @TMPS@("SHULH")=SHULH
 .I '$G(@$$^W4PRM@("MLZ")) S @TMPS@("MLZRONLY")=1
 .
 ;
 I $$ZAHI^W4PRM=2,'$$MGR^W4KOTMLZ D
 .S %ARG("MLZR")=$G(@$$^W4GL("W4POSWTR")@(MYDVN))
 .I '%ARG("MLZR") S %ARG("MLZR")="00001"
 .D PUT^%W1PRM("MLZR",%ARG("MLZR"))
 ;
 Q
 ;
JUMP(NMB) ;
 ;;S ^AA("W4HZGSH-JUMP","NMB")=NMB
 N %ARG,MLZ
 S %ARG("NEW")=1,%ARG("JUMP")=1
 D INIT^W4HZGMLZ D INIT^W4HZGSH
 ;;S NMB=$$^W4PRMSRV(NMB)
 S MLZ=""
 I NMB[";" S MLZ=$P(NMB,";",2),NMB=$P(NMB,";")
 D:NMB PUT^%W1PRM("NMB",NMB),PUT^%W1PRM("LASTNMB",NMB)
 I MLZ S MLZ=$TR($J(MLZ,5)," ",0) D PUT^%W1PRM("MLZR",MLZ)
 D SET^W4KLFL(NMB)
 Q $$^W4HZFR(NMB)
 ;
 ;
SHOW(PRMSL) ;
 N QNORD,QNORDS,SSUM,SSUMS,SSOAD,SSOADS,AVRG,AVRGS
 D FRMSHOW
 ;
 S TB=TB_"<tr><td>"
 N OPORD S OPORD="QNOPENORDERS"
 I PRMSL S OPORD="QNOPENDLVORDERS"
 S TB=TB_$$^%W1DICT(OPORD)_"</td><td>"_$$RKV(QNORD)_"</td>"
 S TB=TB_"<td>"_$$^%W1DICT("TOSUM")_"</td><td>"_$$RKV($J(SSUM,2,2))_"</td>"
 ;
 I 'PRMSL D
 .S TB=TB_"<td>"_$$^%W1DICT("GUESTSQN")_"</td><td>"_$$RKV(SSOAD)_"</td>"
 .S TB=TB_"<td>"_$$^%W1DICT("AVMSD")_"</td><td>"_$$RKV($J(AVRG,2,2))_"</td>"
 ;
 I PRMSL D
 .S TB=TB_"<td>&nbsp;</td><td>&nbsp;</td>"
 .S TB=TB_"<td>&nbsp;</td><td>&nbsp;</td>"
 ;
 S TB=TB_"<td>&nbsp;</td>"
 I 'PRMSL D
 .S TB=TB_"<td style=""font-weight:bold"">"_$$^%W1DICT("TOTMANY")_"</td>"
 .S TB=TB_"<td> "_$$RKV($J(SSSUM+SSSUMS,2,2),"brown")_"</td>"
 ;
 I PRMSL D
 . S TB=TB_"<td style=""font-weight:bold"">"_$$^%W1DICT("TOTCLORDERS")_"</td>"
 . S TB=TB_"<td>"_$$RKV($J(SSSUMS,2,2),"brown")_"</td>"
 ;
 S TB=TB_"</tr>"
 ;
 N CLORD S CLORD="QNCLOSEORDERS"
 I PRMSL S CLORD="QNCLOSEDLVORDERS"
 S TB=TB_"<tr><td>"
 S TB=TB_$$^%W1DICT(CLORD)_"</td><td>"_$$RKV(QNORDS)_"</td>"
 S TB=TB_"<td>"_$$^%W1DICT("TOSUM")_"</td><td>"_$$RKV($J(SSUMS,2,2))_"</td>"
 ;
 I 'PRMSL D
 .S TB=TB_"<td>"_$$^%W1DICT("GUESTSQN")_"</td><td>"_$$RKV(SSOADS)_"</td>"
 .S TB=TB_"<td>"_$$^%W1DICT("AVMSD")_"</td><td>"_$$RKV($J(AVRGS,2,2))_"</td>"
 ;
 I PRMSL D
 .S TB=TB_"<td>&nbsp;</td><td>&nbsp;</td>"
 .S TB=TB_"<td>&nbsp;</td><td>&nbsp;</td>"
 ;
 S TB=TB_"<td>&nbsp;</td>"
 ;
 I 'PRMSL,SSSOAD+SSSOADS D
 . S TB=TB_"<td style=""font-weight:bold"">"_$$^%W1DICT("TOTAVMSD")_"</td>"
 . S TB=TB_"<td>"_$$RKV($J((SSSUM+SSSUMS)/(SSSOAD+SSSOADS),2,2),"brown")_"</td>"
 ;
 I 'PRMSL,'(SSSOAD+SSSOADS) D
 . S TB=TB_"<td>&nbsp;</td>"
 ;
 S TB=TB_"</tr>"
 Q
 ;
ORDPLC(NMB) ;
 Q $G(TBLORD(NMB))
 ;
CUSTCOLOR(BGCLR) ;
 I $E(BGCLR)="F" Q "black"
 Q "red"
 ;
NOPAID(HZ) ; 
 N PAIDTIME
 S PAIDTIME=$$PAIDTIME^W4PRM
 I 'PAIDTIME Q 0
 N LASTJB
 S LASTJB=$O(@$$^W4ORD@(HZ,"JB",9999999999),-1) 
 I 'LASTJB Q 0
 N LASTTIME S LASTTIME=$G(@$$^W4ORD@(HZ,"JB",LASTJB))
 S LASTTIME=$P(LASTTIME,"  ",2) 
 N H S H=LASTTIME*3600+($P(LASTTIME,":",2)*60)
 N RZN S RZN=$P($H,",",2)-H
 I RZN>(PAIDTIME*60)!(RZN<0) Q 1 
 Q 0 
 ;
FRMSHOW0 ;
 S (SSSUM,SSSUMS,SSSOAD,SSSOADS)=0
 I '$D(P1DZ) S P1DZ=$$^W4DZ
 N N S N="" F  S N=$O(@$$^W4GL("P1H")@(P1DZ,N)) Q:N=""  D
 .I '$$TSHL^W4HZMST(N) Q
 .I '$$^W4CLOSE(N) D
 ..S SSSUM=SSSUM+$$TSHL^W4HZMST(N)
 ..S SSSOAD=SSSOAD+$$SOAD^W4HZMST(N)
 .I $$^W4CLOSE(N) D
 ..S SSSUMS=SSSUMS+$$TSHL^W4HZMST(N)
 ..S SSSOADS=SSSOADS+$$SOAD^W4HZMST(N)
 Q
 ;
FRMSHOW ; 
 S (QNORD,QNORDS,SSUM,SSUMS,SSOAD,SSOADS)=0,(AVRG,AVRGS)=""
 S PRMSL=+$G(PRMSL)
 N N S N="" F  S N=$O(@$$^W4GL("P1H")@(P1DZ,N)) Q:N=""  D
 .I 'PRMSL,$$HZM^W4MSL(N) Q
 .I PRMSL,'$$HZM^W4MSL(N) Q
 .I '$$^W4CLOSE(N) D
 ..S QNORD=QNORD+1
 ..S SSUM=SSUM+$$TSHL^W4HZMST(N)
 ..S SSOAD=SSOAD+$$SOAD^W4HZMST(N)
 .I $$^W4CLOSE(N) D
 ..S QNORDS=QNORDS+1
 ..S SSUMS=SSUMS+$$TSHL^W4HZMST(N)
 ..S SSOADS=SSOADS+$$SOAD^W4HZMST(N)
 I SSOAD S AVRG=SSUM/SSOAD
 I SSOADS S AVRGS=SSUMS/SSOADS
 Q
 ;
MZVHSB() ; 
 I $G(%ARG("MZVHSB")) Q 1
 ;;I $$GETP^%W1PRM("MZVHSB") Q 1
 Q 0 
 ;
PCHSB(PRM)
 N HZM S HZM=$$^W4HZFR(PRM)
 I HZM<1 Q "NOTORDER"
 D PUT^%W1PRM("HSBENG",0)
 Q $$PCHSB^W4MENUBT(HZM)
 ;
MZVFIRE() ; 
 I $G(%ARG("MZVFIRE")) Q 1
 Q 0 
 ;
PCFIRE(PRM)
 N HZM S HZM=$$^W4HZFR(PRM)
 I HZM<1 Q "NOTORDER"
 Q $$PCHSB^W4MENUBT(HZM)
 ;
W6NMB(NMB) ; 
 N OK S OK=0
 N N S N="" F  S N=$O(@$$^W4GL("W6")@(N)) Q:N=""  D  Q:OK
 .I $G(^(N,"NMB"))=NMB S OK=1 
 Q OK
 ;
VOZVR2MLZ()
 I $$POS^W4MTAW!$$TOITEMS^W4PAYFN Q 2
 I $$MGR^W4KOTMLZ!$$TOTABLES^W4PAYFN Q 1
 Q 0 
 ;
NOISHUR(HZM) 
 I $$^W4ISORD(HZM),'$$MGR,'$$MNL,$$MLZRONLY,$$MKBL^W4HZMST(HZM)'=$$MLZR Q 1
 Q 0 
 
 
 
 
 
 
 
 


