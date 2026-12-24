<html>
<head>
<title>Order List</title>
<!-- ----------------------- w4mmdlv.jsp ----------------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' /> 

<m:exec expr='D ^%W1ARG K:$G(%ARG("NEW")) JB,%ARG("JB")' />

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4ORD")' />
</m:if>

<m:exec expr='D KILL^%W1PRM("MSGFROMSAVED"),KILL^%W1PRM("WINDLV") K @$$^W4TMPORD S %ARG("OFFSETXPOINT")=-250' /> 

<%@ include file="w4stylebut.jsp" %>

<%@ include file="w3dhtml.jsp" %>

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w3dlvbut.jsp" %>
<%@ include file="w4mail.jsp" %>

function closeDesc()
{
 hideddrivetip()
}

var tOut
var Dly=120000

function FindOrds()
{
 var hrf=self.location.href
 PutHrf("HREFLS-S",hrf)
 self.location.replace("w4fnddlv.jsp?JB="+GetJB()+"&FIRST=1")
}

function ToOrdDet()
{
 var to="w3orddet.jsp?JB="+GetJB()+"&W4LKH=1&FIRST=1&DLVORD=1"
 return to
}

function ShowFax(ord)
{
 var prm="w4mmdlv.ShowFax;"+ord
 var a=<m:serverExec expr='N ORD S ORD=$$^W4PRMSRV(PRM) S A=$$SHOWFAX^W4FAXHTM(ORD) S:A="" A="NOK" W A' varName='PRM' varValue='prm' />
 //alert("w4mmdlv.ShowFax.a="+a)
 a=Trim(a)
 if ( a == "NOK" ) a=" " //return
 ddrivetip(a,"lightyellow",250)
}

function ShowCourierTel(psl)
{
 var prm="w4mmdlv.ShowCourierTel;"+psl
 var a=<m:serverExec expr='N PSL S PSL=$$^W4PRMSRV(PRM) S A=$$TELPSL^W4MMDLV(PSL) S:A="" A="NOK" W A' varName='PRM' varValue='prm' />
 //alert("a="+a)
 a=Trim(a)
 if ( a == "NOK" ) a=" " //return
 ddrivetip(a,"lightyellow",250)
}

function Print(pc,fromdat,todat,code)
{
 GetId("TblBut").style.visibility="hidden"
 ChangeFontSize(-1)
 self.print()
 Sleep(5)
 self.location.reload()
}

function PrintDocs(ord,prmdb)
{
  if ( typeof prmdb == 'undefined' ) prmdb=0
  var to="w4prndocs.jsp?JB="+GetJB()+"&ORD="+ord+"&PRMDB="+prmdb

  CallIfr(to,"ifr",self,10,"30%","80%","35%","10%")
}

