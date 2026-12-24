WBSHOWNK(HZM) ; [ 11.07.15 17:50 ] [
 N (JB,%ARG,%REM,HZM)
 S TMP=$$TMP^WBSTAT K @TMP
 S BSCARD=$$BSCARD^W4HZMST(HZM)
 S BSNAME=$$BSNAME^W4HZMST(HZM)
 S BSNKD=$$BSNKD^W4HZMST(HZM)
 S ITRA=$$ITRARL^W4HZMST(HZM)
 S NKDPAY=$$BSNKDPAY^W4HZMST(HZM)
 S SHUL=$$SSHUL^W4HZMST(HZM)
 S SHULA=$$SHULA^W4HZMST(HZM)
 S TSHL=$$TSHL^W4HZMST(HZM)
 S TIP=$$TIP^W4HZMST(HZM)
 ;
 I $G(%ARG("VZ"))="SUM" D
 .S @TMP@(1)=BSNAME_" : gewl my"
 .S @TMP@(2)=BSCARD_" : qihxk 'qn"
 .S @TMP@(3)=$J(ITRA,2,2)_" : melyzl dxzi"
 .S @TMP@(4)=$J(BSNKD,2,2)_" : zecewpa dxzi"
 ;
 I $G(%ARG("VZ"))="RES" D
 .S @TMP@(1)=BSNAME_" : gewl my"
 .S @TMP@(2)=BSCARD_" : qihxk 'qn"
 .S @TMP@(3)=$J(TSHL+NKDPAY,2,2)_" : melyzl"
 .S @TMP@(4)=$J(SHUL+SHULA,2,2)_" : mley"
 .S @TMP@(5)=$J(NKDPAY,2,2)_" : zecewpa mley"
 .S ITRA1=TSHL+TIP-SHUL-SHULA
 .I TSHL'<0&(ITRA1<0)!(TSHL<0&(ITRA1>0)) S ITRA1=0
 .S @TMP@(6)=$J(ITRA1,2,2)_" : melyzl dxzi"
 .S @TMP@(7)=$J(TIP,2,2)_" : tih"
 .;
 .S %ARG("HD")="BSNKDPAYRESULT"
 .S %ARG("PROC")="parent.fn.MainPayReload()"
 .S %ARG("NOBACK")=1
 ;
 D ^WBSHOW(TMP)
 Q
