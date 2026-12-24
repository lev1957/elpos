
<html>
<!--  ----------- w4prmmsf.jsp ------------- -->      
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">


<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^W3CSS' />

<script>

<%@ include file="w1procg.jsp" %>

function Msd()
{
 return '<m:out expr='$$GETP^%W1PRM("MSD")' />'
}

function MsgEr(a) 
{
   var p=""
   if (a.indexOf(";") > -1 )
   { 
     p=ParseTxt(a,";",2,2)
     a=ParseTxt(a,";",1,1)
   }

   MsgA(a,p)
}


function Save()
{
 var prm="w4prmmsf.Save"

 prm=prm+";"+GetVl("colxmlz")
 prm=prm+";"+GetVl("colymlz")
 prm=prm+";"+GetVl("colxsh")
 prm=prm+";"+GetVl("colysh")
 prm=prm+";"+GetVl("colxgr")
 prm=prm+";"+GetVl("colygr")
 prm=prm+";"+GetVl("colxprt")
 prm=prm+";"+GetVl("colyprt")
 prm=prm+";"+GetVl("colxadd")
 prm=prm+";"+GetVl("colyadd")

 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SUBMIT^W4PRMMSF(PRM)' varName='PRM' varValue='prm' />
 //alert("a="+a) 
 a=Trim(a)
 return a
}

function Submit()
{
 a=Save()
 if ( a !=='1') { MsgEr(a); return }

 Back()
}

function Back()
{
  BackHref("HRFB")
}

function OnLoad()
{
}

</script>
</head>

<body onLoad="OnLoad()">
 <%@ include file="w1toltip.jsp" %>

 <m:exec expr='D ^W4PRMMSF' /> 

 <iframe name="cwindow" id="ifrcolor" class="ifr"></iframe>
</body>

</m:session>
</html>











































