function ShowOrds()
{
 var ord=GetVl("ordernmb")
 if ( !isNaN(ord) && ord !== "" )
 { 
   GetId("ordernmb").value=""
   ShowOrd(ord)
   return
 }
 
 var hrf=self.location.href
 to=ParseTxt(hrf,"?",1,1)
 to=to+"?JB="+GetJB()
 to=to+"&KNDO="+GetVl("kindords")
 to=to+"&MKR="+GetVl("mkr")
 to=to+"&SUGTS="+GetVl("paymkind")
 to=to+"&SENDEDORDS="+GetVl("sendedords")
 to=to+"&NOPAIDORDS="+GetVl("nopaidords")
 to=to+"&PAIDORDS="+GetVl("paidords")
 to=to+"&DELETEDORDS="+GetVl("deletedords")
 to=to+"&FUTUREORDS="+GetVl("futureords")
 to=to+"&SHOWTAW="+GetVl("showtaw")
 to=to+"&CUSTOM="+ClrVl("custom")
 to=to+"&ORDER="+ord
 to=to+"&MEDAT=<m:out expr='$G(%ARG("MEDAT"))' />"
 to=to+"&ADDAT=<m:out expr='$G(%ARG("ADDAT"))' />"
 to=to+"&TOMORROW=<m:out expr='$G(%ARG("TOMORROW"))' />"
 to=to+"&LATEDORDS="+GetVl("lated")
 to=to+"&READYORDS="+GetVl("ready")
 to=to+"&TAKEDORDS="+GetVl("taked")
 to=to+"&SUPPLIEDORDS="+GetVl("supplied")

 var nmkindsort=document.getElementsByName("kindsort")

 if ( nmkindsort !== null && nmkindsort !== undefined )
 {
  if ( nmkindsort.length>0 )
  {
   if ( nmkindsort[0].checked ) 
   {
    to=to+"&ALLORDS=1"
   }

   if ( nmkindsort[1].checked ) 
   {
    to=to+"&ALLORDS=0&NOSENDEDORDS=1"
   }

   if ( nmkindsort[2].checked ) 
   {
    to=to+"&ALLORDS=0&NOTSUPPLORDS=1"
   }
  }
 else { to=to+"&NOSENDEDORDS="+GetVl("nosendedords") }
 }

 var nmtimesort=document.getElementsByName("timesort")
 if ( nmtimesort !== null && nmtimesort !== undefined )
 {
  if ( nmtimesort.length >0 )
  {
   if ( nmtimesort[0].checked ) 
   {
    to=to+"&TIMESORT=1"
   }

   if ( nmtimesort[1].checked ) 
   {
    to=to+"&TIMESORT=0"
   }
  } 
 } 

 var restsort=GetVl("restsort")
 to=to+"&RESTSORT="+restsort
 
 var nmsortasc=document.getElementsByName("sortasc")
 if ( nmsortasc !== null && nmsortasc !== undefined )
 {
  if ( nmsortasc.length > 0 )
  {
   if ( nmsortasc[0].checked ) 
   {
    to=to+"&ASCENDING=1"
   }

   if ( nmsortasc[1].checked ) 
   {
    to=to+"&ASCENDING=0"
   }
  }
 }

 var nmview=document.getElementsByName("short")
 if ( nmview !== null && nmview !== undefined )
 {
  if ( nmview.length > 0 )
  {
   if ( nmview[0].checked ) 
   {
    to=to+"&SHORTSHOW=0"
   }
   
   if ( nmview[1].checked ) 
   {
    to=to+"&SHORTSHOW=1"
   }
  }
 }

 to=to+"&DISPATH=<m:out expr='$G(%ARG("DISPATH"))' />"
 to=to+"&MY=<m:out expr='$G(%ARG("MY"))' />"

 //alert("to="+to)
 self.location.replace(to)
}

function OnChangePrm()
{
  var show=GetId("show")
  show.style.backgroundColor="red" 
  show.style.color="yellow" 
}

function ShowOrd(Nom)
{
 clearTimeout(tOut)
 Dly=0
 var el=GetId("ord"+Nom)
 if ( el !== null && el !== undefined )
 {
  var elc=el.cells[0]
  if ( elc !== null && elc !== undefined )
  {
   CurrentBorder(elc)
  }
 }
 var prm="w4mmdlv.ShowOrd;<m:out expr='$G(%ARG("HIST"))' />" 
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D KILL^%W1PRM("SAVEORD") D:+$$VIEWRCV^W4MMDLV=0&(PRM=2) PUT^%W1PRM("WINDLV",1) W 1' varName='PRM' varValue='prm' />

 <m:if expr='$$VIEWRCV^W4MMDLV' >
  var hrf=HrefWithoutFirst(parent)
  PutHrf("HRF-S",hrf) // HREF
  parent.location.replace("w4ordvw.jsp?JB="+GetJB()+"&ORD="+Nom+"&VIEW=1&FIRST=1")
  return
 </m:if>

 var hrf=HrefWithoutFirst(self)
 PutHrf("HRF-S",hrf)  // HREF

 var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+Nom+"&FIRST=1"
 to=to+"&HIST=<m:out expr='$G(%ARG("HIST"))' />"
 //alert("to="+to)

 CallIfr(to,"ifr",self,10,"94%","96%","3%","2%")

} 

function ShowRestTel(rest)
{
  var prm="w4mmdlv.ShowRestTel;"+rest
  var a=<m:serverExec expr='N A S PRM=$$^W4PRMSRV(PRM) S A=$$SHOWMSD^W4MMDLV(PRM) S:A=""!(A="/") A="NOK" W A' varName="PRM" varValue="prm" />
  a=Trim(a)
  if ( a == "NOK" ) a=" " //return
  ddrivetip(a,"lightyellow",270)
}

function ShowRestFax(rest)
{
  var prm="w4mmdlv.ShowRestTel;"+rest
  var a=<m:serverExec expr='N A S PRM=$$^W4PRMSRV(PRM) S A=$$FAXMSD^W3R(PRM) S:A=""!(A="/") A="NOK" W A' varName="PRM" varValue="prm" />
  a=Trim(a)
  if ( a == "NOK" ) a=" " //return
  ddrivetip(a,"lightyellow",270)
}

