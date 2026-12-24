<html>
<!-- -------------------- w4rstgnetrep.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<style>
table { cellpadding: 1px }
</style>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<%@ include file="w3dhtml.jsp" %>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w3calc.jsp" %>

var cnt=0
var cnt1=0 
var sec=0 

function ShowSend()
{
  scrollTo(0,0)
  var t=GetId("TbSnd")
  if (t) t.style.display="block"

  t=GetId("TbDat",parent.hd)
  if (t) t.style.display="none"
  
  var ch=GetId("signall")
  ch.checked=true
  ch.click()
}

function SignAll()
{
 arr=document.getElementsByName("mrkz")
 var ch=GetId("signall")

  for ( i=0 ; i<arr.length ; i++ )
  {
   if ( ch.checked ) { arr[i].checked=true}
   else { arr[i].checked=false}
  }
 }

function Send()
{
  arr=document.getElementsByName("mrkz")
  var snif=""
  var ns
  for ( i=0 ; i<arr.length ; i++ )
  {
   ns=arr[i].id
   ns=ns.substr(4)
   if ( arr[i].checked ) snif=snif+ns+"~"
  }
  var medat=GetVl("MEDTSND:D")
  var addat=GetVl("ADDTSND:D")
  var prm="w4rstgnetrep.Send;<m:out expr='$G(%ARG("MSDR"))' />;"+medat+";"+addat+";"+snif
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S MEDT=$$^%L1DC($P(PRM,";",2),3),ADDT=$$^%L1DC($P(PRM,";",3),3) J SEND^W4RSTGNT(JB,PRM) W ADDT-MEDT' varName='PRM' varValue='prm' />
  //alert("a="+a+" snif="+snif)
  var wait=0
  var arrsnif=snif.split("~")
  for ( i=0 ; i < arrsnif.length-1 ; i++ )
  { 
   wait=wait+(15*(+a+1))
  }
  //alert("wait="+wait)
  WaitResSend(wait)
} 

function ShowSnifProt(snif,mead,dt)
{
  var prm="w4rstgnetrep.ShowSnifProt;"+snif
  //alert("prm="+prm)
  var to
  var a=<m:serverExec expr='N ADDR S PRM=$$^W4PRMSRV(PRM) S ADDR=$$SITE^W3R(PRM) S:ADDR="" ADDR="<PUSTO>" W ADDR' varName='PRM' varValue='prm' />
  if ( a == "<PUSTO>" )
  {
    alert("LINK NOT EXIST !")
    return
  }

  var me=ParseTxt(mead,"^",1,1)
  var ad=ParseTxt(mead,"^",2,2)
  var to=a+"w4rstgprtcl.jsp?MEDAT="+me+"&ADDAT="+ad+"&DTNET="+dt
  //alert("to="+to)
  OpenWindow(to)
} 

function CountDown(startSeconds) {
  var seconds = startSeconds;

  function displaySeconds() {
    GetId("datsnd").innerHTML="[ "+seconds+" ]"
    seconds--;

    if (seconds < 0) {
      clearInterval(intervalId);
      self.location.reload()
    }
  }

  const intervalId = setInterval(displaySeconds, 1000);
}

function WaitResSend(wt)
{
  var prm="w4rstgnetrep.WaitResSend"
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$GETP^%W1PRM("RSTGRES") S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  //alert("WaitResSend.a="+a)
  if ( a == "END" )
  {
   MsgI("DONE")

   var t=GetId("TbDat",parent.hd)
   if (t) t.style.display="block"

   CountDown(wt)
   return
  }

  GetId("datsnd").innerHTML=a
  setTimeout("WaitResSend()",1000)
  
}

function CancelSend()
{
  var t=GetId("TbSnd")
  if (t) t.style.display="none"

  t=GetId("TbDat",parent.hd)
  if (t) t.style.display="block"
}

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >
 <div align="center">
  <m:exec expr='D ^W4RSTGNT' />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































