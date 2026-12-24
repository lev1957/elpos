W4NETSND ; [ 17.06.26 10:57 ] [ 07.08.25 03:04 ] [ 05.05.25 13:17 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 S MSDR=$G(%ARG("MSDR"))
 ;
 D ^%W1HD("SENDAGAIN")
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",! 
  D MEADDAT
  S VV=1 D BTN
  D TBLSN
  S VV=0 D BTN
 W "</div>",!
 Q
 ;
 ;
MEADDAT ;
 W "<table dir="""_$$^%W1DIR_""" border=""0"" align=""center"" width=""60%"">",!
  W "<tr>"
   W "<td align=""center"">"
    D ^%W1DAT("MEDAT",+$H-1,$$^%W1DICT("FROMDATE"))
   W "</td>"
   W "<td align=""center"" >"
     D ^%W1DAT("ADDAT",$H-1,$$^%W1DICT("UNTILDATE"))
   W "</td>"
  W "</tr>"
 W "</table>",!
 Q
 ;
 ;
TBLSN ;
 W "<p></p>",!
 D MMRKZ^W4MRKG(MSDR)
 W "<table border=""0"" cellspacing=""0"" cellpadding=""3"" width="""_$$WD_"%"" >",!
  W "<tr>",!
   W "<td width=""65%"">"
    W "&nbsp;"
   W "</td>"
   W "<td width=""20%"" "_$$INV^%W1ALIGN_">"_$$^%W1DICT("SIGNALL")_"</td>"
   W "<td align=""center"">"
    W "<input type=""checkbox"" id=""signall"" onClick=""SignAll()"" />"
   W "</td>"
  W "</tr>",!
 W "</table>",! 
 ;
 W "<table id=""Tbl"" border=""1"" cellspacing=""0"" cellpadding=""3"" width="""_$$WD_"%"" >",! 
  W "<tr>"
   W "<th>"_$$^%W1DICT("SNIFNUMBER")_"</th>",!
   W "<th>"_$$^%W1DICT("CODEUSA")_"</th>",!
   W "<th width=""40%"">"_$$^%W1DICT("RESTNAME")_"</th>",!
   W "<th>"_$$^%W1DICT("LASTSENDINGTIME")_"</th>",!
   W "<th>"_$$^%W1DICT("SIGN")_"</th>",!
  W "</tr>",!
  ;
  S N="" F  S N=$O(MMRKZ(N)) Q:N=""  D
  .W "<tr>"
  . W "<td align=""center"" >"_N_"</td>"
  . N CODUSA S CODUSA=$$CODUSA^W3R(N)
  . W "<td style=""text-align:center;color:grey"" >"_CODUSA_"</td>"
  . W "<td>"_$$H2U^%L1FRM($G(MMRKZ(N)))_"</td>"
  . W "<td dir=""LTR"" align=""center"" width=""20%"">"
  .  W $$LASTTIME(MSDR,N) 
  . W "</td>"
  . W "<td align=""center"">"
  .  w "<input type=""checkbox"" id=""chk"_N_""">"
  . W "</td>"
  .W "</tr>",!
 W "</table>",!
 Q
 ;
BTN ;
 W "<p></p>",!
 W "<table width="""_$$WD_"%"" align=""center"" >",!
  W "<tr>" 
   W "<td id=""datsnd"" width=""20%""></td>"
   W "<td width=""20%"" >"
    I $G(VV) D
    .W "TO USA TOO <input type=""checkbox""id=""amer"" />"
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>" D ^W4SBM W "</td>"
   W "<td>" D ^W4BCK W "</td>"
   W "<td id=""datsnd"" width=""20%"">&nbsp;</td>"
  W "</tr>"
 W "</table>",!
 Q
 ;
 ;
SEND(JB,PRM) ; 
 ;;S ^AA("W4NETSND-SEND","PRM")=$G(PRM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 N MSDR,dat,MEDAT,ADDAT,DT,MEDT,ADDT,SNIF,ER 
 S MSDR=$P(PRM,"~",1) I 'MSDR S ER="NOMSDR" G SENDE
 S DAT=$P(PRM,"~",2)
 S SNIFIM=$P(PRM,"~",3,$L(PRM,"~")-1)
 ;
 N I F I=1:1:$L(SNIFIM,"~") D
 .S SNIF=$P(SNIFIM,"~",I)
 .D SEND2SNIF(MSDR,SNIF,DAT) 
 ; 
 S ER="DONE"
 H 3
 ;
SENDE D PUT^%W1PRM("NETSNDRES",ER)
 Q
 ;
 ;
SEND2SNIF(MSDR,MSD,DAT)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 N FL
 S FL="/tmp/w4netsnd"_MSDR_"-"_MSD
 C FL:(DELETE)
 O FL:(WRITE:NEWVERSION) U FL
  W "<Date>"_DAT_"</Date>",!
 C FL
 ;;S ^AA("W4NETSND-SEND2SNIF",MSDR,MSD)=$H_"\"_DAT
 N D,DT1,DT2
 S DT1=$$^%L1DC($P(DAT,"^"),3)
 S DT2=$$^%L1DC($P(DAT,"^",2),3)
 I DT2<DT1 S DT2=DT1
 ;
 ;D PUT^%W1PRM("NETSNDRES","WAIT")
 D PUT^%W1PRM("NETSNDRES",MSD)
 H 3
 Q
 ;
 ;
LASTTIME(MSDR,SNIF) ;
 N LASTTIME,LASTDT,ST
 S LASTTIME=$G(^|$$^W3MAIN|W4NETSND(MSDR,SNIF)) I LASTTIME="" Q ""
 S ST="<span style=""text-decoration:underline"">"_$ZD($P(LASTTIME,"\"),"DD.MM.YY 24:60")_"</span><BR>"
 S ST=ST_"<span style=""color:darkblue;font-size:"_$$^W3FSZ(8)_""">"
 N MDT S MDT=$P(LASTTIME,"\",3)
 N I F I=1:1:$L(MDT,",") D
 .S ST=ST_$ZD($P(MDT,",",I),"DD.MM.YY")_" "
 S ST=ST_"</span>"
 Q ST
 ;
 ;
WD() Q 60
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
