W4RSTGP2(DT1,DT2) ; [ 18.08.24 12:31 ] [ 15.02.24 14:34 ] [ 14.02.24 21:38 ] 
 N (JB,%ARG,%REM,DT1,DT2)
 S DT=DT1
 D ^%L1TS
 D VRM^W4RSTGSN
 ;
 D OPNJSN^W4RSTGSN(DT,"itm")
 D HD^W4RSTGSN
 D W("start_date",$ZD(DT1,"YEAR-MM-DD"))
 D W("end_date",$ZD(DT2,"YEAR-MM-DD"))
 D W("transactions_date",$ZD(DT1,"YEAR-MM-DD"))
 D W("override","true")
 D W("products","[",1)
 ;
 S BLYGR=$G(@$$^W4GL("W4BLYGR"))
 ;
 S N="" F  S N=$O(@VRM@("PAR",N)) Q:N=""  D
 .D W1("{")
 .D WR(N,0)
 .D W1(",")
 .D W1("""items"" : [")
 .S N1=0 F  S N1=$O(@VRM@("PAR",N,N1)) Q:N1=""  D
 ..D W1("{")
 ..D WR(N,N1)
 ..D W1("}")
 ..I $O(@VRM@("PAR",N,N1))'="" D W1(",")
 .D W1("]") ;; -- ITEMS
 .D W1("}") ;;-- PRODUCT
 .I $O(@VRM@("PAR",N))'="" D W1(",")
 ;
 D W1("]")
 ;
 D RSTGEND^W4RSTGSN
 D SEND^W4RSTGSN(DT,"itm")
 Q
 ;
W(TAG,VL,PR) ;
 D W^W4RSTGSN($G(TAG),$G(VL),$G(PR))
 Q
 ;
W1(VL) ;
 D W1^W4RSTGSN($G(VL))
 Q
 ;
 ;
WR(N,N1) ;
 S N1=+$G(N1)
 N CD S CD=N
 I N1 S CD=N1
 ;
 N NM,PRC,QN,SUM
 S NM=$$SHEM^W4P(CD)
 S NM=$$HB^W4RSTGSN(NM)
 S PRC=$$MH^W4P(CD)
 S QN=$G(@VRM@("PAR",N,N1,"QN"))
 S SUM=$J($G(@VRM@("PAR",N,N1,"SUM")),2,2)
 ;
 D W("id",CD)
 D W("name",NM)
 D W("catalog_price",$J(PRC,2,2))
 ;
 N SUGP S SUGP=$$SUG^W4P(CD)
 I BLYGR,SUGP=BLYGR D 
 .D W("type",1) 
 .;;D W("Waste",QN) 
 .D W("throw",QN) 
 .D W("sold",0) 
 .D W("total",0,1) 
  
 I 'BLYGR!(BLYGR&(SUGP'=BLYGR)) D 
 .D W("type",0) 
 .;;D W("Waste",0) 
 .D W("throw",0) 
 .D W("sold",QN) 
 .I $$PAPJ^W4PRM,SUGP=52!(SUGP=23),SUM<(QN*PRC) D  ; -- 14/02/24 - BAKASHA SHEL ELIA
 ..S SUM=SUM+(QN*PRC)
 .D W("total",SUM,1) 
 Q
 
 
 
 
 
 
 
 
 
