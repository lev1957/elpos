<html>
<!-- ----------- w4msdmzv.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4BO")' />
</m:if>

<%@ include file="w1jbarg.jsp" %>

<meta name="viewport" content="user-scalable=no, width=device-width, initial-scale=1.0, maximum-scale=1.0">

<m:exec expr='D ^W3CSS,^W4CSS'  />

<style>
 td {
      font-size:<m:out expr='$$^W3FSZ(14)' />
    }
</style>

<script src="https://cdn.jsdelivr.net/npm/mobile-detect@1.4.4/mobile-detect.min.js"></script>

<script>
<%@ include file="w1proc.jsp" %>

function OnKeyPress(ev)
{
 if ( ev.keyCode == 13 || ev.which == 13 )
 {
  var elsbm=GetId("pswsbm")
  if ( elsbm !== undefined && elsbm !== null )
  { 
    SubmitPsw()
  }
 }
}

function SubmitPsw()
{
 var psw=GetVl("pswid")
 //alert("psw="+psw+" JB="+GetJB())
 var prm="w4msdmzv.SubmitPsw;"+psw
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("PSW",PRM) W 1' varName='PRM' varValue='prm' /> 
 var hrf=self.location.href
 if ( hrf.indexOf("&JB=") < 0 && hrf.indexOf("?JB=")<0 )
 {
   hrf=hrf+"&JB="+GetJB()
 }
 self.location.replace(hrf)
}

function ReView(Id,Prm)
{
  var vl=GetVl(Id)
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&"+Prm)
  hrf=hrf+"&"+Prm+"="+vl
  //alert("Id="+Id+"  hrf="+hrf)

  if ( hrf.indexOf("&CLOSE=0") > -1 && hrf.indexOf("&OPEN=0")>-1 )
  {
   hrf=HrefWithoutPrmS(hrf,"&CLOSE")
   hrf=HrefWithoutPrmS(hrf,"&OPEN")
   if ( Id == "closed" ) { hrf=hrf+"&CLOSE=0&OPEN=1" }
   else if ( Id == "open" ) { hrf=hrf+"&CLOSE=1&OPEN=0" }
   else { hrf=hrf+"&CLOSE=1&OPEN=1" }
  }

  if ( hrf.indexOf("&PRMSL=0") > -1 && hrf.indexOf("&PRMSD=0")>-1 )
  {
   hrf=HrefWithoutPrmS(hrf,"&PRMSL")
   hrf=HrefWithoutPrmS(hrf,"&PRMSD")
   if ( Id == "prmsl" ) { hrf=hrf+"&PRMSL=0&PRMSD=1" }
   else if ( Id == "prmsd" ) { hrf=hrf+"&PRMSL=1&PRMSD=0" }
   else { hrf=hrf+"&PRMSL=1&PRMSD=1" }
  }

  //alert("hrf="+hrf)
  self.location.replace(hrf)
}

function ShowRestReports(addr)
{
  var to=addr+"w4telm.jsp?JB="+GetJB()+"&OPNWND=1&BACK=2"
  OpenWindow(to)
}

function ShowMsd(msd,dat)
{
  setCookie("CURMSD"+GetJB(),msd,1) 
  var hrf=self.location.href
  PutHrf("HRFBACK-S",hrf)
  var to
  <m:if expr='+$G(%ARG("DRC"))=0'>
   to="w4mzvm.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+msd+"&DAT="+dat+"&NET=<m:out expr='$G(%ARG("NET"))' />"
  </m:if>
  <m:if expr='+$G(%ARG("DRC"))'>
   var prm="w4msdmzv.ShowMsd;"+msd
   var addr=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S ADDR=$$SITE^W3R(PRM) D PUT^%W1PRM("DRCMZV",1) S:($E(ADDR,$L(ADDR))="/")=0 ADDR=ADDR_"/" W ADDR' varName='PRM' varValue='prm' />
   addr=Trim(addr)
   if ( addr.length > 5 )
   {
    ShowRestReports(addr)
   }
   return
  </m:if>
  self.location.replace(to)
}

function ClickMam(lmam)
{
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&LMAM")
  hrf=hrf+"&LMAM="+lmam
  self.location.replace(hrf)
}