function ShowAddressDetails(ord)
{
  var prm="w4mmdlv.ShowRestTel;"+ord
  var a=<m:serverExec expr='N A S PRM=$$^W4PRMSRV(PRM) S A=$$DOPADR^W4MMDLV(PRM) S:A="" A="NOK" W A' varName="PRM" varValue="prm" />
  a=Trim(a)
  if ( a == "NOK" ) a=" " //return
  ddrivetip(a,"lightyellow",300)
}

function ShowTimeComment(kind,ord)
{
 var prm="w4mmtime.ShowTimeComment;"+kind+";"+ord
 var a=<m:serverExec expr='N A S PRM=$$^W4PRMSRV(PRM) S A=$$COMMENT^W4MMTIME(PRM) S:A="" A="NOK" W $$H2U^%L1FRM(A)' varName='PRM' varValue='prm' />
 if ( a == "NOK" ) a=" "
 ddrivetip(a,"lightyellow",270) 
}

function ShowPaym(ord)
{
  var prm="w4mmdlv.ShowRestTel;"+ord
  var a=<m:serverExec expr='N A S PRM=$$^W4PRMSRV(PRM) S A=$$PAYM^W4MMDLV(PRM) S:A="" A="NOK" W A' varName="PRM" varValue="prm" />
  a=Trim(a)
  if ( a == "NOK" ) a=" " //return
  ddrivetip(a,"lightyellow",250)
}

function TAW()
{
 <m:if expr='+$G(%ARG("TAW"))' >
  return true
 </m:if>
 return false
}

var mord=new Array
function SetCook(ord)
{
 //alert("SetCook")
 mord[ord]="1" 
}

function ClrCook(ord)
{
 //alert("ClrCook")
 mord[ord]="0"
}

function OrdClick(ord)
{
 var chk=GetId("chk"+ord)
 var flag=""
 if ( mord[ord] !== null && mord[ord] !== undefined ) flag=mord[ord]
 if ( flag == "1" ) return

 var prm='w4mmdlv.OrdClick;'+ord
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$ITRARL^W4HZMST(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)

 if ( chk !== null && chk !== undefined )
 {
  chk.click()
 } 
} 

function ChkClick(ord)
{
 //alert("ChkClick") 
 var flag=""
 if ( mord[ord] !== null && mord[ord] !== undefined ) flag=mord[ord]
 //alert("flag="+flag)
 //if ( flag == "1" ) return
 var chk=GetId("chk"+ord)
 if ( chk !== null && chk !== undefined )
 {
  CheckBox(ord,chk)
 }
} 

function ChangePsl(ord)
{
  var prm
  var psl=GetVl("psl"+ord)
  prm='w4mmdlv.ChangePsl;'+ord+";"+psl+";0"
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETDLV^W4MMDLV(PRM)' varName='PRM' varValue='prm' />  
  a=Trim(a)
  if ( a=='ITRA' )
  {
    setCookie("DLVORD"+GetJB(),ord,1)
    CallIfr("w4chkpsw.jsp?JB="+GetJB()+"&HEAD=NOFULLPAID","ifr")
  }
}

function ClickReady(ord,el)
{
  var prm
  if ( el.checked )
  {
    prm=1
    GetId("lbready"+ord).innerHTML="<img src='w4chkboxc.png'>"
  }
  else
  {
    prm=0
    GetId("lbready"+ord).innerHTML="<img src='w4chkboxn.png'>"
    //ClrCook(ord)
  }
  //alert("prm="+prm)
  prm='w4mmdlv.ClickReady;'+prm+";"+ord
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETREADY^W4MMDLV(PRM)' varName='PRM' varValue='prm' />  
  a=Trim(a)
  //alert("a="+a)
  <m:if expr='$G(@$$^W4PRM@("SENDREADY"))'>
  if ( a == '3' )
  {
   SendMail("Order "+ord,ord,"HZ")
  }
  </m:if>
}

