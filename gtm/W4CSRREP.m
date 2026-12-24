W4CSRREP ; [ 20.05.20 17:21 ] [ 27.03.18 15:19 ] [ 13.07.17 17:13 ] 
 Q
 ;
DOP(PRM) ;
 N (JB,%ARG,PRM)
 I PRM="MNY" W "" Q
 I PRM="MLZ" W "" Q
 ;
 S %ARG("CODREP")=PRM
 ;
 I PRM="MLZ1"!(PRM="MSH1")!(PRM="MSHD1") D  W ST Q
 .D CREATE^W4TELREP
 .S ST="<select id=""dop"">"
 .S CHOICE="CHOICECOURIER"
 .I PRM["MLZ" S CHOICE="CHOICEWAITER"
 .S ST=ST_"<option value=""0"">"_$$^%W1DICT(CHOICE)_"</option>"
 .S TMP=$$^W4MAIN("TMPMLZ")
 .S N="" F  S N=$O(@TMP@(N)) Q:N=""  D
 ..S VL=$$H2U^%L1FRM($G(^(N)))
 ..S IND=$$SPA^%L1FRM($P(N,"_",2))
 ..S ST=ST_"<option value="""_IND_""">"_VL_"</option>"
 .S ST=ST_"</select>"
 ; 
 I PRM="TBL" D  W ST Q
 .S %ARG("CODREP")=PRM
 .S ST="<input type=""text"" size=""3"" maxlength=""3"" id=""dop"" >"
 ; 
 I PRM="POS" D  W ST Q
 .S ST="<select id=""dop"">"
 .S N="" F  S N=$O(@$$^W4PLUK@(N)) Q:N=""  D
 ..S VL=N_" "_$$H2U^%L1FRM($G(^(N)))
 ..S IND=N
 ..S ST=ST_"<option value="""_IND_""">"_VL_"</option>"
 .S ST=ST_"</select>"
 ; 
 I PRM="ULM" D  W ST Q
 .D CRTMPATAR^W4SCASK
 .S TMP=$$^W4MAIN("TMPATAR")
 .S ST="<select id=""dop"">"
 .S N="" F  S N=$O(@TMP@(N)) Q:N=""  D
 ..S VL=$G(^(N))
 ..S IND=N
 ..S ST=ST_"<option value="""_IND_""">"_VL_"</option>"
 .S ST=ST_"</select>"
 ; 
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
