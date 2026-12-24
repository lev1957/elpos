W1GETERR ; [ 18.10.26 13:51 ] [ 27.03.26 05:23 ] [ 26.03.26 19:15 ] 
 N (JB,%ARG)
 S SM=6
 S OK=0
 W !!,$TR($J("",25)," ","-")_" "_$G(^P1PRM("WEB","MSD"))_" "_$G(^P1PRM("MSDN")),!
 F DT=$H-SM:1:+$H D
 .S DAT=$ZD(DT,"YYYYMMDD")
 .K MERR
 .S N="" F  S N=$O(^ERR(DAT,N)) Q:N=""  D
 ..S IND="" F  S IND=$O(^ERR(DAT,N,IND)) Q:IND=""  D
 ...S A=$G(^ERR(DAT,N,IND)) Q:A=""
 ...S TXT=$E(A,61,120) Q:TXT=""
 ...Q:$D(MERR(TXT))
 ...I A["Broken pipe" Q
 ...W !?5,$ZD(DT,"DD.MM.YY")_" "_$J(N,4)_" "_$E(A,1,60),!  
 ...W !?20,TXT,!  
 ...S MERR(TXT)=""
 .
 .K Mer
 .S N="" F  S N=$O(^er(DT,N)) Q:N=""  D
 ..S IND="" F  S IND=$O(^er(DT,N,IND)) Q:IND=""  D
 ...S A=$G(^er(DT,N,IND)) Q:A=""
 ...I A["%S3GLKR" Q
 ...S TXT=$E(A,1,120) Q:TXT=""
 ...Q:$D(Mer(TXT))
 ...W !?5,$ZD(DT,"DD.MM.YY"),!  
 ...W ?20,TXT,!  
 ...S Mer(TXT)=""
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
