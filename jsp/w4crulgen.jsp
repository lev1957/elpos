
<html>
<!--  ----------- w4crulgen.jsp ------------- -->      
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

function CloseColor()
{
 GetId("ifrcolor").style.visibility="hidden"
}

function ClickColor()
{
 var to="w4clrpck.jsp?JB="+GetJB()+"&IDEXAMPLE=tablebgcolor&KIND=BG"
 CallIfr(to,"ifrcolor","","",'250','250')
}

function DelColor()
{
  GetId("tablebgcolor").style.backgroundColor="WHITE"
  MsgA("BGCOLORDELETED")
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
 var prm="w4crulgen.Submit"

 prm=prm+";"+GetVl("lines")
 prm=prm+";"+GetVl("cols")
 prm=prm+";"+GetId("tablebgcolor").style.backgroundColor
 prm=prm+";"+GetVl("cellwidth")
 prm=prm+";"+GetVl("cellheight")
 prm=prm+";"+ClrRkv(GetVl("ulamnm"))
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SUBMIT^W4CRULGN(PRM)' varName='PRM' varValue='prm' />
 //alert("a="+a) 
 a=Trim(a)
 return a
}

function Submit()
{
 a=Save()
 if ( a !=='1') { MsgEr(a); return }

 var to=HrefWithoutFirst(parent)
 parent.location.replace(to)
}

function Back()
{
  parent.ifrHide('MUST')
}

function OnLoad()
{
}

</script>
</head>

<body onLoad="OnLoad()">
 <%@ include file="w1toltip.jsp" %>

 <m:exec expr='D ^W4CRULGN' /> 

 <iframe name="cwindow" id="ifrcolor" class="ifr"></iframe>
</body>

</m:session>
</html>











































































