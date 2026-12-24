W4CRULAM ; [ 06.11.13 15:14 ] [ 19.05.13 08:42 ] [ 18.05.13 18:42 ]
 N (JB,%ARG,%REM)
 D IN
 D TMPBC K @TMPBC@("CUR")
 S %ARG("UR")=+$G(%ARG("UR"))
 S UR=%ARG("UR")
 D PUT^%W1PRM("CRULUR",UR)
 S ULAM=$G(%ARG("ULAM")) S:'ULAM ULAM=1
 D PUT^%W1PRM("CRULAM",ULAM)
 D TMPBC S @TMPBC@("CUR","UR")=UR
 S @TMPBC@("CUR","ULAM")=ULAM
 ;
 S TYPE="T"
 I UR=0 S TYPE="S"
 ;
 W "<div align=""center"">"
 S NMARCH=$$GETP^%W1PRM("NMARCH")
 I NMARCH="" W "<br>",!
 E  W "<span style=""font-weight:bold;font-family:"_$$FONTFM^W3CSS_""">"_$$H2U^%L1FRM($$INVH^%L1FRM($$CNWEB^%L1FRM(NMARCH)))_"</span>",!
 W "<table border=""0"" dir="""_$$^%W1DIR_""" width=""100%"" >"
  W "<tr>"
   W "<td>"
    W "<table cellspacing=""5px"" style=""font-size:"_$$^W3FSZ(12)_"""><tr>"
     W "<td>"_$$^%W1DICT("ULAM")_"</td>"
     D
     .N I F I=1:1:3 D
     ..W "<td dir=""LTR"" "
     .. W " style=""padding-left:5px; padding-right:5px"
     .. I I=+$$ULAM W ";cursor:pointer;background-color:white;border:solid 1px orange"
     .. E  W ";background-color:grey;cursor:pointer"
     .. W """"
     .. W " onClick=""ChangeUlam('"_I_"')"" >"
     .. W:'I "&nbsp;" W I W:'I "&nbsp;"
     ..W "</td>"
    W "</tr></table>",!
   W "</td>",!
   W "<td>&nbsp;</td>",!
   ;
   W "<td colspan=""6"" style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold;text-align:center"">"
    W $$H2U^%L1FRM($$ULAMNAME)
   W "</td>",!
  W "</tr>",!
  ;
  W "<tr>"
   W "<td "_$$^%W1ALIGN_">"
   W "<input type=""button"" value="""_$$^%W1DICT("GENERALPARAMETERS")_""" "
    W " onClick=""GeneralPrm()"" />"
   W "</td>",!
   W "<td>"
   W "<input type=""button"" value="""_$$^%W1DICT("SHULHANPRM")_""" "
   W " onClick=""ShulhanPrm()"" />"
   W "</td>"
   ;
   W "<td>"
    W "<table cellspacing=""3px"" cellspadding=""3px""><tr>"
     W "<td>"_$$^%W1DICT("LEVEL")_"</td>"
     D
     .N I F I=0:-1:-1 D  ; -2
     ..W "<td dir=""LTR"" "
     .. I I=+$$UR W "style=""cursor:pointer;background-color:white;border:solid 1px orange"" "
     .. E  W "style=""background-color:grey;cursor:pointer"" "
     .. W " onClick=""ChangeLevel('"_I_"')"" >"
     .. W:'I "&nbsp;" W I W:'I "&nbsp;"
     ..W "</td>"
    W "</tr></table>",!
   W "</td>",!
   ;
   W "<td>&nbsp;</td>",!
   W "<td align=""center"">"
    D ROUNDBUT^%W1JS("OpenArch",$$^%W1DICT("OPENARCH"),"OpenArch()","color:black",",,,90")
   W "</td>"
   W "<td align=""center"">"
    D ROUNDBUT^%W1JS("Save",$$^%W1DICT("SAVEARCH"),"SaveArch()","color:darkgreen",",,,90")
   W "</td>"
   W "<td align=""center"">"
    D ROUNDBUT^%W1JS("Save",$$^%W1DICT("DELARCH"),"OpenArch('1')","color:red",",,,110")
   W "</td>"
   W "<td>&nbsp;</td>",!
   W "<td align=""center"">"
    D ROUNDBUT^%W1JS("Delete",$$^%W1DICT("DELETELEVEL"),"Delete()","color:darkred",",,,100")
   W "</td>"
   ;
   W "<td align=""center"">"
    D ROUNDBUT^%W1JS("Save",$$^%W1DICT("SAVE"),"Save()","color:green",",,,60")
   W "</td>"
   ;
   W "<td align=""center"" >"
    D ROUNDBUT^%W1JS("Save",$$^%W1DICT("BACK"),"AskSave()","color:red",",,,60")
   W "</td>"
   D
   .W "<td>"_$$^%W1DICT("GRID")
   . W " <input type=""checkbox"" "
   . I $$GRID W " checked=""checked"" "
   . W " onClick=""Grid(this)"" "
   . W " />"
   .W "</td>"
  W "</tr>",!
 W "</table>",!
 ;
 W "<br>",!
 ;
 W "<div>",!
 D NOSELECT^%W1JS
 D SHOWULAM(+$G(%ARG("UR")))
 W "</div>",!
 ;
END ;
 W "</div>",!
 Q
 ;
GETMAIN(PRM) ;
 N L,C D TMPULI
 S L=$P(PRM,";")
 S C=$P(PRM,";",2)
 N M S M=L_"-"_C
 I '$D(@TMPULI@(M)) Q L_"-"_C
 Q $P(@TMPULI@(M),",",2)
 ;
SHULH(MAIN)
 I +$$UR'=0 Q "NO"
 N L,C D TMPUL,TMPULI
 S L=$P(PRM,";")
 S C=$P(PRM,";",2)
 N SH S SH=$$CELLCONT(L,C)
 I SH,$$CELLTYPE(L,C)="S" Q SH
 Q "NO"
 ;
UR(STAM)
 N UR
 S UR=+$$GETP^%W1PRM("CRULUR")
 Q UR
 ;
ULAM(STAM)
 N ULAM
 S ULAM=+$$GETP^%W1PRM("CRULAM")
 S:ULAM<1 ULAM=1
 Q ULAM
 ;
IN ;
 S LINES=$$LINEMAX
 S COLS=$$COLMAX
 D WDHG
 Q
 ;
INIT ;
 D KILL^%W1PRM("CRULPR")
 D KILL^W4CRULCN
 S UR=0
 N TMPUL,TMPULI,TMPULZ,TMPULS,TMPULSI,TMPULSU
 D KILLTMPUL
 N ULAM S ULAM=$G(%ARG("ULAM"))
 I 'ULAM S ULAM=$$GETP^%W1PRM("CRULAM")
 I 'ULAM S ULAM=1
 D PUT^%W1PRM("CRULAM",ULAM)
 ;
 D TMPBC
 ;
 K @TMPBC
 M @TMPBC=@$$^W4GL("W4ULAM")@(ULAM)
 ;
 I '$D(@$$^W4GL("W4ULAM")@(0,0,"S")),$D(@$$^W4GL("W4ULAM")@(1,0,"S")) D
 .M @$$^W4GL("W4ULAM")@(0,0,"S")=@$$^W4GL("W4ULAM")@(1,0,"S")
 .K @$$^W4GL("W4ULAM")@(1,0,"S")
 ;
 K @TMPBC@(0,"S")
 M @TMPBC@(0,"S")=@$$^W4GL("W4ULAM")@(0,0,"S")
 ;
 D GETTMP(UR)
 Q
 ;
 ;
BACK ;
 D KILLTMPUL
 K @TMPBC
 D KILL^%W1PRM("CRULPR")
 Q
 ;
TMPUL D TMPUL^W4CRULPR
 Q
TMPULI D TMPULI^W4CRULPR
 Q
TMPULZ D TMPULZ^W4CRULPR
 Q
 ;
TMPULS D TMPULS^W4CRULSH
 Q
 ;
TMPULSI D TMPULSI^W4CRULPR
 Q
 ;
TMPULSU D TMPULSU^W4CRULPR
 Q
 ;
LINEMAX(STAM) ;
 N LM D TMPBC
 S LM=$P($G(@TMPBC),";")
 I 'LM Q $$DFLTLINES+1
 Q (LM+1)
 ;
COLMAX(STAM) ;
 N CM D TMPBC
 S CM=$P($G(@TMPBC),";",2)
 I 'CM Q $$DFLTCOLS+1
 Q (CM+1)
 ;
DFLTLINES(STAM) Q 30
DFLTCOLS(STAM) Q 18
 ;
DFLTCELLWIDTH(STAM) ;
 N WDC S WDC=$$GETP^%W1PRM("WDC")
 I 'WDC S WDC=50
 Q WDC
 ;
DFLTCELLHEIGHT(STAM) ;
 N HGC S HGC=$$GETP^%W1PRM("HGC")
 I 'HGC S HGC=40
 Q HGC
 ;
ULAMBG(STAM) ;
 N BGUL D TMPBC
 S BGUL=$P($G(@TMPBC),";",3)
 Q BGUL
 ;
ULAMNAME(STAM) ;
 N ULNM D TMPBC
 S ULNM=$P($G(@TMPBC),";",6)
 Q ULNM
 ;
CELL(I,J) ;
 I '$G(I) Q ""
 I '$G(J) Q ""
 D TMPUL,TMPULI
 N MAIN S MAIN=$$CELLMAINI(I,J) I MAIN="" Q 0
 Q $G(@TMPUL@(MAIN))
 ;
CELLMAINI(I,J) ;
 Q $P($$CELLI(I,J),",",2)
 ;
CELLI(I,J) ;
 D TMPULI
 I '$G(I) Q ""
 I '$G(J) Q ""
 Q $G(@TMPULI@(I,J))
 ;
CELLTYPEI(I,J) ;
 Q $P($$CELLI(I,J),",")
 ;
CELLTYPE(I,J) ;
 Q $P($$CELL(I,J),";")
 ;
CELLCONT(I,J) ;
 Q $P($$CELL(I,J),";",2)
 ;
CELLROWS(I,J) ;
 Q $P($$CELL(I,J),";",3)
 ;
CELLCOLS(I,J) ;
 Q $P($$CELL(I,J),";",4)
 ;
CELLBK(I,J) ;
 Q $P($$CELL(I,J),";",5)
 ;
CELLBW(I,J) ;
 Q $P($$CELL(I,J),";",6)
 ;
CELLBM(I,J) ;
 Q $P($$CELL(I,J),";",7)
 ;
CELLBC(I,J) ;
 Q $P($$CELL(I,J),";",8)
 ;
CELLFN(I,J) ;
 Q $P($$CELL(I,J),";",9)
 ;
CELLFNSZ(I,J) ;
 Q $P($$CELL(I,J),";",10)
 ;
CELLALGN(I,J) ;
 Q $P($$CELL(I,J),";",11)
 ;
CELLBG(I,J) ;
 Q $P($$CELL(I,J),";",12)
 ;
CELLFG(I,J) ;
 Q $P($$CELL(I,J),";",13)
 ;
CELLFST(I,J) ;
 Q $P($$CELL(I,J),";",14)
 ;
 ;
CELLCONTI(I,J) ;
 Q $P($$CELLI(I,J),",",2) ;
 ;
CELLFREEI(I,J) ;
 D TMPULI
 I '$D(@TMPULI@(I,J)) Q 1
 Q 0
 ;
SHOW ;
 N LINES,COLS,UR
 S LINES=$$LINEMAX
 S COLS=$$COLMAX
 S ULAM=$$ULAM
 S UR=$$UR
 N I,J,TMPUL,TMPULI,TMPULS,TYPE D TMPUL,TMPULI,TMPULS
 ;
 W "<table id=""TblUlam"" dir="""_$$^%W1DIR_""" "
  I $$GRID,'$D(HZGULM) W " border=""1"" "
  W " style=""position:absolute"
  W ";width:"_(COLS*WDC)_"px"
  W ";left:20px"
  ;;W ";top:100px"
  W ";z-Index:"_(UR*10)
  W ";table-layout:fixed"
  I $L($$ULAMBG),UR=-1 W ";background:"_$$ULAMBG
  W """ "
  W " cellspacing=""0"" cellpadding=""0"" align=""center"" "
  I '$D(HZGULM) W " onmousemove=""MouseMove(event)"" onmouseup=""MouseUp()"" "
 W ">",!
  ;
 F I=1:1:LINES D
  .W " <tr height="""_$S(I=1&$D(HZGULM):0,1:HGC)_"px"">",!
  .F J=1:1:COLS D
  ..I I=1,J>1 D  Q  ; -- NUMERAZIYA STOLBZOV
  ...W "  <td style=""text-align:center"" width="""_WDC_"px"">"
  ...I $D(HZGULM) W "" ; &nbsp;
  ...E  W (J-1) W:J<11 "&nbsp;"
  ...W "</td>",!
  ..
  ..I J=1,I=1 W "<td width=""20px"">"_$S($D(HZGULM):"",1:"&nbsp;")_"</td>",! Q  ;-- NUMERAZIYA STROK
  ..I J=1,I>1 D  Q
  ...W "<td>"
  ...I $D(HZGULM) W "" ;W "&nbsp;"
  ...E  W (I-1)
  ...W "</td>"
  ..
  ..N I1,J1 S I1=I-1,J1=J-1
  ..
  ..I $$CELLMAINI(I1,J1)=(I1_"-"_J1) D  Q  ; -- BUSY
  ...S TYPE=$$CELLTYPE(I1,J1)
  ...;
  ...I TYPE="S" D SHOWTABLE(I1,J1) Q
  ...
  ...W "<td colspan="""_$$CELLCOLS(I1,J1)_""" "
  ...W " rowspan="""_$$CELLROWS(I1,J1)_""" "
  ...
  ...I TYPE="T" D STYLETEXT(I1,J1)
  ...I TYPE="I" W " align=""center"" "
  ...
  ...I TYPE'="S" D
  ....I '$D(HZGULM) W " onmousedown=""MouseDown(this,'"_I1_"','"_J1_"',true,event)"" "
  ...W ">"
  ...
  ...I TYPE="T" D
  ....N CN S CN=$$CELLCONT(I1,J1) I CN="" W "&nbsp;" Q
  ....W $$H2U^%L1FRM(CN)
  ...
  ...I TYPE="I" D SHOWIMG(I1,J1)
  ...
  ...W "</td>",!
  ..
  ..I $$CELLFREEI(I1,J1) D  Q
  ...W "<td "
  ...I '$D(HZGULM),'$D(URSHOW) W " onClick=""ClickCell('"_I1_"','"_J1_"',this)"" "
  ...W ">"
  ... W "&nbsp;"
  ...W "</td>"
  .W " </tr>",!
 W "</table>",!
 Q
 ;
 ;
SAVE ;
 N TMPUL,TMPULI,TMPULZ,TMPULS,TMPBC,UR
 D TMPALL
 N ULAM S ULAM=$$GETP^%W1PRM("CRULAM")
 I ULAM<1 S ULAM=1
 ;
 S UR=$$UR Q:UR=""
 ;
 K @$$^W4GL("W4ULAM")@(ULAM)  ;,UR)
 ;
 D SAVETMP
 K @TMPBC@(UR)
 M @TMPBC@(UR)=@TMPBC@("CUR")
 M @$$^W4GL("W4ULAM")@(0,0,"S")=@TMPBC@(0,"S")
 K @TMPBC@(0,"S")
 M @$$^W4GL("W4ULAM")@(ULAM)=@TMPBC
 ;
 D KILLTMPUL
 K @TMPBC
 Q
 ;
SAVEARCH(NAME) ;
 N TMPUL,TMPULI,TMPULZ,TMPULS,TMPBC,UR
 D TMPALL
 N ULAM S ULAM=$$GETP^%W1PRM("CRULAM")
 I ULAM<1 S ULAM=1
 ;
 S UR=$$UR Q:UR=""
 ;
 K @$$^W4GL("W4ULAMA")@(NAME,ULAM) ;,UR)
 ;
 D SAVETMP
 K @TMPBC@(UR)
 M @TMPBC@(UR)=@TMPBC@("CUR")
 ;
 M @$$^W4GL("W4ULAMA")@(NAME,ULAM)=@TMPBC
 Q
 ;
 ;
DEL ;
 N TMPUL,TMPULI,TMPULZ,TMPULS
 D TMPALL
 N ULAM S ULAM=$$GETP^%W1PRM("CRULAM")
 I ULAM<1 S ULAM=1
 ;;S UR=$$UR
 ;;K @$$^W4GL("W4ULAM")@(ULAM,UR)
 S UR=$$UR
 K @TMPBC@(UR)
 K @TMPBC@("CUR")
 D KILLTMPUL
 Q
 ;
KILLTMPUL ;
 D TMPALL
 K @TMPUL,@TMPULI,@TMPULZ,@TMPULS,@TMPULSI,@TMPULSU
 D KILL^%W1PRM("UPLPICFILE")
 Q
 ;
TMPALL ;
 D TMPUL,TMPULI,TMPULZ,TMPULS,TMPULSI,TMPULSU,TMPBC
 Q
 ;
SHOWOPT(STAM) ;
 Q $G(%ARG("SHOW"))
 ;
SHOWTABLE(MI,MJ) ;
  N (JB,%ARG,%REM,MI,MJ,HZGULM)
  N SH,HZM S SH=$$CELLCONT(MI,MJ)
  N COLS,ROWS
  S COLS=$$CELLCOLS(MI,MJ)
  S ROWS=$$CELLROWS(MI,MJ)
  W "<td colspan="""_COLS_""" "
  W " rowspan="""_ROWS_""" "
   ;
   S HZM=""
   I $D(HZGULM) S HZM=$$^W4HZFR(SH)
   D TMPULS
   S STAT=$S(HZM:1,1:0)
   S SUGS=$$SUGS^W4L(SH)
   S FN=$$SHULHFN^W4CRULSH I FN="" S FN="Arial"
   S FSZ=$$SHULHFNSZ^W4CRULSH I FSZ="" S FSZ=12
   S BG=$$SHULHBG^W4CRULSH(SUGS) I BG="" S BG="white"
   S FG=$$SHULHFG^W4CRULSH(SUGS,STAT) I FG="" S FG="black"
   S PIC=$$SHULHPIC^W4CRULSH(SUGS)
   S NOSHOW=$$NOSHOWTBL(SH)
   ;
   I NOSHOW D
   .S BG="lightgrey",FG="grey",PIC=""
   ;
   W " style=""text-align:center;"
    W "cursor:pointer;"
    W "font-family:"_FN_";"
    W "font-size:"_$$^W3FSZ(FSZ)_";"
    W "background-color:"_BG_";"
    I $L(PIC) W "background-image:url('"_$$PATHWEB^W3UPLPIC($$GETP^%W1PRM("MSD"))_PIC_"');"
    W "color:"_FG_";"
    W "font-weight:bold"
    D
    .N BK,BW,BC,BM D TMPULS
    .S BK=$P($G(@TMPULS),";",4)
    .S BW=$P($G(@TMPULS),";",5)
    .S BM=$P($G(@TMPULS),";",6)
    .S BC=$$BORDCOLOR^W4CRULSH(SUGS,STAT)
    .D SHOWBORD(BK,BW,BC,BM)
    W """ "
   I 'NOSHOW D
   .I '$D(HZGULM) W " onmousedown=""MouseDown(this,'"_MI_"','"_MJ_"',true,event)"" "
   .I $D(HZGULM) W " onClick=""ClickCell('"_MI_"','"_MJ_"',this)"" "
  W ">"
   ;
   W SH
  W "</td>"
  ;
  I HZM,$G(@$$^W4PRM@("ULAMTBLABEL")) D  ; --- SHOW TEXT FOR TABLE
  .N MLZ,MLZ1,SOAD,TXT
  .S MLZ=$$MKBL^W4HZMST(HZM)
  .S MLZ1=$$^W4NAME(MLZ)
  .S SOAD=$$SOAD^W4HZMST(HZM)
  .D TMPUL,TMPULI
  .N TSHL S TSHL=$$TSHL^W4HZMST(HZM)
  .S TXT="<E></SPAN><E>"_$J(TSHL,2,2)_"<E><SPAN STYLE=""COLOR:GREEN""><E>"
  .S TXT=TXT_" jq "
  .S TXT=TXT_"<E></SPAN><E>"_SOAD_"<E><SPAN STYLE=""COLOR:GREEN""><E>"
  .S TXT=TXT_"'eq<BR>"_MLZ1
  .N MAINTX S MAINTX=(MI+ROWS)_"-"_MJ
  .N CLRFRAME S CLRFRAME="black"
  .I $L($$HSBP^W4HZMST(HZM)) S CLRFRAME="red"
  .S @TMPUL@(MAINTX)="T;"_TXT_";1;2;solid;1;15;"_CLRFRAME_";Arial;10;center;lightyellow;black"
  .S @TMPUL@(MAINTX,MAINTX)=""
  .S @TMPUL@(MAINTX,(MI+ROWS)_"-"_(MJ+1))=""
  .N MAIN
  .S @TMPULI@(MI+ROWS,MJ)="T,"_MAINTX
  .S @TMPULI@(MI+ROWS,MJ+1)="T,"_MAINTX
  Q
  ;
  ;
