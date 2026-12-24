W4POSEMV ; [ 13.07.25 11:39 ] [ 26.03.25 17:08 ] [ 19.09.24 10:45 ] 
 N (JB,%ARG,%REM)
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 W "<table id=""TbPosEmv"" width="""_$S($$^W4TABLET=2:98,$$EMV^W4PRM=4:80,1:60)_"%"" height=""80%"" border=""1"" cellspacing=""0"">",!
 W "<thead class=""hdfix"">",! 
 W " <tr>",!
 W "  <th>"_$$^%W1DICT("POSNUMBER")_"</th>",!
 W "  <th>"_$$^%W1DICT("PORTNUMBER")_"</th>",!
 W "  <th>"_$$^%W1DICT("POSNAME")_"</th>",!
 W "  <th>"_$$^%W1DICT("EMVNUM")_"</th>",!
 W "  <th>"_$$^%W1DICT("EMVADR")_"</th>",!
 W "  <th>"_$$^%W1DICT("EMVARM")_"</th>",!
 I $$EMV^W4PRM=4 D
 .W "  <th>"_$$^%W1DICT("TERMNAME")_"</th>",!
 W " </tr>",!
 W "</thead>",!
 ;
 S N="" F  S N=$O(@$$^W4PLUK@(N)) Q:N=""  D
 .I $G(@$$^W4DEV@(N))="" Q
 .W " <tr>",!
 .W "  <td align=""center"">"
 .W N
 .W "  </td>"
 .
 .W "  <td>"
 . W " &nbsp;"_$G(@$$^W4DEV@(N))
 .W "  </td>"
 .
 .W "  <td>"
 . S RKV=$$H2U^%L1FRM($G(@$$^W4PLUK@(N)))
 . W " &nbsp;"_RKV
 .W "  </td>",!
 .
 .W "  <td align=""center"">"
 . W "<input type=""text"" size=""6"" id=""emvnum"_N_""" value="""_$$EMVNUM(N)_""">" 
 .W "  </td>"
 .W "  <td align=""center"">"
 . W "<input type=""text"" size=""15"" id=""emvadr"_N_""" value="""_$$EMVADR(N)_""">" 
 .W "  </td>"
 .W "  <td align=""center"">"
 . W "<input type=""checkbox"" id=""emvarm"_N_""" "_$S($$EMVARM(N):"checked=""checked"" ",1:"")_""">" 
 .W "  </td>"
 .I $$EMV^W4PRM=4 D
 ..W "  <td align=""center"">"
 .. W "<input dir=""LTR"" type=""text"" size=""20"" id=""emvterm"_N_""" value="""_$$EMVTERM(N)_""">" 
 ..W "  </td>"
 .W " </tr>",!
 W "</table>",!
 ;
 W "<br>",!
 Q
 ;
 ;
SUBMIT(PRM) ;
 N (JB,%ARG,%REM,PRM)
 K @$$^W4GL("W4POSEMV")
 F I=1:1:$L(PRM,";") D
 .S C=$P(PRM,";",I)
 .S POS=$P(C,"~")
 .S EMVNUM=$P(C,"~",2)
 .S EMVADR=$P(C,"~",3)
 .S EMVARM=$P(C,"~",4)
 .S EMVTERM=$P(C,"~",5)
 .I POS,EMVNUM S @$$^W4GL("W4POSEMV")@(POS)=EMVNUM_"\"_EMVADR_"\"_EMVARM_"\"_EMVTERM
 ;
 S RES=$$INIT
 Q
 ;
EMVNUM(POS) ;
 Q $P($G(@$$^W4GL("W4POSEMV")@(POS)),"\")
 ;
EMVADR(POS) ;
 N ST S ST=$P($G(@$$^W4GL("W4POSEMV")@(POS)),"\",2)
 I ST'="",ST["/",$E(ST,$L(ST))'="/" S ST=ST_"/"
 Q ST
 ;
EMVARM(POS) ;
 I $$GETP^%W1PRM("EMVARM") Q 1
 N CHK S CHK=+$P($G(@$$^W4GL("W4POSEMV")@(POS)),"\",3)
 Q CHK
 ;
EMVTERM(POS) ;
 N ST S ST=$P($G(@$$^W4GL("W4POSEMV")@(POS)),"\",4)
 Q ST
 ;
CREATE(STAM) ;
 N ST S ST=$$DIR_"SPIShell establishment --retailer="_$$EMVUSR^W4PRM
 N EMVADR S EMVADR=$$EMVADR^W4PRM
 I $$CATEST^W4PRM,EMVADR S ST=ST_" --proc-ip="_EMVADR
 ZSY ST
 Q $ZSY
 ;
INIT(STAM) ;
 I $$EMV^W4PRM<3 D INITJ(JB) Q 1
 J INITJ(JB)
 Q 1
 ;
 ;
INITJ(JB) ;
 N (JB,%ARG,%REM)
 I $$EMV^W4PRM=3 D ^W4EMVASH(JB) Q
 ;
 S GL=$$^W4GL("W4POSEMV")
 I $$DIF^%L1TIME($H,$G(@GL))<2 Q
 S @GL=$H
 S RES=""
 ;
 S N="" F  S N=$O(@GL@(N)) Q:N=""  I N D
 .S NUM=$$EMVNUM(N),ADR=$$EMVADR(N)
 .I 'NUM!(ADR="") Q                                       
 .I $TR(ADR,".","")'?4N.N Q
 .I $D(M(ADR)) Q 
 .S M(ADR)=""
 .N PORT S PORT="ip-addr"
 .I ADR["/dev/" S PORT="com-port"
 .S ST=$$DIR_"SPIShell addpinpad --id="_NUM_"  --"_PORT_"="_ADR
 .ZSY ST H .5
 .S RES=RES_N_" : "_$S($ZSY:"ERROR "_$ZSY,1:"OK")_"<BR>"
 S @GL@("RES")=$ZD($H,"DD.MM.YY  24:60")_"\"_RES
 Q
 ;
 ;
DIR(STAM) ;
 Q $$EMVDIR^W4PRM
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
