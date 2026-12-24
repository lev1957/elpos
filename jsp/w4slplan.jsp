<html>
<!-- -------------------- w4slplan.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS' />

<style>
 #Tbl th { border: 1px black solid }
 #Tbl td { border: 1px grey solid }
</style>

<script>

<%@ include file="w1procg.jsp" %>

function ShowOrd(ord)
{
 var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&FIRST=1"

 CallIfr(to,"ifr",self,10,"94%","98%","3%","1%")
}

function ChangePsl()
{
  MsgI("WAIT")
  setTimeout("ChangePsl1()",500)
}

function ChangePsl1()
{
  Save(1)
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&PSL")
  hrf=hrf+"&PSL="+GetVl("psl")
  //alert("hrf="+hrf)
  self.location.replace(hrf)
}

function ChangeCourierCv(ord,el)
{
 var divcv=GetId("divcv")
 if ( divcv == null || divcv == undefined ) return
 var disp = divcv.style.display 
 //alert("disp="+disp)

 if ( disp !== "none" ) 
 {
  setTimeout('HideDivCv()',100)
  return
 }

 var rect = el.getBoundingClientRect();
 var absX = 3 //rect.left + self.scrollX;
 var absY = rect.top + self.scrollY;
 var wd= rect.width

 divcv.style.left=absX
 divcv.style.top=absY+25
 divcv.style.width=wd+30

 divcv.style.display=""
 //console.log("setCookie.ord="+ord+" JB="+GetJB())
 //setCookie("ORD"+GetJB(),ord,1)
 window["ord"]=ord
}

function ChoiceSlCeva(sl)
{
 //var ord=getCookie("ORD"+GetJB())
 if ( window["ord"] == "undefined" ) return
 var ord=window["ord"]
 //delete window["ord"]
  
 if ( ord == undefined || ord == null || ord == "" ) return
 var elcvnm=GetId("nmcv"+sl)
 if ( elcvnm == null || elcvnm == undefined ) return

 var cvnm=elcvnm.innerHTML
 var elsl=GetId("sl"+ord)
 var elnm=GetId("nm"+ord)
 //console.log("ord="+ord+" len="+ord.length+" sl="+sl+" elnm="+elnm+" cvnm="+cvnm )
 if (elsl) { elsl.innerHTML=sl }
 if (elnm)
{
  elnm.innerHTML=cvnm 
  elnm.style.backgroundColor=elcvnm.style.backgroundColor
  elnm.style.color=elcvnm.style.color
 }

 setTimeout('HideDivCv()',100)
}

function HideDivCv()
{
 var Div=GetId("divcv")
 if ( Div )
 {
  Div.style.display="none"
 }
} 

function Send2Psl(whatsapp)
{
 ChangeFontSize(-1)

 var email=GetVl("mailpsl")
 var namedoc="Delivery%20Plan"
 var prm="w4slplan.Send2Psl;<m:out expr='$G(%ARG("DAT"))' />;<m:out expr='$G(%ARG("PSL"))' />;"+namedoc+";"+email+";"+whatsapp

 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SNDMAIL^W4SLPLAN(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a) 
 //alert("SendMail: a="+a)
 if ( +a !== 0 )
  {
    MsgA("ERROR "+a); return;
  }
 MsgA("DONE")
 ChangeFontSize(1)
}

var basecolor
function ChangeTime(ord)
{
 var el=GetId("tdtime"+ord)
 var eltr=GetId("tr"+ord)
 if ( !el || !eltr ) return
 basecolor=eltr.style.backgroundColor
 var shaa=GetVl("slshaa"+ord)
 var min=GetVl("slmin"+ord)
 color="lightyellow"
 if ( shaa == "00" && min=="00" ) color=basecolor
 if (el) { el.style.backgroundColor=color }
}