NOSHOWTBL(NMB) ;
 I '$D(HZGULM) Q 0
 N HZM S HZM=$$^W4HZFR(NMB)
 I $$^W4MVFROM,NMB=$$^W4MVFROM Q 1
 I $$STATUS="FREE",HZM Q 1
 I $$STATUS="BUSY",'HZM Q 1
 I HZM>0,'$$MGR,$$MLZRONLY,$$MKBL^W4HZMST(HZM)'=$$MLZR Q 1 ; POK-T TOLKO SHULH ETOGO MELZ
 S SUGSH=$$SUGS^W4L(NMB)
 I $$CURSUG,SUGSH'=$$CURSUG Q 1 ; - POK-T TOLKO VYBR SUG SHULH
 I $$ME,NMB<$$ME Q 1
 I $$AD,NMB>$$AD Q 1
 Q 0
 ;
STATUS(STAM) ;
 Q $$STATUS^W4HZGSH
 ;
MGR(STAM) ;
 Q $$MGR^W4HZGSH
 ;
MLZRONLY(STAM) ;
 Q $$MLZRONLY^W4HZGSH
 ;
MLZR(STAM) ;
 Q $$MLZR^W4HZGSH
 ;
CURSUG(STAM) ;
 Q $$CURSUG^W4HZGSH
 ;
