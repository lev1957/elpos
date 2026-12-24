<html>
<!-- -------------------- wmrepvw.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>
<%@ include file="w1proc.jsp" %>
<%@ include file="wmproc.jsp" %>

function Submit()
{
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&DAT1")
 hrf=HrefWithoutPrmS(hrf,"&DAT2")
 hrf=HrefWithoutPrmS(hrf,"&STR")
 hrf=hrf+"&DAT1="+GetVl("DAT1:D")
 hrf=hrf+"&DAT2="+GetVl("DAT2:D")
 hrf=hrf+"&STR="+GetVl("zapr")
 hrf=hrf+"&SHOW=1"
 //alert("hrf="+hrf)
 self.location.replace(hrf)
}

function Print()
{
  GetId("divbtn").style.visibility="hidden"
  GetId("divbtncsr").style.visibility="hidden"

  self.print()
  Sleep(4)
  Back()
}

function CSRPrint(cdrep,st)
{
  var prm="wmrepvw.CSRPrint;"+cdrep+";"+st
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PC^WMREPVW(PRM) W 1' varName='PRM' varValue='prm' />
  MsgI("DONE")
  Sleep(2)
  Back()
}

function Back()
{
  parent.ifrHide('MUST')
}

function OnUnload()
{
 var prm="wmshowcb.Unload"
 var a=<m:serverExec expr='K @$$^W4MAIN("VRM") W 1' varName='PRM' varValue='prm' /> 
}

</script>

</head>

<body onUnload="OnUnload()" >

 <m:exec expr='D ^WMREPVW' />

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</body>
</m:session>
</html>


















































































































































