function Back()
{
  <m:if expr='$G(%ARG("PSL"))'>
   var hrf=self.location.href
   hrf=HrefWithoutPrmS(hrf,"&PSL")
   self.location.replace(hrf)
   return
  </m:if>

  var prm="w4slplan.Back;<m:out expr='$G(%ARG("DAT"))' />"
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM)  D CLRFLAG^W4SLPLAN(PRM) W 1' varName='PRM' varValue='prm' />

  self.location.replace("w3stam.jsp?JB="+GetJB() )
  parent.hd.location.reload() 
}

function Print()
{
 ChangeFontSize(-1)
 GetId("divbut").style.display="none"
 self.print()
 ChangeFontSize(1)
}

function Save(noback)
{
 if ( typeof noback == ' undefined' ) noback=""
 <m:if expr='$G(%ARG("PSL"))' >
  return
 </m:if>

 var t=GetId("Tbl")
 var i,trid,ord,sl,prm,cmnt,slel,slshaa,slmin,sltim
 var dt="w4slplan.Save;<m:out expr='$G(%ARG("DAT"))' />"
 var a=<m:serverExec expr='S DT=$$^W4PRMSRV(PRM) S DT=$$^%L1DC(DT,3) D GLPLAN^W4SLPLAN K:DT @GLPLAN W 1' varName='PRM' varValue='dt' />

 for ( i=1 ; i<t.rows.length ; i++ )
 {
   trid=t.rows[i].id
   ord=trid.substr(2)

   <m:if expr='$$SLCEVA^W4PRM'>
   slel=GetId("sl"+ord)
   sl=""
   if (slel) sl=slel.innerHTML
   </m:if>

   <m:if expr='+$$SLCEVA^W4PRM=0'>
   sl=GetVl("sl"+ord)
   </m:if>

   //alert("sl="+sl)
   cmnt=ClrVl("cmnt"+ord)
   slshaa=GetVl("slshaa"+ord)
   slmin=GetVl("slmin"+ord)
   sltim=slshaa+":"+slmin
   //console.log("ord="+ord+" sltim="+sltim)

   if (+sl>0 || cmnt !== "" || (sltim !=="" && sltim !=="00:00") ) 
   {
    prm=dt+";"+ord+"^"+sl+"^"+GetVl("tim"+ord+":T")+"^"+cmnt+"^"+sltim
    //console.log("prm="+prm)
    a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4SLPLAN(PRM)' varName='PRM' varValue='prm' />
   }
 }

 //alert("a="+a)
 if ( a=='1')
 {
   MsgA("SAVED")
   if ( !noback ) Back()
   return
 }

 else MsgA("ERROR")
}

function MapDlv()
{
  var prm="w4slplan.MapDlv"
  var hrf=self.location.href
  PutHrf("HRFVWDLV",hrf)
  var to="w4vwdlv1.jsp?JB="+GetJB()+"&SLPLAN=1&DAT=<m:out expr='$G(%ARG("DAT"))' />"
  self.location.replace(to)
}

function Restore()
{
 var prm="w4slplan.Restore;<m:out expr='$G(%ARG("DAT"))' />"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D RESTORE^W4SLPLAN(PRM) W 1' varName='PRM' varValue='prm' /> 
 MsgA("DONE")
 var hrf=self.location.href
 self.location.replace(hrf)
}

function OnLoad()
{
 var qnords=GetId("qnords")
 var t=GetId("Tbl") 
 if ( qnords && t )
 {
  qnords.innerText=t.rows.length-1
 }
}

function OnUnload()
{
 //setCookie("ORD"+GetJB(),"",0)
 delete window["ord"]
}

</script>
</head>

<body onLoad='OnLoad()' onUnload='OnUnload()'  >
 <m:exec expr='D ^W4SLPLAN' />

 <m:if expr='$$^%L1DC($G(%ARG("DAT")),8)=6&$$SF^W4PRM'>
  <m:exec expr='S %ARG("DAT")=$$^%L1DC(%ARG("DAT"),"1+2") D ^W4SLPLAN' />
 </m:if> 

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</body>
</m:session>
</html>


















































































































































