function PswOk()
{
  var ord=getCookie("DLVORD"+GetJB())
  //alert("ord="+ord)
  if ( ord == null || ord == undefined ) return
  setCookie("DLVORD"+GetJB(),"",0)
  var dop=ParseTxt(ord,";",2,2)
  var ord=ParseTxt(ord,";",1,1)
  if ( dop !=="" )
  {
   if ( dop == "READY" )
   {
    var td=GetId("tdready"+ord)
    if ( td !== null && td !== undefined )
    {
     td.style.border="2px brown solid"
     var vl=td.innerHTML
     vl=ParseTxt(vl,">",2,2)
     vl=ParseTxt(vl,"<",1,1)
    }
    var to="w4mmtime.jsp?JB="+GetJB()+"&ORD="+ord+"&TIME="+vl+"&KIND=READY&ID=tdready"+ord
    //alert("PswOk.to="+to)
    var el=GetId("tdready"+ord)
   } 

   if ( dop == "TAKED" )
   {
    var td=GetId("tdtaked"+ord)
    if ( td !== null && td !== undefined )
    {
     td.style.border="2px brown solid"
     var vl=td.innerHTML
     vl=ParseTxt(vl,">",2,2)
     vl=ParseTxt(vl,"<",1,1)
    }
    var to="w4mmtime.jsp?JB="+GetJB()+"&ORD="+ord+"&TIME="+vl+"&KIND=TAKED&ID=tdtaked"+ord
    //alert("PswOk.to="+to)
    var el=GetId("tdtaked"+ord)
   } 

   if ( dop == "SUPPLIED" )
   {
    var td=GetId("tdsuppl"+ord)
    if ( td !== null && td !== undefined )
    {
     td.style.border="2px brown solid"
     var vl=td.innerHTML
     vl=ParseTxt(vl,">",2,2)
     vl=ParseTxt(vl,"<",1,1)
    }
    var to="w4mmtime.jsp?JB="+GetJB()+"&ORD="+ord+"&TIME="+vl+"&KIND=SUPPLIED&ID=tdsuppl"+ord
    //alert("PswOk.to="+to)
    var el=GetId("tdsuppl"+ord)
   } 

   var leftel=el.getBoundingClientRect().left
   var topel=el.getBoundingClientRect().top
   CallIfr(to,"ifr",self,10,"28%","32%",(leftel+100),(topel-50))
   return
  }

  var psl=GetVl("psl"+ord)
  var prm="w4mmdlv.CheckBox;"+ord+";"+psl+";1"
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETDLV^W4MMDLV(PRM)' varName='PRM' varValue='prm' />  

  GetId("chk"+ord).checked=true
}

function PswCnc()
{
  var ord=getCookie("DLVORD"+GetJB())
  if ( ord == null || ord == undefined ) return
  setCookie("DLVORD"+GetJB(),"",0)
  //alert("ord="+ord)
  var chkord=GetId("chk"+ord)
  if ( chkord == null || chkord == undefined ) return
  chkord.checked=false
}

function SubmPsl()
{
 var i,prm;

 prm="w4mmdlv.SubmPsl;"
 //alert("prm="+prm)
 var a=<m:serverExec expr='D SNDORD^W4MMDLV W 1' varName='PRM' varValue='prm' />

 var to=self.location.href
 self.location.replace(to)
}

var dhtmlfr 
function CourMg()
{
 var to="w4mmpsl.jsp?JB="+GetJB()
 var wd="900px"
 var hg="500px"
 var Left="400px"
 var Top="150px"
 dhtmlfr=dhtmlwindow.open('psl', 'iframe', to,'Courier Management','width='+wd+',height='+hg+',left='+Left+',top='+Top+',resize=1,scrolling=1','recal');
}

function DhtmlClose()
{ 
 if ( dhtmlfr !==null && dhtmlfr !== undefined )
 {
  dhtmlwindow.close(dhtmlfr)
 }
}