ME(STAM) ;
 Q $$ME^W4HZGSH
 ;
AD(STAM) ;
 Q $$AD^W4HZGSH
 ;
STYLETEXT(MI,MJ) ;
  N FN,SZ,AL,BG,FG,FST,BOLD,ITL,UND
  S FN=$$CELLFN(MI,MJ)
  S SZ=$$CELLFNSZ(MI,MJ)
  S AL=$$CELLALGN(MI,MJ)
  S BG=$$CELLBG(MI,MJ)
  S FG=$$CELLFG(MI,MJ)
  S FST=$$CELLFST(I1,J1)
  S BOLD=FST#2
  S ITL=(FST\2)#2
  S UND=(FST\4)#2
  W " style=""font-family:"_FN,!
  W " ;font-size:"_SZ_"pt",!
  W " ;text-align:"_AL,!
  W " ;background-color:"_BG,!
  W " ;vertical-align:middle;",!
  I BOLD W ";font-weight:bold",!
  I ITL W ";font-style:italic",!
  I UND W ";text-decoration:underline",!
  W " ;color:"_FG
  D SHOWBORDER(MI,MJ)
  W """ "
  Q
 ;
SHOWIMG(MI,MJ) ;
  N IMG S IMG=$$CELLCONT(MI,MJ)
  W "<img src="""_$$PATHWEB^W3UPLPIC($$GETP^%W1PRM("MSD"))
   W $$FUNC^%LCASE(IMG)_""" "
  W " style="""
  ;
  I '$D(W4CRULPR) D
  .N WDI,HGI,CELLCOLS,CELLROWS
  .S CELLCOLS=$$CELLCOLS(MI,MJ)
  .S CELLROWS=$$CELLROWS(MI,MJ)
  .N WDC,KF S WDC=$$CELLWIDTH^W4CRULGN,KF=0.030
  .S WDI=WDC*CELLCOLS S WDI=WDI+(CELLCOLS*$S($D(HZGULM):WDC*KF,$$GRID:1.7,1:WDC*KF))
  .S HGI=HGC*CELLROWS-2 ;;I $$GRID S HGI=HGI+CELLROWS
  .N BW S BW=$$CELLBW(MI,MJ)
  .I BW S WDI=WDI-$$BW(MI,MJ),HGI=HGI-$$BH(MI,MJ)
  .W "width:"_WDI_"px;height:"_HGI_"px"
  ;
  D SHOWBORDER(MI,MJ)
  ;
  W """ />"
  Q
  ;
SHOWBORDER(MI,MJ) ;
 N BS,BW,BC,BP
 D DEFB
 D SHOWBORD(BK,BW,BC,BM)
 Q
 ;
DEFB ;
 S BK=$$CELLBK(MI,MJ) ; -- KIND
 S BW=$$CELLBW(MI,MJ) ; WIDTH
 S BC=$$CELLBC(MI,MJ)
 S BM=$$CELLBM(MI,MJ)
 Q
 ;
SHOWBORD(BK,BW,BC,BM)
 N BRDPRM
 I BK'="",BW D
 .S BRDPRM=BK_" "_BW_"px"
 .I BC'="" S BRDPRM=BRDPRM_" "_BC
 .I BM=15 W ";border: "_BRDPRM Q
 .I BM#2 W ";border-left:"_BRDPRM
 .I (BM\2)#2 W ";border-right:"_BRDPRM
 .I (BM\4)#2 W ";border-top:"_BRDPRM
 .I (BM\8)#2 W ";border-bottom:"_BRDPRM
 Q
 ;
BW(MI,MJ) ;
 N BS,BW,BC,BP,SBW
 S SBW=0
 D DEFB
 I BK'="",BW D
 .I BM=15 S SBW=2*BW Q
 .I BM#2 S SBW=SBW+BW
 .I (BM\2)#2 S SBW=SBW+BW
 I SBW S SBW=SBW+1
 Q SBW
 ;
BH(MI,MJ) ;
 N BS,BW,BC,BP,SBW
 S SBH=0
 D DEFB
 I BK'="",BW D
 .I BM=15 S SBH=2*BW Q
 .I (BM\4)#2 S SBH=SBH+BW
 .I (BM\8)#2 S SBH=SBH+BW
 I SBH S SBH=SBH+1
 Q SBH
 ;
TMPBC ;
 S TMPBC=$$^W4MAIN("TMPULBC")
 Q
 ;
SAVETMP ;
 D TMPALL
 K @TMPBC@("CUR")
 N UR S UR=$$UR
 S @TMPBC@("CUR","UR")=UR
 M @TMPBC@("CUR","M")=@TMPUL
 M @TMPBC@("CUR","I")=@TMPULI
 ;
 I +$G(UR)=0 D
 .M @TMPBC@("CUR","S")=@TMPULS
 .M @TMPBC@("CUR","Z")=@TMPULZ
 ;
 Q
 ;
RESTTMP ;
 D KILLTMPUL
 D TMPBC
 S UR=$G(@TMPBC@("CUR","UR"))
 D GETTMP("CUR")
 D PUT^%W1PRM("CRULUR",UR)
 K @TMPBC@("CUR")
 Q
 ;
GETTMP(UR) ;
 I UR?1N D PUT^%W1PRM("CRULUR",UR)
 D KILLTMPUL
 ;
 K @TMPULSU
 N ULAM S ULAM=$$ULAM^W4CRULAM
 N UL S UL="" F  S UL=$O(@$$^W4GL("W4ULAM")@(UL)) Q:UL=""  I UL'=ULAM D
 .S N="" F  S N=$O(@$$^W4GL("W4ULAM")@(UL,0,"M",N)) Q:N=""  D
 ..S A=$G(^(N)) I $P(A,";")="S" D
 ...S C=$P(A,";",2) Q:C=""
 ...S @TMPULSU@(C)=N_";"_UL
 ;
 I '$D(@TMPBC@(UR)) Q
 ;
 M @TMPUL=@TMPBC@(UR,"M")
 M @TMPULI=@TMPBC@(UR,"I")
 I $D(@TMPBC@(UR,"S")) M @TMPULS=@TMPBC@(UR,"S")
 I $D(@TMPBC@(UR,"Z")) M @TMPULZ=@TMPBC@(UR,"Z")
 ;
 K @TMPULSI
 N N,A,C S N="" F  S N=$O(@TMPUL@(N)) Q:N=""  D
 .S A=$G(^(N)) I $P(A,";")="S" D
 ..S C=$P(A,";",2) Q:C=""
 ..S @TMPULSI@(C)=N
 ;
 Q
 ;
SAVEBC ;
 D TMPALL
 S UR=$$UR K @TMPBC@(UR)
 M @TMPBC@(UR,"M")=@TMPUL
 M @TMPBC@(UR,"I")=@TMPULI
 I $D(@TMPULS) M @TMPBC@(UR,"S")=@TMPULS
 I $D(@TMPULZ) M @TMPBC@(UR,"Z")=@TMPULZ
 Q
 ;
GET(UR) ;
 N CURUR
 S CURUR=$G(@TMPBC@("CUR","UR"))
 I +UR=+CURUR D RESTTMP D PUT^%W1PRM("CRULUR",UR) Q
 I $D(@TMPBC@(UR)) D GETTMP(UR)
 Q
 ;
GRID(STAM) ;
 Q '$G(%ARG("NOGRID"))
 ;
WDHG ;
 S WDC=$$CELLWIDTH^W4CRULGN
 S HGC=$$CELLHEIGHT^W4CRULGN
 Q
 ;
 ;
SHOWULAM(ARGUR) ;
 D IN
 D SAVETMP
 ;
 ;K URSHOW
 ;I ARGUR>-2 S URSHOW=""
 ;D GET(-2)
 ;D SHOW
 ;I ARGUR=-2 G ES
 ;
 K URSHOW
 I ARGUR>-1 S URSHOW=""
 D  I ARGUR=-1 G ES
 .D GET(-1)
 .D SHOW
 ;
 K URSHOW
 I +ARGUR=0 D
 .D RESTTMP D SHOW
ES ;
 ;
 D PUT^%W1PRM("CRULUR",ARGUR)
 Q
 ;
 ;
GETPRM(CRD) ;
 N PRM,MI,MJ,TYPE,CONT
 S MI=$P(CRD,"-"),MJ=$P(CRD,"-",2)
 S TYPE=$$CELLTYPE(MI,MJ)
 S PRM=$$CELLROWS(MI,MJ)
 S PRM=PRM_";"_$$CELLCOLS(MI,MJ)
 S PRM=PRM_";"_TYPE
 S CONT=$$CELLCONT(MI,MJ)
 I TYPE="T" S CONT=$$CLWEB^%L1FRM($$INVH^%L1FRM(CONT))
 S PRM=PRM_";"_CONT
 S PRM=PRM_";"_$$CELLBK(MI,MJ)
 S PRM=PRM_";"_$$CELLBW(MI,MJ)
 S PRM=PRM_";"_$$CELLBM(MI,MJ)
 S PRM=PRM_";"_$$CELLBC(MI,MJ)
 S PRM=PRM_";"_$$CELLFN(MI,MJ)
 S PRM=PRM_";"_$$CELLFNSZ(MI,MJ)
 S PRM=PRM_";"_$$CELLALGN(MI,MJ)
 S PRM=PRM_";"_$$CELLBG(MI,MJ)
 S PRM=PRM_";"_$$CELLFG(MI,MJ)
 S PRM=PRM_";"_$$CELLFST(MI,MJ)
 Q PRM
