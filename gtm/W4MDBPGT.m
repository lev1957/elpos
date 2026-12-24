W4MDBPGT ; [ 28.10.26 11:17 ] [ 17.06.26 10:56 ] [ 07.06.26 14:20 ] 
 N (JB,%ARG) 
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 D GL
 D TMP K @TMP
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .S A=$G(^(N))
 .S NAME=$P(A,"\")
 .S IND=$$INVH^%L1FRM(NAME)
 .S IND=$E(IND,1,10)
 .S IND=IND_$J("",10-$L(IND))
 .F J=1:1 Q:'$D(@TMP@(IND_J))
 .S IND=IND_J
 .S $P(@TMP@(IND),"\",1,5)=$P($G(@GL@(N)),"\",1,5)
 .S $P(@TMP@(IND),"\",7)=$P($G(@GL@(N)),"\",7)
 .S $P(@TMP@(IND),"\",6)=N
 ;
 D TMP1 K @TMP1
 S K=0 
 S N="" F  S N=$O(@TMP@(N)) Q:N=""  D
 .S K=K+1
 .S @TMP1@(K)=$G(@TMP@(N))
 ;
 K @TMP
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"">",!
  D ^%W1HD("MDBPGTTABLE")
  ;
  W "<p></p>",!
  I '$G(%ARG("PRINTLABELS")) D ^W4SBMBCK 
  I $G(%ARG("PRINTLABELS")) D ^W4BCK 
  W "<p></p>",!
  ;
  I $G(%ARG("PRINTLABELS")) G PRINTLABELS
  ;
  W "<table id=""Tbl"">",! 
   W "<tr>"
    W "<th width=""30%"">"_$$^%W1DICT("ITEMNAME")_"</th>"
    W "<th >"_$$^%W1DICT("MLYSTOR")_"</th>"
    W "<th>"_$$^%W1DICT("MDBPGT1")_"</th>"
    W "<th>"_$$^%W1DICT("MDBPGT2")_"</th>"
    W "<th>"_$$^%W1DICT("MDBPGT3")_"</th>"
    W "<th>"_$$^%W1DICT("MDBPGT4")_"</th>"
   W "</tr>" 
   ;
   S K=0,N=""
   S N="" F  S N=$O(@TMP1@(N)) Q:N=""  D
   .S A=$G(^(N))
   .D PRS(A) Q:NAME=""
   .N J F J=1:1:4 S @("PGT"_J)=+@("PGT"_J) I '@("PGT"_J) S @("PGT"_J)=""
   .S K=K+1
   .W "<tr>"  
   .W "<td>" 
   . W "<input type=""text"" size=""30"" "_$$ONCHANGE("nm",K)_" id=""nm_"_K_""" value="""_$$H2U^%L1FRM(NAME)_""" />",!
   .W "</td>"
   .W "<td>" 
   . W "<input type=""checkbox"" id=""mls_"_K_""" "_$$ONCHANGE("mls",K)_"  "_$S(NOMLS:"",1:"checked=""checked"" ")
   .W "</td>"
   .W "<td>" 
   . W "<input type=""text"" size=""2"" id=""pgt1_"_K_""" "_$$ONCHANGE("pgt1",K)_"  value="""_PGT1_""" />",!
   .W "</td>"
   .W "<td>" 
   . W "<input type=""text"" size=""2"" id=""pgt2_"_K_""" "_$$ONCHANGE("pgt2",K)_" value="""_PGT2_""" />",!
   .W "</td>"
   .W "<td>" 
   . W "<input type=""text"" size=""2"" id=""pgt3_"_K_""" "_$$ONCHANGE("pgt3",K)_" value="""_PGT3_""" />",!
   .W "</td>"
   .W "<td>" 
   . W "<input type=""text"" size=""2"" id=""pgt4_"_K_""" "_$$ONCHANGE("pgt4",K)_" value="""_PGT4_""" />",!
   .W "</td>"
   .W "</tr>",!
   ;
   F K1=K+1:1:99 D
   .W "<tr>"
   .W "<td>" 
   . W "<input type=""text"" size=""30"" id=""nm_"_K1_""" "_$$ONCHANGE("nm",K1)_" value="""" />",!
   .W "</td1>",!
   .
   .W "<td>" 
   . W "<input type=""checkbox"" id=""mls_"_K_""" "_$$ONCHANGE("mls",K)_"  "_$S(NOMLS:"",1:"checked=""checked"" ")
   .W "</td>"
   .
   .W "<td>" 
   . W "<input type=""text"" size=""2"" id=""pgt1_"_K_""" "_$$ONCHANGE("pgt1",K)_"  value="""_PGT1_""" />",!
   .W "</td>"
   .
   .W "<td>" 
   . W "<input type=""text"" size=""2"" id=""pgt2_"_K1_""" "_$$ONCHANGE("pgt2",K1)_" value="""" />",!
   .W "</td>"
   .
   .W "<td>" 
   . W "<input type=""text"" size=""2"" id=""pgt3_"_K1_""" "_$$ONCHANGE("pgt3",K1)_" value="""" />",!
   .W "</td>"
   .
   .W "<td>" 
   . W "<input type=""text"" size=""2"" id=""pgt4_"_K1_""" "_$$ONCHANGE("pgt4",K1)_" value="""" />",!
   .W "</td>"
   .W "</tr>",!
  W "</table>",!
  W "<p></p>",!
  ;
  D ^W4SBMBCK
 W "</div>",!
 Q
 ;
 ;
TMP ;
 S TMP=$$^W4MAIN("TMP")
 Q
 ;
TMP1 ;
 S TMP1=$$^W4MAIN("TMP1")
 Q
 ;
GL ;
 S GL=$$^W4GL("W4MDBPGT")
 Q
 ;
PRS(A) ;
 D PRS^%L1FRM(A,"NAME\PGT1\PGT2\PGT3\PGT4\IND\NOMLS","\")
 Q
 ;
ONCHANGE(ID,K)
 N ST
 S ST=" oninput=""OnChange('"_ID_"','"_K_"')"" "
 I ID?1"pgt".E S ST=ST_" onClick=""this.select()"" "
 Q ST
 ;
SET(PRM) ;
 N (JB,PRM)
 S ID=$P(PRM,"~") 
 S K=$P(PRM,"~",2)
 S VL=$P(PRM,"~",3)
 I $E(ID,1,2)="nm" S IND=1,VL=$$INVH^%L1FRM(VL),VL=$$CNWEB^%L1FRM(VL)
 I ID?1"pgt".E S IND=+$P(ID,"pgt",2)+1
 I ID["mls" S IND=7,VL='VL
 D TMP1
 S $P(@TMP1@(K),"\",IND)=VL
 Q 1
 ;
 ;
SAVE() ;
 N A,K,N,TMP1 D TMP1
 D GL K @GL
 S K=0
 S N="" F  S N=$O(@TMP1@(N)) Q:N=""  D
 .S A=$G(^(N))
 .D PRS(A) Q:NAME=""
 .S K=K+1
 .S @GL@(K)=A
 ;
 K @TMP1 
 Q 1
 ;
 ;--------------------------------- PRINT LABELS -----------------------------
PRINTLABELS ;
  D GL
  W "<style>",!  
   W "#Tbl td { padding: 8px }",!
  W "</style>",!
  ;
  W "<p style=""text-align:center"" >",! 
   W $$^%W1DICT("EMPNAME")_" : "
   W "<input type=""text"" id=""oved"" size=""15"" value="""">",!
  W "</p>",!
  ;
  W "<table id=""Tbl"" border=""1"" cellspacing=""0"" >",! 
   ;
   W "<tr>"
    W "<td>&nbsp;</td>",!
    F I=1:1:4 D
    .W "<td><button onclick=""PrintSet('"_I_"')"" >"_$$^%W1DICT("PRINTSET")_"</button></td>"
    ;;W "<td><button onclick=""PrintSet('5')"" >"_$$^%W1DICT("PRINTSET5")_"</button></td>"
    W "<td>&nbsp;</td>"
   W "</tr>",!
   ;
   S K=0,N=""
   S N="" F  S N=$O(@TMP1@(N)) Q:N=""  D
   .S A=$G(^(N))
   .D PRS(A) Q:NAME=""
   .I $G(NOMLS) Q
   .S K=K+1
   .S IND=$P(A,"\",6) Q:IND=""
   .
   .W "<tr>"  
   . W "<td id=""nm"_IND_""" width=""40%"" style=""font-weight:bold"">"
   .  W $$H2U^%L1FRM(NAME)
   . W "</td>"
   .
   . S PR1=0
   . F I=1:1:4 D
   .. W "<td>" 
   ..  S SHAOT=$P($G(@GL@(IND)),"\",I+1)
   ..  I 'SHAOT W "&nbsp;</td>" Q
   ..  I I=1 S PR1=1
   ..  W "<button id=""btn"_I_"_"_IND_""" onclick=""Click('"_IND_"','"_I_"')"">"_$$^%W1DICT("MDBPGT"_I)_"</button>",! 
   .. W "</td>"
   .
   . W "<td>"
   .  D
   .  .I 'PR1 W "&nbsp;" Q
   .  .W "<button id=""btn5"_"_"_IND_""" onclick=""Click('"_IND_"','5')"">"_$$^%W1DICT("MDBPGT5")_"</button>",! 
   . W "</td>" 
   .
   .W "</tr>",!
  W "</table>",! 
  W "<p></p>",!
  D ^W4BCK 
 W "</div>",!  
 Q
 ;
 ;
MDBPGT(PRM) ;
 N (JB,PRM)
 ;;S ^AA("W4MDBPGT-PGT","PRM")=PRM
 S IND=$P(PRM,"~")
 S I=$P(PRM,"~",2)
 S OV=$P(PRM,"~",3)
 S OV=$$CNWEB^%L1FRM(OV)
 S OV=$$INVH^%L1FRM(OV)
 S DAT=$P(PRM,"~",4)
 I $G(IND)="" Q
 I $G(OV)="" Q
 ;
 S PRINT=90
 S MDPS=6
 D TV^W4MDP(MDPS)
 ;
 D MDBBG^W4MDBPC(PRINT)
 S GL=$$^W4GL("W4MDBPGT")
 S A=$G(@GL@(IND))
 ;
 ;;D PC(PRINT,"")
 D HD(I)
 ;
 D PCNAME(A)
 ;
 D
 .I I=1 S ST="dxytd jix`z" 
 .I I=2!(I=3)!(I=4) S ST="dgizt jix`z"
 .I I=5 S ST="dqtcd onf"
 ;
 S TX=$ZD($H,"DD.MM.YY 24:60")_" : "_ST 
 D PC(PRINT,TX)
 ;
 S CUR=$P($H,",",2)
 S SHAOT=$P(A,"\",I+1)
 S DT=+$H 
 S TIM=CUR+(SHAOT*3600)
 I TIM>86400 D
 .S COLD=TIM\(24*3600)
 .S DT=DT+COLD,TIM=TIM#86400
 S TIM=DT_","_TIM
 ;
 D
 .I I=1 S ST=" dxytd meiq"
 .I I=2!(I=3)!(I=4) S ST="  cr yeniyl"
 .I I=5 S ST="cr oxvi swez"
 ;
 S TX=$ZD(TIM,"DD.MM.YY 24:60")_" : "_ST
 I I=5 D
 .I DAT'[".",DAT'["/" S DAT=$E(DAT,1,2)_"."_$E(DAT,3,4)_"."_$E(DAT,5,6)
 .S TX=DAT_" : "_ST
 ;
 D PC(PRINT,TX)
 D PC(PRINT,"")
 ;
 S TX=OV_" : caer my"
 D PC(PRINT,TX)
 D CLSNBC^W4MDBPC(PRINT)
 Q
 ;
PC(PRINT,TX,B,SM) ;
 D PC^W4MDBPC(PRINT,TX,$G(B),$G(SM))
 Q
 ;
PCNAME(A) ; 
 ;;S TX=$P(A,"\")_" : hixt my"
 N TX
 S TX=$P(A,"\")
 D PC(PRINT,TX,"B")
 D PC(PRINT,"")
 Q
 ;
 ;
HD(I) ; 
 N TX,SM
 S TX=""
 I I>0,I<6 S TX=$$TV^%W1DICT($$^%W1LNG,"MDBPGT"_I) 
 ;;I I=1 S TX="dxytd onf"
 ;;I I=2 S TX="xexiw xcg"
 ;;I I=3 S TX="ozgze oeilr oiilwn"
 ;;I I=4 S TX="xcgd zxehxtnha oken"
 ;;I I=5 S TX="d`twda oxvi swez"
 S TX=TX_$J("",(40-$L(TX)\2)-3)
 D PC(PRINT,TX) 
 D PC(PRINT,"") 
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