function PayCash(ord)
{
 var prm="w4mmdlv.PayCash;"+ord
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PAYCASH^W4MMDLV(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 var ok=ParseTxt(a,";",1,1)
 var msg=ParseTxt(a,";",2,200)
 //alert("PayCash.a="+a)
 if ( ok == '1' ) 
  { GetId("paid"+ord).innerHTML=msg }
 else MsgI(msg)
}

function Back(msd)
{
  var prm="w4mmdlv.Back"
  var a=<m:serverExec expr='K %ARG D CLRTMP^W4KORD D KILL^%W1PRM("HZM"),KILL^%W1PRM("DISPATH"),KILL^%W1PRM("SNDKTC") K @$$^W4MAIN("VIB") W 1' varName='PRM' varValue='prm' />
  var hrf=self.location.href

  if ( !BackHref("HREFLS") )
  { if ( !BackHref("HREFDLV") ) return }
}

function ChangeCursor(El)
{
  El.style.cursor="pointer"
} 

function ChangeOrdKind(el)
{
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&ORDKIND")
 hrf=hrf+"&ORDKIND="+el.value
 //alert("hrf="+hrf)
 self.location.replace(hrf)
}

function ShowList()
{
 clearTimeout(tOut)
 self.location.reload()
 tOut=setTimeout(function(){ShowList()},Dly)
}
 ;
function SelKindOrds()
{
 var vl=GetVl("kindords")
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&KNDO")  
 hrf=hrf+"&KNDO="+vl
 //alert("hrf="+hrf)

 hrf=HrefWithoutPrmS(hrf,"&MKR")
 hrf=hrf+"&MKR=ALL"
 GetId("mkr").disabled=false

 self.location.replace(hrf)
}

function VIDU(ord)
{
  var prm="w4mmdlv.VIDU;"+ord
  var st=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SET^W4MMTIME("VIDU~"_PRM_"~"_$ZD($H,"24:60"))' varName='PRM' varValue='prm' />
  st=Trim(st)
  GetId("tdtaked"+ord).innerHTML=st
}

function ChangeVIDU(ord)
{
  setCookie("DLVORD"+GetJB(),ord+";VIDU",1)
  CallIfr("w4chkpsw.jsp?JB="+GetJB()+"&HEAD=VIDUTIME","ifr")
}
function READY(ord)
{
  var prm="w4mmdlv.READY;"+ord
  var st=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SET^W4MMTIME("READY~"_PRM_"~"_$ZD($H,"24:60"))' varName='PRM' varValue='prm' />
  st=Trim(st)
  GetId("tdready"+ord).innerHTML=st
}

function ChangeREADY(ord)
{
  setCookie("DLVORD"+GetJB(),ord+";READY",1)
  CallIfr("w4chkpsw.jsp?JB="+GetJB()+"&HEAD=READYTIME","ifr")
}

function TAKED(ord)
{
  var prm="w4mmdlv.TAKED;"+ord
  var st=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SET^W4MMTIME("TAKED~"_PRM_"~"_$ZD($H,"24:60"))' varName='PRM' varValue='prm' />
  st=Trim(st)
  GetId("tdtaked"+ord).innerHTML=st
}

function ChangeTAKED(ord)
{
  setCookie("DLVORD"+GetJB(),ord+";TAKED",1)
  CallIfr("w4chkpsw.jsp?JB="+GetJB()+"&HEAD=TAKEDTIME","ifr")
}

function SUPPLIED(ord)
{
  var prm="w4mmdlv.SUPPLIED;"+ord
  var st=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SET^W4MMTIME("SUPPLIED~"_PRM_"~"_$ZD($H,"24:60"))' varName='PRM' varValue='prm' />
  st=Trim(st)
  GetId("tdsuppl"+ord).innerHTML=st
}

function ChangeSUPPLIED(ord)
{
  setCookie("DLVORD"+GetJB(),ord+";SUPPLIED",1)
  CallIfr("w4chkpsw.jsp?JB="+GetJB()+"&HEAD=SUPPLIEDTIME","ifr")
}

function SendAgain(ord)
{
  var el=GetId("tdfax"+ord)
  if ( el == null || el == undefined ) return
  el.style.border="2px brown solid"
  var to="w4mmsnd.jsp?JB="+GetJB()+"&ORD="+ord+"&FIRST=1"
  var leftel=el.getBoundingClientRect().left
  var topel=el.getBoundingClientRect().top
  CallIfr(to,"ifr",self,10,"450px","350px",(leftel+100),(topel-50))
}

function OnLoad()
{
 var prm="w4mmdlv.OnLoad"
 var a=<m:serverExec expr='D KILLDLV^W4MMDLV W 1' varName='PRM' varValue='prm' />  

 <m:if expr='$$DISPATH^W4MMDLV' >
  tOut=setTimeout(function(){ShowList()},Dly)
 </m:if>
}

function OnUnload()
{
}

</script>
</head>

<body onLoad="OnLoad()" >

 <%@ include file="w1toltip.jsp" %>

 <m:if expr='($G(%ARG("VW"))=1)=0' >
  <table class="hdvw" width="100%" border="1">
   <tr>
    <td dir="<m:out expr="$$^%W1DIR" />">
    <m:out expr='$$^%W1DICT($$HD^W4MMDLV)' />
    </td>
   </tr>
  </table>
 </m:if>

<m:exec expr="D ^W4MMDLV" />

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>
</body>
</html>



























