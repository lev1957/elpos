WBSTAT(FUNC) ; [ 30.08.15 11:44 ] [ 05.08.15 16:57 ] [ 30.07.15 11:16 ]
 N (JB,%ARG,FUNC)
 S BSCARD=$$^WBPARAM("BSCARD")
 ;
 X "D "_FUNC_"^WBFUNC(BSCARD)"
 ;
 I $G(BZLER) Q "ERR\"_BZLER_"\"_$G(BZLER1)
 S ERR=$$^WBERR I ERR Q $$VWERR^WBERR(ERR)
 ;
 I FUNC="LKHGETDATA" D CRTMPDET("CUSTDET") G END
 I FUNC="LKHDEBSTA"  D CRTMPDET("CUSTITRA") G END
 ;
TV ;
 D ^WBCDATA($$TMP) ; --> ^TMP($P)
END ;
 Q 1
 ;
 ;
PCTL(KOT) ;
 D PC^WBPCBON($$TMP,KOT,$$NAME^WBCLUB,1)
 ;;K @$$TMP
 Q
 ;
TMP(STAM) ;
 Q $$^W4MAIN("TMPWB")
 ;
HDSTAT(STAM) ;
 Q """wi'bel qpfia"" gewl ly qehhq"
 ;
HDCUSTDET(STAM) ;
 Q """wi'bel qpfia"" gewl ihxt"
 ;
HDITRA(STAM) ;
 Q """wi'bel qpfia"" gewl ly dxzi"
 ;
HDCUSTUPD(STAM) ;
 Q """wi'bel qpfia"" gewl ihxt oekcr"
 ;
HDFUNC(FUNC) ;
 N HDFUNC S HDFUNC="HD"_$P(FUNC,"!")
 Q $$@HDFUNC
 ;
CRTMPDET(LAB) ;
 I '$$WBLKH D CLEAR^WBANS("CUST")
 ;
 N TMP,LKH S TMP=$$TMP
 K @TMP
 ;;S @TMP@(1)=$$VWCLUB^WBCARD
 ;;S @TMP@(1,"B")=""
 S @TMP@(1)=$$^WBPARAM("BSCARD")_": qihxk 'qn"
 ;
 N I,K,VL,TAG,PARENT,HBNAME,RKV,T
 S K=1 F I=1:1 S T=$T(@LAB+I) Q:T=""  Q:T[" Q  ;"  D
 .I $P(T,";",2) D
 ..S K=K+1
 ..S TAG=$P(T,";",3),PARENT=""
 ..I $E(TAG)="!" D  Q
 ...S VL=$G(@$E(TAG,2,$L(TAG)))
 ...S HBNAME=$P(T,";",4)
 ...S @TMP@(K)=VL_":"_HBNAME
 ...
 ..I TAG["<" S PARENT=$P(TAG,"<",2),TAG=$P(TAG,"<")
 ..I '$$WBLKH S VL=$$^WBGETVL(TAG,PARENT)
 ..
 ..S RKV=$P(T,";",5)
 ..I $$WBLKH S VL=$G(@RKV)
 ..I TAG["Email" S VL=$$FUNC^%UCASE(VL)
 ..I $P(T,";",6)="N" S VL=$J(VL,2,2)
 ..S HBNAME=$P(T,";",4)
 ..S @TMP@(K)=VL_":"_HBNAME
 ..
 ..I '$$WBLKH D
 ...I $E(RKV)?1U D
 ....S @RKV=VL
 ....D SET^WBANS("CUST",RKV,VL)
 ;
 Q
 ;
CUSTDET ;
 ;1;FirstName;ihxt my;FNAME;
 ;1;LastName;dgtyn my;LNAME;
 ;1;CustomerId;iedif 'qn;CUSTID;
 ;1;Email;l"`ec;EMAIL;
 ;1;Phone;'lh;TELB;
 ;1;Mobile;ciip;PELE;
 ;1;Zehut;.f.z;TZ;
 ;1;BirthDate;zcled mei;JOMH;
 ;1;Street;zaezk;KTOV;
 Q  ;
 ;
CUSTITRA ;
 ;1;Name;gewl my;NAME
 ;1;CurrentStatus<PrePaidProgram;dxzi;ITRA;N;
 Q  ;
 ;
CNCLOAD ;
 ;1;!BSNAME;gewl my;
 ;1;OriginalAmount;lheay mekq;;N
 ;1;ShellyReferenceId;dzknq`;
 Q  ;
 ;
IDKLK ;
 N LKH S LKH=$$^WBLKH(BSCARD) Q:'LKH
 N LKH1,TO
 S LKH1=LNAME_" "_FNAME
 S TO="LKH="_LKH1_"<>PELE="_PELE_"<>"
 S TO=TO_"EMAIL="_$$FUNC^%UCASE(EMAIL)_"<>"
 S TO=TO_"TZ="_TZ_"<>"
 S TO=TO_"JOMH="_JOMH_"<>"
 S TO=TO_"KTV="_KTOV
 ;
 D PUT2^W4L(LKH,TO)
 Q
 ;
WBLKH(STAM) ;
 Q $D(WBLKH)
 ;
