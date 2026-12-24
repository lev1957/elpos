W4MMTIME(ORD) ; [ 21.01.20 07:45 ] [ 16.01.20 09:25 ] [ 18.12.18 13:09 ] 
 N (JB,%ARG,ORD)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 X "S TM=$$"_$$KIND_"^W4HZMST(ORD)"
 I TM'[":" S TM=$ZD(TM,"24:60")
 X "S HRA=$$"_$$KIND_"HRA^W4HZMST(ORD)"
 S HRA=$$H2U^%L1FRM(HRA)
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 W "<br>"
 W "<span style=""font-size:"_$$^W3FSZ(14)_";color:red"">"
  W $$^%W1DICT("TYPE"_$$KIND_"TIME")
 W "</span><br><br>",!
 ;
 D SHAA
 ;
 W "<br><br>",!
 W "<input id=""hra"" type=""text"" size=""40"" value="""_HRA_""">"
 W "<br><br>",!
 ;
 W "<table>" 
  W "<tr>"
   W "<td>"
    D ^W4BTN("SUBMIT","Submit('"_ORD_"')","green")
   W "</td>" 
   W "<td>"
    D ^W4BTN("CLEAR","Clear('"_ORD_"')","blue")
   W "</td>" 
   W "<td>"
    D ^W4BTN("CLOSE","Close('"_ORD_"')","red")
   W "</td>"
  W "</tr>",!
 W "</table>",!
 ;
 W "<br><br>",!
 W "</div>",!
 Q
 ;
SHAA
 W "<select style=""background-color:yellow"" "
 W " id=""TOSHAAmnid"" "
 W " >"
 ;
 F I=0:1:59 D
 .W "<option value="""_I_""""
 .I +I=+$P(TM,":",2) W " selected=""selected"" "
 .W " >"_$TR($J(I,2)," ",0)_"</option>",!
 W "</select>",!
 ;
 W "<select style=""background-color:yellow"" "
 W " id=""TOSHAAhrid"" "
 W " >"
 N I F I=0:1:23 D
 .W "<option value="""_I_""" "
 .I +I=+TM W " selected=""selected"" "
 .W ">"
 . W $TR($J(I,2)," ",0)
 .W "</option>",!
 W "</select>",!
 ;
 Q
 ;
 ;
SET(PRM) ;
 D PUT^%W3DEB("W4MMTIME-SET","PRM=PRM")
 N HZ,ST,TIME,KIND
 ;
 S KIND=$P(PRM,"~") Q:KIND="" 0
 S HZ=$P(PRM,"~",2) Q:HZ'>0 0
 S TIME=$P(PRM,"~",3)
 S TIME=+$H_","_($P(TIME,":")*3600+($P(TIME,":",2)*60))
 S HRA=$$INVH^%L1FRM($P(PRM,"~",4))
 ;  
 I TIME?1N.E D  Q ST
 .S @$$^W4ORD@(HZ,KIND)=TIME_"\"_HRA
 .S ST=$$CHN(KIND,HZ,$ZD(TIME,"24:60"))
 ;
 Q 0
 ;
 ;
KILL(PRM) ;
 D PUT^%W3DEB("W4MMTINE-KILL","PRM=PRM")
 N HZ,KIND,ST,TIME
 ;
 S KIND=$P(PRM,"~") Q:KIND="" 0
 S HZ=$P(PRM,"~",2) Q:HZ'>0 0
 S ID=$P(PRM,"~",3) Q:ID="" 0
 K @$$^W4ORD@(HZ,KIND)
 S ST=$$CHKBOX(KIND,HZ,ID)
 Q ST
 ;
 ;
CHKBOX(KIND,N,ID) ;
 N ST S ST="<input type=""checkbox"" id="""_ID_""" "
 S ST=ST_"onClick="""_KIND_"('"_N_"')"" />"
 Q ST
 ;
CHN(KIND,HZ,TIME) ;
 I TIME?5N1","1N.N S TIME=$ZD(TIME,"24:60")
 N ST,IMG,CMNT 
 X "S CMNT=$$"_KIND_"HRA^W4HZMST(HZ)"
 D
 .I CMNT="" S IMG="&nbsp;&nbsp;" Q
 .S IMG=$$IMG("ShowTimeComment('"_KIND_"','"_HZ_"')")
 S ST=IMG_"&nbsp;<span "
 N ENDTIME X "S ENDTIME=$$"_KIND_"^W4HZMST(HZ)"
 D
 .;;S ^AA("DTIME",KIND,"H")=$$DTIME($H)
 .;;S ^AA("DTIME",KIND,"TIME")=$$DTIME(ENDTIME)
 .I $$DIF^%L1TIME($H,ENDTIME)>180 Q
 .S ST=ST_"onClick=""Change"_KIND_"('"_HZ_"')"" style=""cursor:pointer"" "
 S ST=ST_">"_TIME_" "_$$DIF(KIND,HZ)_"</span>"
 Q ST
 ;
