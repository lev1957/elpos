W4INOUT(STRIN) ; [ 31.10.11 07:55 ] [ 19.01.11 09:35 ] [ 05.06.10 17:40 ]
 N (STRIN,JB,%REM)
 D GL
 L +@GL:1
 S IND=$O(@GL@(99999999),-1)+1
 L -@GL
 S %BS=0
 S MYDVN=$$^W4MYDVN
 ;I 'MYDVN S ER="NODEFMYDVN" G END
 I 'MYDVN S MYDVN=$G(%REM)
 I 'MYDVN S MYDVN=$J
 ;
 D CLEAR(MYDVN)
 ;
 L +@GL@(IND):1
 S @GL@(IND,"IN")=MYDVN_":"_JB_"~"_STRIN
 L -@GL@(IND)
 ;
 S (SOUT,TRAN,STA)="",ER="OK"
 ;
 I $G(@$$^W4PRM@("SHVA"))<0 S ER="NOPRMSHVA" G END
 ;;I $G(@$$^W4SG("A2BLACK"))'="OK" S ER="BLACKNOTOK" G END
 ;
 F J=1:1:120 Q:$D(@GL@(IND,"OUT"))  H 1
 ;
 I '$D(@GL@(IND,"OUT")) S ER="NOTOUT",STA="--9",@GL@(IND,"ER")=ER G END
 I $P(@GL@(IND,"OUT"),"~")'=(MYDVN_":"_JB) S ER="NOTMYOUT",STA="-9",@GL@(IND,"ER")=ER G END
 ;
 S ST=$P($G(@GL@(IND,"OUT")),"~",2,200) G END1
 ;
END ;
 N ST S ST=$G(ER)_"~"_$G(STA)_"~"_$G(%BS)_"~"_$G(SOUT)_"~"_$G(TRAN)
END1 S @$$^W4SA@("ST")=ST
 Q ST
 ;
GL S GL=$$^W4GIO
 Q
CLEAR(MYDVN) ;
 N N S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .I $P($P($G(^(N,"IN")),"~"),":")=MYDVN K @GL@(N)
 Q
