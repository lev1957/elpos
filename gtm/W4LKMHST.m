W4LKMHST ; [ 30.09.13 10:28 ] [ 29.09.13 16:11 ] [ 28.09.13 16:35 ]
 N (JB,%ARG,%REM)
 I '$G(%ARG("SHOW")) Q
 ;
 S MEDAT=$G(%ARG("MEDAT"))
 S ADDAT=$G(%ARG("ADDAT"))
 S DT1=$$^%L1DC(MEDAT,3)
 S DT2=$$^%L1DC(ADDAT,3)
 ;
 D GL
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
 ;
 ;
 W "<table width=""96%"" id=""TblSnd"" dir="""_$$^%W1DIR_""" "
  I $$PRINT W " style=""font-size:8pt"" "
 W " >"
 W " <caption>"_$$^%W1DICT("MAILSENDINGPROTOCOL",MEDAT_"<>"_ADDAT)_"</caption>",!
 W "<tr>"
  W "<th>"_$$^%W1DICT("DATE")_"</th>"
  W "<th>"_$$^%W1DICT("TIME")_"</th>"
  W "<th>"_$$^%W1DICT("FROMGROUP")_"</th>"
  W "<th>"_$$^%W1DICT("TOGROUP")_"</th>"
  W "<th>"_$$^%W1DICT("MELKH")_"</th>"
  W "<th>"_$$^%W1DICT("ADLKH")_"</th>"
  I '$$PRINT W "<th width=""14%"">"_$$^%W1DICT("DETAILS")_"</th>"
 W "</tr>",!
 ;
 F DT=DT1:1:DT2 I $D(@GL@(DT)) D
 .S NP="" F  S NP=$O(@GL@(DT,NP)) Q:NP=""  D
 ..S A=$G(^(NP))
 ..D LINE(DT,NP,A)
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
LINE(H,NP,ST) ;
 W "<tr>"
 W " <td>"_$$^%L1DC(H,1)_"</td>"
 S HD=$P(ST,"\")
 S CONT=$P(ST,"\",2)
 S TIME=$P(ST,"\",3)
 S MEGR=$P(ST,"\",4)
 I MEGR S MEGR=MEGR_" "_$$H2U^%L1FRM($G(@$$^W4GL("SUGL")@(MEGR)))
 S ADGR=$P(ST,"\",5)
 I ADGR S ADGR=ADGR_" "_$$H2U^%L1FRM($G(@$$^W4GL("SUGL")@(ADGR)))
 S MELKH=$P(ST,"\",6)
 I MELKH S MELKH=MELKH_" "_$$H2U^%L1FRM($G(@$$^W4GL("LKH")@(MELKH)))
 S ADLKH=$P(ST,"\",7)
 I ADLKH S ADLKH=ADLKH_" "_$$H2U^%L1FRM($G(@$$^W4GL("LKH")@(ADLKH)))
 ;
 W " <td>"_TIME_"</td>"
 W " <td>"_MEGR_"</td>"
 W " <td>"_ADGR_"</td>"
 W " <td>"_MELKH_"</td>"
 W " <td>"_ADLKH_"</td>"
 W "<td>"
  W "&nbsp;"
 W "</td>"
 W "</tr>",!
 ;
 W "<tr style=""color:green"">"
 W " <td>"_$$^%W1DICT("HEADER")_"</td>"
 W " <td colspan=""2"" style=""font-weight:bold;color:black"">"_HD_"</td>"
 W " <td>"_$$^%W1DICT("CONTENT")_"</td>"
 W " <td colspan=""2"">"
  W " <textarea cols=""50"" rows=""5"" readonly=""readonly"" "
   I $$PRINT W " style=""font-size:8pt"" "
  W " >"
     W CONT
  W " </textarea>"
 W " </td>"
 ;
 I '$$PRINT D
 .W "<td>"
 . D ROUNDBUT^%W1JS("showdetails",$$^%W1DICT("SHOWCUSTLIST"),"ShowCustList('"_H_"','"_NP_"')","color:green","wh,22")
 .W "</td>"
 ;
 W "</tr>"
 Q
 ;
GL ;
 S GL=$$^W4GL("W4LKMSND")
 Q
PRINT(STAM) ;
 Q +$G(%ARG("PRINT"))