KIND(STAM) ;
 Q $G(%ARG("KIND"))
 ;
IMG(PROC,IMG)
 N ST
 I $G(IMG)="" S IMG="w4mmimg.png"
 S ST="<img src="""_IMG_""" "
 S ST=ST_" onMouseOver="""_PROC_""" onMouseOut=""closeDesc()"" "
 S ST=ST_" />"
 Q ST
 ;
COMMENT(PRM) ;
 N KIND,HZ,CMNT
 S KIND=$P(PRM,";")
 S HZ=$P(PRM,";",2)
 X "S CMNT=$$"_KIND_"HRA^W4HZMST(HZ)"
 Q CMNT
 ;
DIF(KIND,N) ;
 N GW1 S GW1=$G(@$$^W4PRM@("GWTIME1"))
 N ENDTIME,CURTIME
 ;
 S ENDTIME=$$TIME(KIND,N)
 S CURTIME=$$CURTIME(KIND,N)
 ;
 I ENDTIME'>0!(CURTIME'>0) Q ""
 ;
 S DIF=$$DIF^%L1TIME(CURTIME,ENDTIME)
 I DIF>0,CURTIME,ENDTIME Q "<span style=""font-weight:bold;font-size:"_$$^W3FSZ(12)_"""> [+"_DIF_"]</span>"
 Q ""
 ;
 ;
CURTIME(KIND,ORD) ;
 N CURTIME X "S CURTIME=$$"_KIND_"^W4HZMST(ORD)"
 I 'CURTIME Q +$H_$TR($J($P($H,",",2),5)," ",0)
 Q +CURTIME_$TR($J($P(CURTIME,",",2),5)," ",0)
 ;
 ;
TIME(KIND,N) ;
 I $G(N)="" Q ""
 N ENDTIME S ENDTIME=""
 N GW1 S GW1=$G(@$$^W4PRM@("GWTIME1"))
 ;
 I KIND="FAXTIME" D
 .N FAXTIME S FAXTIME=$$FAXTIME^W4HZMST(N)
 .I FAXTIME="" D
 ..N DATCB,SHAACB,A S A=$$DATCB^W4HZMST(N)
 ..S DATCB=$P(A,"  ")
 ..S SHAA=$P(A,"  ",2)
 ..S FAXTIME=$$^%L1DC(DATCB,3)_","_(SHAA*3600+($P(SHAA,":",2)*60))
 .S ENDTIME=$$DTIME(FAXTIME)+$$GWFAX^W4PRM
 ;
 I KIND="VIDU" S ENDTIME=$$VIDU(N)
 ;
 I KIND="READY" S ENDTIME=$$READY(N)
 ;
 I KIND="TAKED" D
 .N READY S READY=$$READY(N) I 'READY Q
 .N PLUS S PLUS=$$PLUS^%L1TIME(READY,300)
 .N TAKEDTIME S TAKEDTIME=$$DTIME(PLUS) I TAKEDTIME="" Q
 .S ENDTIME=TAKEDTIME ;;-GW1
 ;
 I KIND="SUPPLIED" D
 .S ENDTIME=$$TIMEHZ(N)
 ;
 Q ENDTIME
 ;
 ;
DTIME(H) ;
 Q +H_$TR($J($P(H,",",2),5)," ",0)
 ;
TIMEHZ(N) ;
 N DATHZ,SHAA,SEC,TIMEHZ
 S DATHZ=$$TRH^W4HZMST(N) I DATHZ?.P Q ""
 S SHAA=$$SHAA^W4HZMST(N)
 S SEC=SHAA*3600+($P(SHAA,":",2)*60)
 S TIMEHZ=$$^%L1DC(DATHZ,3)_$TR($J(SEC,5)," ",0)
 Q TIMEHZ
 ;
READY(N) ;
 N ENDTIME
 S ENDTIME=$$READY^W4HZMST(N) I ENDTIME Q ENDTIME
 N FAXTIME S FAXTIME=$$FAXTIME^W4HZMST(N)
 I FAXTIME="" Q "" ; -- FAX NOT PAST
 N HACHANA
 N MSD S MSD=$$MSDHZM^W4HZMST(N)
 I MSD S HACHANA=$$HACHANA^W3R(MSD)
 I 'HACHANA S HACHANA=30
 N TIME S TIME=$$PLUS^%L1TIME(FAXTIME,HACHANA*60)
 S ENDTIME=$$DTIME(TIME)
 Q ENDTIME
 ;
VIDU(N) ;
 N ENDTIME
 S ENDTIME=$$VIDU^W4HZMST(N)
 Q ENDTIME
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
