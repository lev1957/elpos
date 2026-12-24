W3SDMENU ; [ 08.01.08 20:22 ] [
 N N
 W "<div align=""center"" id=""my_menu"" class=""sdmenu"" />",!
 S N="" F  S N=$O(@$$^W4GL("PARSUG")@(N)) Q:N=""  D
 .W " <div>",!
 .N A S A=$G(^(N))
 .W " <span>"_$$H2U^%L1FRM(A)_"<span>",!
 .S NP="" F  S NP=$O(@$$^W4GL("PAR")@(NP)) Q:NP=""  D
 ..N B S B=^(NP) N NM.MH
 ..S NM=$P(B,"**"),MH=$P(B,"**",2)
 ..S MH=$J(MH,2,2)
 ..W $$H2U^%L1FRM(NM)," ",MH
 .W " </div>",!
 W "<div>",!
 Q
