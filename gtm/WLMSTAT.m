WLMSTAT  ; [ 21.09.25 15:13 ] [ 
 Q
 ;
TMP(STAM) ;
 Q $$TMP^WLKM
 ;
HDSTAT(STAM) ;
 Q "oecren gewl ly qehhq"
 ;
HDITRA(STAM) ;
 Q "oecren gewl ly dxzi"
 ;
HDCUSTUPD(STAM) ;
 Q "oecen gewl ihxt oekcr"
 ;
HDFUNC(FUNC) ;
 N HDFUNC S HDFUNC="HD"_$P(FUNC,"!")
 Q $$@HDFUNC
 ;
 ;
CRTMPDET(LAB) ;
 N TMP,LKH S TMP=$$TMP
 K @TMP
 S @TMP@(1)=LKMCARD_": qihxk 'qn:LKMCARD"
 ;
 N I,K,VL,HBNAME,RKV,T
 S K=1 F I=1:1 S T=$T(@LAB+I) Q:T=""  Q:T[" Q  ;"  D
 .I $P(T,";",2) D
 ..S K=K+1
 ..S RKV=$P(T,";",5)
 ..S VL=""
 ..
 ..S VL=$G(@RKV)
 ..
 ..I $P(T,";",6)="N" S VL=$J(VL,2,2)
 ..
 ..S HBNAME=$P(T,";",4)
 ..S @TMP@(K)=VL_":"_HBNAME_":"_RKV
 ;
 Q
 ;
 ;
CUSTDET ;
 ;1;Name;gewl my;LKMNAME;
 ;1;Email;l"`ec;EMAIL;
 ;0;Phone;'lh;TELB;
 ;1;Mobile;ciip;PELE;
 ;1;Zehut;.f.z;TZ;
 ;1;City;xir;IR;
 ;1;Street;aegx;KTV;
 ;1;Home;zia;BAIT;
 ;1;Flat;dxic;DIRA;
 ;1;Entrance;dqipk;CNISA;
 ;1;Floor;dnew;KOMA;
 ;1;BirthDate;dcil jix`z;JOMH;
 ;1;Points;zecewp;LKMNKD;
 Q  ;
 ;
 ;
 
