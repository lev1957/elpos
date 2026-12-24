W4ETHB2(JB,DT1,DT2) ; [ 17.10.22 21:59 ] [ 29.05.22 07:38 ] [ 05.05.22 08:02 ] 
 N (JB,%ARG,DT1,DT2)
 ;
 D LKH^W4REST
 ;
 N DZ S DZ=$$^W4DZ
 F DT=DT1:1:DT2 D
 .S HZ="" F  S HZ=$O(@$$^W4REF@(DT,HZ)) Q:HZ=""  D
 ..I DT'>DZ,$D(@$$^W4ORD@(HZ,"CB","ASR")),'$D(@$$^W4ORD@(HZ,"ETHB2")) D
 ...S N="" F  S N=$O(@$$^W4ORD@(HZ,"CB","ASR",N)) Q:N=""  I N D
 ....S ST=$G(^(N))
 ....S MSP="-"_HZ_"."_N
 ....S LKHN=$P(ST,"*") I 'LKHN Q
 ....S ASR=$P(ST,"*",4) I 'ASR Q
 ....S TLUSH=$P(ST,"*",8)
 ....S KMTL=$P(ST,"*",9)
 ....D SETHB2(DT,HZ,N,MSP,LKHN,ASR,TLUSH,KMTL)
 ;
 F DT=DZ:1:DZ+120 D TKDAT(DT)
TKLINK ;
 S DZ=$$^W4DZ
 F DT=DZ-50:1:DZ+30 D TKLINKD(DT)
 Q
 ;
 ;
TKDAT(DT) ;
 I DT<$$^W4DZ Q
 N HZ,TRH,DTHZ S HZ="" F  S HZ=$O(@$$^W4REF@(DT,HZ)) Q:HZ=""  D
 .I '$$HZM^W4MSL(HZ) Q
 .;;I $$SHUL^W4HZMST(HZ)>1!($$SHULA^W4HZMST(HZ)>1) Q
 .I $$SHUL^W4HZMST(HZ)!$$SHULA^W4HZMST(HZ),'$$ITRA^W4HZMST(HZ) Q
 .I $$^W4CLOSE(HZ)!$$DLV^W4CLOSE(HZ) Q
 .S TRH=$$TRH^W4HZMST(HZ)
 .S DTHZ=$$^%L1DC(TRH,3)
 .I DTHZ=(DT+1),$$^W4SHAAZ,$$SHAA^W4HZMST(HZ)<$$SHAAZ^W4PRM S DTHZ=DTHZ-1
 .
 .I DTHZ>DT D
 ..D ^W4MVP1H(DT,DTHZ,HZ)
 ..D PUT^W4HZMST(HZ,"DATK",$ZD(DTHZ,"DD.MM.YY"))
 ..S @$$^W4GL("W4LINKD")@(DTHZ,HZ)=$G(@$$^W4GL("W4LINKD")@(DT,HZ))
 ..K @$$^W4GL("W4LINKD")@(DT,HZ)
 Q
 ;
 ;
TKLINKD(DT) ;
 N MSD S MSD=$$GETP^%W1PRM("MSD")
 N DZ S DZ=$$^W4DZ
 I DT<DZ Q
 N HZ,TRH,DTHZ,SHAA
 ;
 S HZ="" F  S HZ=$O(@$$^W4GL("W4LINKD")@(DT,HZ)) Q:HZ=""  D
 .I '$$HZM^W4MSL(HZ) Q
 .S TRH=$$TRH^W4HZMST(HZ)
 .S SHAA=$$SHAA^W4HZMST(HZ)
 .S DTHZ=$$^%L1DC(TRH,3)
 .I SHAA<$$SHAAZ^W4PRM S DTHZ=DTHZ-1
 .
 .I DTHZ>DZ,DTHZ'=DT D
 ..S @$$^W4GL("W4LINKD")@(DTHZ,HZ)=$G(@$$^W4GL("W4LINKD")@(DT,HZ))
 ..K @$$^W4GL("W4LINKD")@(DT,HZ)
 Q
 ;
 ;
SETHB2(DT,HZM,MSAS,MSP,LKHN,ASR,TLUSH,KMTL)
 S @$$^W4ORD@(HZM,"ETHB2")=$G(@$$^W4ORD@(HZM,"ETHB2"))_MSP_","
 S $P(@$$^W4ORD@(HZM,"CB","ASR",MSAS),"*",10)=MSP
 D
 .S @$$^W4GL("P1HB2")@(MSP)=HZM_"\"_DT_"\"_$H_"\"_LKHN_"\"_ASR_"\"_$G(@$$^W4GL("P1EZL")@(LKHN))_"\"_$G(TLUSH)_"\"_$G(KMTL)
 .S @$$^W4GL("P1HB2I")@(DT,MSP)=$H
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
