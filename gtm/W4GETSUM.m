W4GETSUM(JB,PRM,GL) ; [ 07.09.25 12:54 ] [ 23.07.25 14:46 ] [ 12.11.24 18:43 ] 
 D GL(JB)
 ;
 N TOT S TOT=$$TOTORD(JB,"",GL)
 N HNH S HNH=$$HNH(JB)
 N DMSH S DMSH=$$DMSH(JB,TOT)
 ;
 I $G(PRM) D
 .D PUT(JB,"TSHL",$J(TOT-HNH+DMSH,2,2),GL)
 .D PUT(JB,"DMSH",DMSH,GL)
 .D PUT(JB,"HNH",$J(HNH,2,2),GL)
 ;
 Q $J(TOT,2,2)_";"_HNH_";"_DMSH_";"_$$TOTQN(JB,GL,0)_";"_$J(TOT-HNH+DMSH,2,2)
 ;
 ;
TOTORD(JB,PR,GL,BG) ; -- PR="D" - SUM TO DISCOUNT
 D GL(JB)
 N I,SUM,AHST,AHST1,SUMST,NOTSFMVC,QN,MH,NOTSF,MSMB,KDISC0,KDISC1
 S SUM=0,AHST=0,AHST1="",NOTSF=0,KDISC0=1
 N QN0 S QN0=1
 ;
 S I=$G(BG) F  S I=$O(@GL@(I)) Q:I=""  I I D
 .N A,CD S A=$G(^(I)),CD=$$CD(A)
 .
 .I $$LV(A)=0 D
 ..S AHST=$P(A,"~",6),NOTSFMVC=$P(A,"~",8),AHST1=0,NOTSF=0
 ..S KDISC0=(100-AHST)*.01
 ..I $$^W4PRTBH(CD) S KDISC0=1
 ..S KDISC1=1
 .
 .I $$LV(A)=1 S AHST1=$P(A,"~",6)
 .
 .I CD["-C" Q
 .I CD["-H" Q
 .I $E(CD)="A" Q
 .
 .N SMB I $G(PR)="D",'$D(MSMB(CD)) S MSMB(CD)=$$SMB^W4BLNMVC(CD)
 .
 .I $G(PR)="D",$$ISNUM^%L1FRM(CD),$L($G(MSMB(CD))) D  Q
 ..I $$LV(A)=0,$$TSFBHNH^W4PRM S NOTSF=1
 .
 .I $G(PR)="D",$$LV(A),$$ISNUM^%L1FRM(CD),NOTSF Q
 .I $G(PR)="D",$$^W4PRTBH(CD) Q
 .
 .S QN=$$QNMH(A) I $$LV(A)=0 S QN0=QN
 .I $$^W4AIN S QN=$$ITRAST^W3HZMST(JB,I)
 .S MH=$$MHP(A)
 .S SUMST=MH*QN
 .;;W "A="_A,! ; ***
 .;;W "QN="_QN_" MH="_MH_" SUMST="_SUMST,!! ; ***
 .
 .I '$$LV(A) S KDISC=KDISC0
 .
 .I $$LV(A) D
 ..I $$^W4PRTBH(CD) S KDISC=1 Q
 ..I $G(NOTSFMVC) S KDISC0=1
 ..S KDISC1=(100-AHST1)*.01
 ..S KDISC=KDISC0*KDISC1
 .
 .S SUMST=SUMST*KDISC
 .
 .S SUM=SUM+SUMST
 .;;W "SUMST="_SUMST_"  SUM="_SUM,!
 Q $J(SUM,2,2)
 ;
 ;
GL(JB) ;
 I $G(GL)'="",$G(GL)'["(" S GL=GL_"(JB)" Q
 ;
 S JB=+JB
 I $G(GL)="" D
 .S GL=$$^W4TMPORD Q:$$CSR^W4DLVCSR
 .I '$D(@GL),$D(@$$^W3ORD(JB)@(+JB)) S GL=$$^W3ORD_"(JB)"
 Q
 ;
 ;
LV(A)
 Q $P(A,"~")
 ;
 ;
HNH(JB) ;
 D GL(JB)
 N HZM S HZM=$$GET^%W1PRM("HZM")
 I HZM>0,$$CLOSE^W4HZMST(HZM)!'$G(@$$^W4TMPORD) Q $P($G(@$$^W4ORD@(HZM)),"\",8)
 ;
 N HNHAH,HNH,HNH0
 S HNHAH=$$AHUZ(JB)
 S HNH=0
 ;
 I HNHAH?1N.E S HNH=$J($$TOTHN(JB)*HNHAH*.01,2,2)
 ;
 I $$D^W3TMPORD(JB)=11 D  Q HNH
 .S HNH=HNH+$$SHNH1T
 .I $$^W4ISORD(HZM) S HNH=HNH+$$SLKHNH(HZM)
 ;
 I $$^W4ISORD(HZM) D
 .S HNH=HNH+$$SLKHNH(HZM)+$$SHNH1(HZM)
 ;
 Q $J(HNH,2,2)
 ;
 ;
TOTHN(JB) ;
 Q $$TOTORD(JB,"D")
 ;
DMSH(JB,TOT) ;
 D GL(JB)
 N HZM S HZM=$$GET^%W1PRM("HZM")
 I HZM>0,$$CLOSE^W4HZMST(HZM)!'$G(@$$^W4TMPORD) Q $P($G(@$$^W4ORD@(HZM)),"\",9)
 I $$DMSHMSD^W3HZMST(JB)["!" Q $$DMSHMSD^W3HZMST(JB)
 N NMB S NMB=$$GETP^%W1PRM("NMB")
 N DMSAH S DMSAH=$$DMSAH^W3HZMST(JB)
 I NMB,$$^W4MSD(NMB),DMSAH'?1N.E Q $$DMSHMSD^W3HZMST(JB)
 ;
 S DMSH=$$DMSH^W3HZMST(JB,GL)
 ;
 Q DMSH ;
 ;
 ;
CD(A) ;
 Q $P(A,"~",2)
 ;
MHP(A) ;
 Q $P(A,"~",4)
 ;
AHUZ(JB,GL) ;
 D GL(JB)
 Q $P($G(@GL),"~",38)
 ;
SLKHNH(HZM) ;
 N SHNH,LKHNH S SHNH=0
 N N S N="" F  S N=$O(@$$^W4ORD@(HZM,"CB","ASR",N)) Q:N=""  D
 .S LKHNH=$$GET^W4GTVCH(HZM,N,"ASR","LKHNH")
 .S SHNH=SHNH+LKHNH
 Q SHNH
 ;
SHNH1(HZM) ;
 N SHNH1,HNH1 S SHNH1=0
 N N S N="" F  S N=$O(@$$^W4ORD@(HZM,"CB","HNH1",N)) Q:N=""  D
 .S HNH1=+$G(^(N))
 .S SHNH1=SHNH1+HNH1
 Q SHNH1
 ;
SHNH1T(HZM) ;
 N SHNH1,HNH1 S SHNH1=0
 N N S N="" F  S N=$O(@$$^W4TMPORD@("CB","HNH1",N)) Q:N=""  D
 .S HNH1=+$G(^(N))
 .S SHNH1=SHNH1+HNH1
 Q SHNH1
 ;
 ;
PUT(JB,RKV,VL,GL) ;
 D PUT^W3HZMST(JB,RKV,VL,GL)
 Q
 ;
TOTQN(JB,GL,PR) ;
 Q $$TOTQN^W3HZMST(JB,$G(GL),$G(PR))
 ;
 D GL(JB)
 N I,SUM S SUM=0
 F I=1:1 Q:'$D(@GL@(I))  D
 .N A S A=$G(^(I))
 .I $G(PR)=0,$$LV(A) Q
 .N QN S QN=$$QNMH(A)
 .N CD S CD=$$CD(A)
 .;;I $$MSK^W4P(CD) S QN=$S(QN>0:1,+QN=0:0,1:-1)
 .I $P(QN,".",2) S QN=$S(QN>0:1,+QN=0:0,1:-1)
 .S SUM=SUM+QN
 Q SUM
 ;
QNMH(A) ;
 N QN S QN=$P(A,"~",5)
 I QN["*" S QN=$$QNMULTY(QN)
 Q $$QNPIZZA(QN)
 ;
QNPIZZA(QN) ;
 I QN'["+" Q +QN
 N QNMH S QNMH=0
 I QN["+" D
 .N J F J=1:1:10 I $E(QN,J)="+" S QNMH=QNMH+1
 Q QNMH
 ;
QNMULTY(QN) ;
 I $G(QN)'["*" Q $$QNPIZZA(QN)
 N QN1,QN2,QN3 S QN1=$P(QN,"*"),QN2=$P(QN,"*",2)
 S QN3=$P(QN,"*",3) I 'QN3 S QN3=1
 I QN1["+" S QN1=$$QNPIZZA(QN1)
 I QN2["+" S QN2=$$QNPIZZA(QN2)
 I QN1<0,QN2<0 S QN2=-QN2
 Q QN1*QN2*QN3
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
