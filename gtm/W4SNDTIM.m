W4SNDTIM(JB,DT) ; [ 18.09.25 05:41 ] [ 16.09.25 15:51 ] [ 23.06.23 14:46 ] 
 N (JB,%ARG,%REM,DT)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 N TMP S TMP=$$^W4MAIN("TMP") K @TMP
 ;
 N HZ S HZ="" F  S HZ=$O(@$$^W4REF@(DT,HZ)) Q:HZ=""  D
 .I '$$HZM^W4MSL(HZ) Q
 .I $$PSL^W4HZMST(HZ)<1 Q
 .I $$IR^W4HZMST(HZ)="TAKEAWAY" Q
 .I $$DEL^W4DEL(HZ) Q
 .N IR S IR=$$IR^W4HZMST(HZ) Q:IR=""
 .S TIME=$$TIME^W4TIMDLV(HZ)
 .S @TMP@(DT,IR,HZ)=TIME
 ;
 N IR,I S FDBT=DT_";"
 S (SPREP,SSND,SDLV,SLEAV,SALL)=0
 S IR="" F  S IR=$O(@TMP@(DT,IR)) Q:IR=""  D
 .S I=0,STIME=0
 .S HZ="" F  S HZ=$O(@TMP@(DT,IR,HZ)) Q:HZ=""  D
 ..S TIME=$G(^(HZ))
 ..S I=I+1
 ..S SPREP=SPREP+$P(TIME,"*",2)
 ..S SSND=SSND+$P(TIME,"*",3)
 ..S SDLV=SDLV+$P(TIME,"*",4)
 ..S SLEAV=SLEAV+$P(TIME,"*",1)
 ..;;S SALL=SALL+$P(TIME,"*",5)
 ..S STIME=SLEAV_"*"_SPREP_"*"_SSND_"*"_SDLV
 .
 .I I D
 ..N ST S ST=""
 ..N J F J=1:1:4 D
 ...S ST=ST_$J($P(STIME,"*",J)/I,1,1)_"*"
 ..S ST=$E(ST,1,$L(ST)-1)
 ..S FDBT=FDBT_$$CLWEB^%L1FRM(IR)_"~"_ST_"~"_I_";"
 ;
 N MSD S MSD=$G(@$$^W4PRM@("WEB","MSD"))
 N FILEINT S FILEINT="timdlv"_MSD_"_"_DT
 N URLT S URLT=$$OU^W3ASKURL_"w3anstim.jsp?"
 S MSDR=$G(@$$^W4PRM@("WEB","MSDR"))
 I 'MSDR S MSDR=$G(@$$^W4PRM@("IT4WEB","MSDR"))
 S PRM="MSDR="_MSDR_"&MSD="_$G(@$$^W4PRM@("WEB","MSD"))_"&PSW="_$G(@$$^W4PRM@("WEB","PSW"))
 ;
 D SEND(FILEINT,URLT,PRM,FDBT)
 K @TMP
 Q  ;
 ;
 ;
SEND(FILEIN,URL,PRM,FDB)
 D SEND^W3ASKFD1(FILEIN,URL,PRM,FDB)
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
