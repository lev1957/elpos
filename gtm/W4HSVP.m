W4HSVP(DT) ; [ 22.02.15 12:09 ] [ 03.03.12 08:29 ] [ 06/24/99  2:43 PM ]
 S DAT1=$ZD(DT,"DD.MM.YY")
 S DAT=$$^%L1DC(DAT1,2)
 S N="" F  S N=$O(@$$^W4GL("PLUTOT")@(DAT,MRK,N)) Q:N=""  D
 .N A S A=$G(^(N)) Q:'A
 .S ST=DT_" "_$J($TR(DAT1,"/.",""),8)_" 17 "_$J(N,12)_" "_$$HBR^%L1FRM($$SHEM^W4P(N),25)
 .S ST=ST_" "_$J($P(A,"*"),10,3)_" "_$J($P(A,"*",2)-$P(A,"*",4)/$P(A,"*"),10,3)
 .S ST=ST_" "_$J($S($$NOMAM^W4P(N):0,1:$$MAMD^W4L(DT)),5,2)
 .N IND S IND=$O(@$$^W4MAIN("S222")@(99999),-1)+1
 .S @$$^W4MAIN("S222")@(IND)=ST
 Q
