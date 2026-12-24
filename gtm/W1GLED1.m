W1GLED1 ; [ 06.01.26 10:12 ] [ 22.10.25 13:14 ] [ 30.07.25 13:11 ] 
 N (JB,%ARG,%REM)
 S VRM=$$^W4MAIN("VRM") 
 ;
 I $G(%ARG("CHNLNG"))="" K @VRM D PREP
 ;
 W "<div align=""center"" >",!
 W "<table>",!
 W "<tr>"
   W "<th width=""30%""> Global Name </th><th> Content </th>"
 W "</tr>",!
 ;
 F I=1:1 Q:'$D(@VRM@(I))  D
 .S A=$G(^(I))
 .S IND=$P(A,"=")
 .S CONT=$P(A,"=",2,200)
 .
 .I $G(%ARG("DLM"))="" D
 ..S CONT=$$VW(CONT)
 ..S DIR="LTR" ;;S DIR="RTL"
 ..S INP="<input size=""120"" dir="""_DIR_""" id='cont"_I_"' value='"_CONT_"' onChange='Change("""_I_""")'>"
 .
 .I $G(%ARG("DLM"))'="" D
 ..N DLM S DLM=$G(%ARG("DLM"))
 ..N NUMDLM S NUMDLM=$L(CONT,DLM) I NUMDLM<20 S NUMDLM=20
 ..I $G(%ARG("COLS")) S NUMDLM=%ARG("COLS")
 ..S INP="<table border=""0"" cellpadding=""0"" cellspacing=""0"" ><tr>"
 ..N OU S OU=""
 ..N J F J=1:1:NUMDLM D
 ...N W S W=$P(CONT,DLM,J)
 ...S SZ=$L(W) I SZ<10 S SZ=10
 ...S INP=INP_"<td align=""center""><span style=""font-size:"_$$^W3FSZ(8)_";color:grey"">"_J_"</span><br>"
 ...S INP=INP_"<input style=""text-align:right"" id='cont"_I_"_"_J_"' size="_SZ_" value='"_$$VW(W)_"'"
 ...S INP=INP_" onChange='ChangeTd("""_I_""","""_J_""",""\"_DLM_""")' /></td>"
 ..S INP=INP_"</tr></table>"
 .
 .W "<tr>"
 .  W "<td><input size='40' id='ind"_I_"' value='"_IND_"' onChange='Change("""_I_""")' ></td>"
 .  W "<td>"_INP_"</td>"
 .W "</tr>",!
 W "</table>",!
 W "</div>",!   
 Q  ;
 ;
PREP ;
 N %PR,%MAC1,%MAC2,%ORD,FLAG,%PR,VRM
 N MAC S MAC=$G(%ARG("GL"))
 I $E(MAC)'="^" S MAC="^"_MAC
 S VRM=$$^W4MAIN("VRM") K @VRM
 S %ORD=1
 S %PR=0,FLAG=0 I ($D(@MAC)#10)'=0 S %PR=1
 S %MAC2=$E($R,1,$L($R)-1)_$S($E(MAC,$L(MAC))=")":",",1:"")
 S @VRM@(1)=MAC_"=<<<<<UNDEF>>>>>"
 S @VRM=MAC
 I %PR S @VRM@(1)=MAC_"="_@MAC
 S %MAC1=MAC I $E(%MAC1,$L(%MAC1))=")" S %MAC1=$E(%MAC1,1,$L(%MAC1)-1)_","""")"
 I $E(%MAC1,$L(%MAC1))'=")" S %MAC1=%MAC1_"("""")"
 S %MAC1=$Q(@%MAC1) ;;I %MAC1="" W:%PR=0 *7,!?15,"*** ARRAY ",MAC," HASN'T DESCENDANTS !" H 2 Q
 F I=2:1:100000 Q:%MAC1'[%MAC2  Q:%MAC1=""  S @VRM@(I)=%MAC1_"="_@%MAC1 S %MAC1=$Q(@%MAC1)
 I I=100000 S FLAG=1
 Q
 ;
CHN(PRM) ;
 S VRM=$$^W4MAIN("VRM")
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ER"
 N IND,VL1,VL2,DLM
 S DLM="<>" 
 S IND=$P(PRM,DLM,1)
 S VL1=$P(PRM,DLM,2) I VL1="" Q "NOIND"
 S VL2=$P(PRM,DLM,3,200)
 S VL2=$$CNWEB^%L1FRM(VL2)
 S VL2=$$INVH^%L1FRM(VL2)
 S @VRM@(IND)=(VL1_"="_VL2)
 S @VRM@(IND,"CHN")=1
 Q 1
 ;
VW(TX)
 I $G(%ARG("CHNLNG"))="E" Q TX
 Q $$H2U^%L1FRM(TX)
 ;
CHNTD(PRM) ;
 N (JB,%ARG,PRM)
 S VRM=$$^W4MAIN("VRM")
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ER"
 S DLM="<>" 
 S IND=$P(PRM,DLM,1)
 S INDST=$P(PRM,DLM,2) I INDST="" Q "NOIND"
 S DLMST=$P(PRM,DLM,3)
 S GLST=$P(PRM,DLM,4)
 S VL=$P(PRM,DLM,5)
 S VL=$$CNWEB^%L1FRM(VL)
 S VL=$$INVH^%L1FRM(VL)
 S ST=$G(@VRM@(IND))
 S STVL=$P(ST,"=",2,200)
 S $P(STVL,DLMST,INDST)=VL
 S @VRM@(IND)=(GLST_"="_STVL)
 S @VRM@(IND,"CHN")=1
 Q 1
ER Q $ZS
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