function TbSug()
{
 var arr=document.getElementsByName("tbsug")
 if ( arr[0].checked ) { parent.hd.ToWhatNow(1); return }
 if ( arr[1].checked ) { parent.hd.ToWhatNow(2); return }
 if ( arr[2].checked ) { parent.hd.ToWhatNow(3); return }
 if ( arr[3].checked ) { parent.hd.ToWhatNow(4); return }
 if ( arr[4].checked ) { parent.hd.ToWhatNow(5); return }
 if ( arr[5].checked ) { parent.hd.ToWhatNow(6); return }
}

function Back()
{
  BackHref("TELBACK")
}

function ClickShaa(shaa)
{
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&OPNSHAA")
  hrf=hrf+"&OPNSHAA="+shaa
  self.location.replace(hrf)
}

function Sort()
{
 var Sort=GetVl("sort")
 var hrf=self.location.href
 var hrf=HrefWithoutPrmS(hrf,"&SORT")
 hrf=hrf+"&SORT="+Sort
 self.location.replace(hrf)
}

function Reload()
{
  self.location.reload()
}

function Graph(dat)
{
  var to="w4msdgrp.jsp?JB="+GetJB()+"&DAT="+dat
  CallIfr(to,"ifr",self,10,"90%","80%","5%","10%")
}

function OnLoad()
{

  document.addEventListener('contextmenu', function(event) {
    event.preventDefault()
  });

  var hrf=self.location.href
  if ( hrf.indexOf("&CLOSE=") == -1 && hrf.indexOf("&OPEN") ==-1 && hrf.indexOf("&PRMSL") == -1 && hrf.indexOf("&PRMSD") == -1 )
  {
   hrf=hrf+"&JB="+GetJB()+"&CLOSE=1&OPEN=1&PRMSD=1&PRMSL=1"
   self.location.replace(hrf)
   return
  }

  var elpsw=GetId("pswid")
  if ( elpsw !== null && elpsw !== undefined )
  {
    elpsw.focus()
    elpsw.select()
    return
  }

  var curmsd=getCookie("CURMSD"+GetJB())
  if ( curmsd !== null && curmsd !== undefined )
  {
    var el=GetId("tr"+curmsd)
    if ( el !== null && el !== undefined )
    {
      el.style.backgroundColor="yellow"
      el.style.color="black"
    }
  }

  setTimeout("Reload()",30000)
}
</script>

<body onLoad="OnLoad()" onKeyPress="OnKeyPress(event)" >
 <m:if expr='$G(%ARG("JB"))&$G(%ARG("MSDR"))&($G(%ARG("NET"))=2)'>
    <m:exec expr='D ^W4MSDMZV' />
 </m:if>

 <m:if expr='$G(%ARG("JB"))&$G(%ARG("MSDR"))&(($G(%ARG("NET"))=2)=0)'>
  <m:if expr='$$GETP^%W1PRM("PSW")=$$PSW^W3MSDR(%ARG("MSDR"))!(+$$PSW^W3MSDR(%ARG("MSDR"))=0)'>
    <m:exec expr='D ^W4MSDMZV' />
  </m:if>
 </m:if>

 <m:if expr='$G(%ARG("JB"))&$G(%ARG("MSDR"))&(($G(%ARG("NET"))=2)=0)'>
  <m:if expr='$$PSW^W3MSDR(%ARG("MSDR"))&((+$$GETP^%W1PRM("PSW")=$$PSW^W3MSDR(%ARG("MSDR")))=0)' >
   <table border="0" dir="<m:out expr='$$^%W1DIR' />" width="100%">
    <tr> 
      <script>
        var detect=new MobileDetect(window.navigator.userAgent)

        if ( detect.mobile() == null && detect.phone() == null )
        {
          document.writeln("<td width='15%'>" )
        } 
        else { document.writeln("<td>" )}
      </script>
      <m:out expr='$$^%W1DICT("PASSWORD")' />
       &nbsp;<input type="password" id="pswid" name="psw" size="12" onKeyPress="OnKeyPress(event)" ></td>
     <td>
       <m:exec expr='D ROUNDBUT^%W1JS("pswsbm",$$^%W1DICT("SUBMIT"),"SubmitPsw()","color:green","wh,22")' />
     </td>
    </tr> 
   </table>
  </m:if>
 </m:if>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</body>
</m:session>
</html>



