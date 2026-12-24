W4CHNITR(CD) ; [ 25.04.24 13:56 ] [ 17.03.24 13:28 ] [ 08.08.23 19:57 ] 
 W "<div dir="""_$$^%W1DIR_""" align=""center"" style="""_$$FONTFM^W4CSS1_""">",!
  W "<p></p>",!
  W "<p style=""font-size:"_$$^W3FSZ(16)_""">"
   W CD_" "_$$H2U^%L1FRM($$MLNAME^W4MLPRT(CD))
  W "</p>",!
  W "<p></p>",!
  W "<p style=""font-size:"_$$^W3FSZ(14)_";color:darkblue"">"
   W $$^%W1DICT("ADD")_$$NBSP^%L1FRM(3)
  W "<select id=""plus"" >"
   F I=0:1:200 D
   .W "<option value="""_I_""" >"
   . W I
   .W "</option>",!
  W "</select>",! 
  ;
  W "<br>",!
  W "<br>",!
  ;
  W "<p style=""font-size:"_$$^W3FSZ(14)_";color:darkblue"">"
  W $$^%W1DICT("REDUCE")_$$NBSP^%L1FRM(3)
  W "<select id=""minus"" >"
   F I=-200:1:0 D
   .W "<option value="""_I_""" "_$S(I=0:"selected=""selected""",1:"")_">"
   . W I
   .W "</option>",!
  W "</select>",! 
  W "</p>",!
  W "<p>&nbsp;</p>" 
  ;
  W "<button style=""color:green;font-size:"_$$^W3FSZ(14)_""" onClick=""Submit()"">"
    W $$^%W1DICT("SUBMIT")
  W "</button>",! 
  ;
  W $$NBSP^%L1FRM(6) 
  ;
  W "<button style=""color:red;font-size:"_$$^W3FSZ(14)_""" onClick=""Back()"" >"
    W $$^%W1DICT("BACK")
  W "</button>",! 
 W "</div>",!
 Q
 ;
 ;
SBM(PRM) ;
 N (JB,%ARG,PRM) 
 S CD=$P(PRM,";") I 'CD Q "NOCD"
 S NM=$$MLNAME^W4MLPRT(CD)
 S MH=$$MHL^W4MLPRT(CD)
 S QN=$P(PRM,";",2) I 'QN Q "NOQN"
 ;
 S GL=$$^W4GL("W4IDK")
 S LAST=$O(@GL@(999999),-1)
 S OK=0,DZ=$$^W4DZ
 ;
 F I=LAST:-1:LAST-1000 I I>0 D  Q:OK
 .S A=$G(@GL@(I))
 .S DAT=$P(A,"\",4),DT=$$^%L1DC(DAT,3)
 .I DT=DZ,$P(A,"\")="",$P(A,"\",3)="" S OK=I
 ;
 I OK D
 .S NOMDOC=OK 
 .S HD=$G(@GL@(NOMDOC))
 .S IND=$$FNDPAR(NOMDOC,CD)
 .I 'IND S IND=$O(@GL@(NOMDOC,999999),-1)+1
 .S QNO=$P($G(@GL@(NOMDOC,IND)),"\",5)
 .;;S QNN=QNO+QN
 .S QNC=$$QNC^W4TKDOC1(CD,DT) ;
 .S QNN=QNC+QN
 .S @GL@(NOMDOC,IND)=CD_"\"_NM_"\"_MH_"\"_QNC_"\"_QNN 
 .S QNM=QNN-QNC
 ;
 I 'OK D
 .S DT=DZ
 .S NOMDOC=$O(@GL@(9999999),-1)+1
 .S IND=$O(@GL@(NOMDOC,""),-1)+1
 .S @GL@(NOMDOC)="\\\"_$ZD($H,"DD.MM.YY")_"\\\\"_$ZD($H,"DD.MM.YY 24:60")_"\ITEMCARD"
 .S QNC=$$QNC^W4TKDOC1(CD,DT)
 .;;S @GL@(NOMDOC,IND)=CD_"\"_NM_"\"_MH_"\"_QNC_"\"_QN ; --25/04.24
 .S QNN=QNC+QN
 .S @GL@(NOMDOC,IND)=CD_"\"_NM_"\"_MH_"\"_QNC_"\"_QNN
 .S QNM=QNN-QNC
 ;
 ;;D ^W4SETMLY(DT,"ITK","",NOMDOC)
 ;
 D SETMLY^W4SETMLY(4,DT,CD,"I",0,"ITK",NOMDOC,QNM)
 Q 1
 ;
FNDPAR(NOMDOC,CD)
 N (JB,GL,NOMDOC,CD)
 N OK S OK=0
 N N S N="" F  S N=$O(@GL@(NOMDOC,N)) Q:N=""  D  Q:OK
 .S A=$G(^(N))
 .I $P(A,"\")=CD S OK=N
 Q OK
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
