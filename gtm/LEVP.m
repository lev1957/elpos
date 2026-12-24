LEVP ; [ 24.03.04 10:41 AM ] [
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
 L ^LEVP:1 E  S %GET=" <ENTER> ugl .xg` mewndn dpkezd mr micaer " D N^%L1GET
 S %SCRN="LEVP"
 K ^TMP($P)
 S N="",I=0 F  S N=$O(^PLUK(N)) Q:N=""  S I=I+1,^TMP($P,I)=N_"\"_'$G(^LEVP(N))
 S ^SCR(%SCRN,"G","MAX")=I
 S SISMA=$G(^LEVP)
 I '$D(^LEVP) G SC
 D A^%L1SC
 S %GETIN=1
Z S %GET=" <ESC> - z`vl ,<1> - okcrl " D N^%L1GET
 I %TO="END" G END
 I %S'=1 W *7 G Z
 S %SC("A")=1
SC D ^%L1SC
 D IS3^%L1GET
 I %S=1 G SC
 I %S=0 G END
 K ^LEVP
 F I=1:1 Q:'$D(^TMP($P,I))  S PORT=$P(^(I),"\") I PORT,'$P(^(I),"\",2) S ^LEVP(PORT)='$P(^(I),"\",2)
 I SISMA S ^LEVP=SISMA
END K ^TMP($P) L  Q
