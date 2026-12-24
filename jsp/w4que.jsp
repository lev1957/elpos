<html>
<!-- -------------------- w4que.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(JB)=0' >
 <m:setSessionId expr='$$^%W1SsID("W4QUE")' />
</m:if>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS' />

<style>
 <m:exec expr='D TBLRND^W3CSS("TblQue",10)' />
</style>

<script>
<%@ include file="w1proc.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w5proc.jsp" %>

function ClickReady(ord,dz,pele,hzm,again)
{
  if ( typeof pele == 'undefined' ) pele=""
  if ( typeof hzm == 'undefined' ) hzm=""
  if ( typeof again == 'undefined' ) again=""
  var prm="w4que.ClickReady;"+dz+";"+ord+";"+pele+";"+hzm+";"+again
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETREADY^W4QUE(PRM)' varName='PRM' varValue='prm' />
  var tr=GetId("tr"+ord)
  //alert("a="+a+" tr="+tr)
  if ( tr )
  {
    tr.style.display="none"
  }
}

function ShowOrd(ord)
{
  SaveScrollY(self,"QUEY")
  var hrf=self.location.href
  var quejb="QUE"+GetJB()
  setCookie(quejb,hrf,1)
  var prm="w4que.ShowOrd;"+ord
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("QUEORD",PRM) W 1' varName='PRM' varValue='prm' />

  var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&VIEW=2&FIRST=1"
  self.location.replace(to)
  return
}

function SendAgain()
{
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&AGAIN")
  if ( hrf.indexOf("JB=") < 0 ) hrf=hrf+"?JB="+GetJB()
  hrf=hrf+"&AGAIN=1"
  self.location.replace(hrf)
}

function Back2Normal()
{
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&AGAIN")
  if ( hrf.indexOf("JB=") < 0 ) hrf=hrf+"?JB="+GetJB()
  hrf=hrf+"&AGAIN=0"
  self.location.replace(hrf)
}

function ShowTel(showtel)
{
  if ( typeof showtel == 'undefined' ) showtel=0
  showtel=1-showtel
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&SHOWTEL")
  if ( hrf.indexOf("JB=") < 0 ) hrf=hrf+"?JB="+GetJB()
  hrf=hrf+"&SHOWTEL="+showtel
  self.location.replace(hrf)
}

function Back()
{
}

function SetColor(ord)
{
      if ( ord !== "" )
      {
        var tr=GetId("tr"+ord)
        if (tr)
        {
          tr.style.backgroundColor="lightgrey"
          tr.style.color="grey"
          var btn=GetId("btn"+ord)
          if ( btn ) btn.style.display="none"
        }
      }
}

function CheckQue()
{
 var prm="w4que.CheckQue"
 var a=<m:serverExec expr='N A S A=$$RDYLIST^W4QUE S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />

 if ( a !== "<PUSTO>")
 {
   var LenRdy=a.split(";").length
   //alert("a="+a+ " LenRdy="+LenRdy)
   for ( var i=1 ; i<LenRdy; i++ )
   {
     ord= ParseTxt(a,";",i,i)
     //alert("ord="+ord)
     SetColor(ord)
   }
 } 

 setTimeout("CheckQue()",1000)
}

function OnLoad()
{
  SetScrollY("QUEY")
  setTimeout("CheckQue()",1000)
  setTimeout("self.location.reload()",15000)
}

</script>

</head>

<body onLoad="OnLoad()" style="<m:out expr='$$BG^W4BGBODY' />" >

 <m:exec expr='D ^W4QUE' />

</body>
</m:session>
</html>


















































































































































































