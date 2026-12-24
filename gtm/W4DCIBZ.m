W4DCIBZ ; HAZAGAT TASHLUMEJ CIBUS [ 14.11.22 12:49 ] [ 05.12.18 07:47 ] [ 13.07.17 14:08 ] 
 N (JB,%REM,%ARG,NZ,P1X,P1TOT,NOPC,DISP)
 Q:'$$^W4CIBLKH
 D ^W4IN,^%L1TS D ^W4MDPPC S SM=5
 ;
 K @$$^W4MAIN("VRM")
 ;
 S DT=P1DZ D
 .S HZ="" F  S HZ=$O(@$$^W4GL("P1H")@(DT,HZ)) Q:HZ=""  I $D(@$$^W4ORD@(HZ,"CB","ASR")) D
 ..S N="" F  S N=$O(@$$^W4ORD@(HZ,"CB","ASR",N)) Q:N=""  D
 ...S A=$G(^(N)),LKHN=$P(A,"*") Q:LKHN'=$$^W4CIBLKH
 ...D ^W4GTVCH(A,"ASR")
 ...S:CIBCID="" CIBCID="-"
 ...S CBS=$G(@$$^W4MAIN("VRM")@(CIBCID))
 ...S @$$^W4MAIN("VRM")@(CIBCID)=$P(CBS,"*")+1_"*"_($P(CBS,"*",2)+ASR)
 ;
 I '$$ZBIG^W4PRM D PCCSR
 I $$ZBIG^W4PRM D PCBIG
 ;
 K @$$^W4MAIN("VRM")
 Q
 ;
 ;
PCCSR ;
 S ST="" D W
 I $$HB D
 .S ST="   "_$$^%L1DC(P1DZ,1)_" - l SODEXO zegewl g""ec" D W
 .S ST="----------------------------------" D W
 .S ST="  mekq   : miqihxk zenk :dxag 'qn " S PRKOT=1 D W K PRKOT
 .S ST="----------------------------------" D W
 .S SCOL=0,SSUM=0
 .S N="" F  S N=$O(@$$^W4MAIN("VRM")@(N)) Q:N=""  D
 ..S COL=$P($G(^(N)),"*"),SCOL=SCOL+COL
 ..S SUM=$P($G(^(N)),"*",2),SSUM=SSUM+SUM
 ..S ST=" "_$J(SUM,7,2)_" : "_$J(COL,8)_"     :   "_$J(N,4)
 ..D W
 .S ST="----------------------------------" D W
 .S ST=" "_$J(SSUM,7,2)_" : "_$J(SCOL,8)_"     : k""dq  " D W
 .S ST="" D W
 ;
 I '$$HB D
 .S ST=$$PCTX("REPZCIB","S")_"  "_$$^%L1DC(P1DZ,1) D W
 .S ST="--------------------------------" D W
 .S ST=" "_$$PCTX("COMPANY",7)_" : "_$$PCTX("CARDAMOUNT",12)_": "_$$PCTX("SUM",7)_"  " S PRKOT=1 D W K PRKOT
 .S ST="--------------------------------" D W
 .S SCOL=0,SSUM=0
 .S N="" F  S N=$O(@$$^W4MAIN("VRM")@(N)) Q:N=""  D
 ..S COL=$P($G(^(N)),"*"),SCOL=SCOL+COL
 ..S SUM=$P($G(^(N)),"*",2),SSUM=SSUM+SUM
 ..S ST="   "_$J(N,4)_"   :  "_$J(COL,8)_"  :   "_$J(SSUM,7,2) D W
 ..D W
 .S ST="----------------------------------" D W
 .S ST=" "_$$PCTX("TOTAL",5)_" : "_$J(SCOL,8)_" "_$J(SSUM,7,2) D W
 .S ST="" D W
 I +$G(P1X)'=2,'$G(DISP) D ^W4CUT(PRINT,$G(%MDP("CUT")))
 Q
 ;
W S:'$D(NZ) NZ=0 S SM1=3 D ^W4PCST(ST,$G(DISP))
 Q
 ;
 ;
PCBIG ; 
 W "<br>",!
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",! 
 W "<span style=""font-size:"_$$^W3FSZ(12)_";text-decoration:underline"" >",!
  W $$H2U^%L1FRM($$^%L1DC(P1DZ,1)_" - l SODEXO zegewl g""ec")
 W "</span>",!
 ;
 W "<table>",!
  D HR
  W "<tr>"
   W "<td>"_$$H2U^%L1FRM("dxag 'qn")_"</th>"
   W "<td>"_$$H2U^%L1FRM("miqihxk zenk")_"</th> "
   W "<td>"_$$H2U^%L1FRM("mekq")_"</th> "
  W "</tr>",!
  D HR 
 ;
 S SCOL=0,SSUM=0
 S N="" F  S N=$O(@$$^W4MAIN("VRM")@(N)) Q:N=""  D
 .S COL=$P($G(^(N)),"*"),SCOL=SCOL+COL
 .S SUM=$P($G(^(N)),"*",2),SSUM=SSUM+SUM
 .W "<tr>"
 . W "<td>"_N_"</td>",!
 . W "<td>"_COL_"</td>",!
 . W "<td>"_$J(SUM,2,2)_"</td>",!
 .W "</tr>",! 
 ;
 D HR
 ;
 W "<tr><td>"_$$H2U^%L1FRM("k""dq")_"</td>",!
  W "<td>"_SCOL_"</td>",!
  W "<tr><td>"_$J(SSUM,2,2)_"</td></tr>",!
 W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
HR W "<tr><td colspan=""3""><hr></td></tr>",!
 Q
 ;
HB(STAM) ; 
 I $$^%W1LNG="H" Q 1
 Q 0
 ;
PCTX(KEY,L)
 Q $$^W4PCTX(KEY,$G(L))
 
 
 
 
 
 
