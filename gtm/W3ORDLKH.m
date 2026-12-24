W3ORDLKH ; [ 03.06.20 13:35 ] [ 25.08.19 13:29 ] [ 19.09.17 04:29 ] 
 N (JB,%ARG,%REM)
 D GL
 K @GL
 I '$G(%ARG("MSDR")) D
 .S MSD=$S($G(%ARG("MSD")):%ARG("MSD"),1:$$GET^%W1PRM("MSD")) Q:'MSD
 .S N="" F  S N=$O(^[$$^W3MAIN]W3LINKR(MSD,N)) Q:N=""  D SETGL(N)
 ;
 I $G(%ARG("MSDR")) D MSDRSET("SETGL")
 ;
 W "<select id=""selcust"">",!
 W "<option value=""ALL"">"_$$^%W1DICT("ALLCUSTOMERS")_"</option>",!
 S N="",I=0 F  S N=$O(@GL@(N)) Q:N=""  D
 .N CODL S CODL=$G(^(N)) Q:CODL=""
 .S NM=$P(CODL,";",2),CODL=$P(CODL,";")
 .Q:CODL=""  Q:NM=""
 .W "<option value="""_CODL_""">"_CODL_" "_$TR($J("",12-$L(CODL))," ","-")_" "_$$H2U^%L1FRM(NM)_"</option>",!
 W "</select>",!
 Q
GL S GL="^[$$^W3MAIN]TMPL(JB)"
 Q
SETGL(HZ) ;
 S LKHN=$$CODE^W3HZMST(HZ,$$^W3ORD(HZ))
 S LKHN=$TR(LKHN,"!-","") Q:LKHN=""
 S LKHN1=$$NAME^W3HZMST(HZ,$$^W3ORD(HZ)) Q:LKHN1=""
 S INV=$$INV^%L1FRM($E(LKHN1,$L(LKHN1)-19,$L(LKHN1)))
 S INVJ=INV_$J("",20-$L(INV))_$J(LKHN,12)
 S @GL@(INVJ)=LKHN_";"_LKHN1
 Q
SUGT ;
 N I
 W "<select id=""selsugt"">",!
 W "<option value=""ALL"">"_$$^%W1DICT("ALLKINDOFPAYMENTS")_"</option>",!
 F I=1:1:7,9,"-" W "<option value="""_I_""" >"_$$^W3SHOWTS(I)_"</option>",!
 W "</select>",!
 Q
MAIN ;
 N I,N,GLR
 S GLR="^[$$^W3MAIN]TMPLR(JB)" K @GLR
 I '$G(%ARG("MSDR")) D
 .S MSD=$$GET^%W1PRM("MSD") Q:MSD=""
 .S N=$$FIRST F  S N=$O(^[$$^W3MAIN]W3LINKR(MSD,N)) Q:N=""  D MAINGLR(N)
 I $G(%ARG("MSDR")) D MSDRSET("MAINGLR")
 ;
 W "<select id=""selmcust"">",!
 W "<option value=""ALL"">"_$$^%W1DICT("ALLCUSTOMERS")_"</option>",!
 S N="",I=0 F  S N=$O(@GLR@(N)) Q:N=""  D
 .I $G(^(N))="" Q
 .W "<option value="""_N_""">"_$$H2U^%L1FRM($G(^(N)))_"</option>",!
 W "</select>",!
 Q
MAINGLR(HZ) ;
 N LKHN,LKHR,LKHR1
 ;;U 0 W HZ,!
 S LKHN=$$CODE^W3HZMST(HZ,$$^W3ORD(HZ))
 S LKHN=$TR(LKHN,"!-","") Q:LKHN=""
 S LKHR=$G(@$$^W4GL("P1EZL",HZ)@(LKHN)) Q:LKHR=""
 S LKHR1=""
 I $D(^[$$^W3MAIN]LKH(LKHR)) S LKHR1=^(LKHR)
 I LKHR1="",$D(@$$^W4GL("LKHA",HZ)@(LKHR)) S LKHR1=^(LKHR)
 Q:LKHR1=""
 S @GLR@(LKHR)=LKHR1
 Q
MKR(MKR) ;
 N I,N,GLR
 S GLR="^[$$^W3MAIN]TMPLR(JB)" K @GLR
 W "<select id=""selmkr"">",!
 I $G(MKR) D  Q
 .S MKR=$$MKR^W3MKR(MKR)
 .W "<option value="""_MKR_""">"_$$^W3MKR(MKR)_"</option>",!
 .W "</select>",!
 ;
 W "<option value=""ALL"">"_$$^%W1DICT("ALL")_"</option>",!
 N GLMKR S GLMKR="^[$$^W3MAIN]W3MKR"
 S N="",I=0 F  S N=$O(@GLMKR@(N)) Q:N=""  D
 .N MKR S MKR=$$MKR^W3MKR(N)
 .N A S A=$G(@GLMKR@(MKR))
 .I A="" Q
 .W "<option value="""_N_""" "
 .;;I $$DLVWEB^W4DLVCSR,N=99 W " selected=""selected"" "
 .W ">"_$$H2U^%L1FRM(A)_"</option>",!
 W "</select>",!
 Q
IR ;
 N I,N,GLIR
 S GLIR="^[$$^W3MAIN]TMPIR(JB)"
 K @GLIR
 I '$G(%ARG("MSDR")) D
 .N MSD S MSD=$$GET^%W1PRM("MSD") Q:MSD=""
 .S N=$$FIRST F  S N=$O(^[$$^W3MAIN]W3LINKR(MSD,N)) Q:N=""  D SETIR(N)
 ;
 I $G(%ARG("MSDR")) D MSDRSET("SETIR")
 ;
 W "<select id=""selcity"">",!
 W "<option value=""ALL"">"_$$^%W1DICT("ALLCITIES")_"</option>",!
 S N="",I=0 F  S N=$O(@GLIR@(N)) Q:N=""  D
 .I $G(^(N))="" Q
 .W "<option value="""_N_""">"_$$H2U^%L1FRM($G(^(N)))_"</option>",!
 W "</select>",!
 Q
SETIR(HZ) ;
 N IR
 S IR=$$CITY^W3HZMST(HZ,$$^W3ORD(HZ))
 Q:IR=""
 Q:IR["<"!(IR[">")
 Q:IR["&"  Q:IR
 S @GLIR@(IR)=$$SPA^%L1FRM(IR)
 Q
MSDRSET(PROC)
 N N,N1,N2 Q:'$G(%ARG("MSDR"))
 S N1="" F  S N1=$O(^[$$^W3MAIN]W3MSDR(%ARG("MSDR"),N1)) Q:N1=""  D
 .S N2=$$FIRST F  S N2=$O(^[$$^W3MAIN]W3LINKR(N1,N2)) Q:N2=""  D @(PROC_"("""_N2_""")")
 Q
FIRST(STAM) ;
 N DT S DT=$O(^[$$^W3MAIN]W3LINKD($H-300)) I DT="" Q ""
 Q $O(^[$$^W3MAIN]W3LINKD(DT,""))
 
 
 
 
