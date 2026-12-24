WMPREPVW(LAB) ; [ 17.10.15 08:16 ] [ 12.10.15 17:57 ] [ 30.09.15 19:10 ]
 N TMP,LKH S TMP=$$^WMTMP
 K @TMP
 S @TMP@(1)=$$^WMPARAM("MPCARD")_": qihxk 'qn:"
 ;
 N I,K,VL,VL0,HBNAME,RKV,T
 S K=1 F I=1:1 S T=$T(@LAB+I) Q:T=""  Q:T[" Q  ;"  D
 .I $P(T,";",2) D
 ..S K=K+1
 ..S HBNAME=$P(T,";",3)
 ..S RKV=$P(T,";",4)
 ..S COLOR=$P(T,";",5)
 ..S VL=$$^WMANS(LAB,RKV)
 ..I RKV["MES"!(RKV["ERR") D
 ...I $L(VL)<2 D
 ....S VL0=$$^WMANS(LAB,RKV_"0")
 ....I $L(VL0)>1 D
 .....S VL=VL0
 .....S VL=$$RPL^%L1FRM(VL,"{RIGHT}"," ")
 .....S VL=$$RPL^%L1FRM(VL,"{NL}"," ")
 .....S VL=$$INVH^%L1FRM(VL)
 ...S VL=$$CNWEB^%L1FRM(VL)
 ..
 ..S @TMP@(K)=VL_":"_HBNAME_":"_COLOR
 ;
 Q
 ;
ACT ;-- GET BALANCE
 ;1;gewl my;EMP;
 ;1;iy`x gewl my;CLT;
 ;1;zitqk dxzi;BLF;
 ;1;zecewpa dxzi;PIT;
 ;1;drced;MES;
 ;1;d`iby zrced;ERR;
 Q  ;
 ;
BGD ;-- GET BALANCE
 ;1;gewl my;EMP;
 ;1;iy`x gewl my;CLT;
 ;1;zitqk dxzi;BLF;
 ;1;zecewpa dxzi;PIT;
 ;1;drced;MES;
 ;1;d`iby zrced;ERR;
 Q  ;
 ;
GET ;-- GET STATUS
 ;1;gewl my;EMP;
 ;1;iy`x gewl my;CLT;
 ;1;dxag;COP;
 ;1;lib;AGE;
 ;1;zitqk dxzi;BLF;
 ;1;zecewpa dxzi;PIT;
 ;1;drced;MES;
 ;1;d`iby zrced;ERR;
 Q  ;
 ;
DLO ;-- GET BALANCE
 ;1;gewl my;EMP;
 ;1;iy`x gewl my;CLT;
 ;1;dxag;COP;
 ;1;lehia mekq;AML;
 ;1;aivwz zxzi;BLF;
 ;1;`zknq` 'qn;LOI;
 ;1;drced;MES;
 ;1;d`iby zrced;ERR;
 Q  ;
 ;
ADD ;-- PAYMENT
 ;1;gewl my;EMP;
 ;1;iy`x gewl my;CLT;
 ;1;dxag;COP;
 ;1;melyzl mekq;TSHMP;
 ;1;(dpnfda hixtk dtqed ) zillk dgpd;DIS;RED;
 ;1;(dpnfda hixtk dtqed) mihixtl dgpd;HNHMPP;RED;
 ;1;lreta mley;TRS;
 ;1;dxzi;ITRA;
 ;1;`zknq` 'qn;TRI;
 ;1;drced;MES;
 ;1;d`iby zrced;ERR;
 Q  ;
 ;
LOD ;-- GET BALANCE
 ;1;gewl my;EMP;
 ;1;iy`x gewl my;CLT;
 ;1;dxag;COP;
 ;1;zitqk dxzi;BLF;
 ;1;zecewpa dxzi;PIT;
 ;1;`zknq`;LOI;
 ;1;drced;MES;
 ;1;d`iby zrced;ERR;
 Q  ;
