<html>
<!--  ----------- w5hztfr.jsp ------------- -->      
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W5HZTFR" D ^%W1ARG S W3CSS("NOBODY")="" D ^W3CSS D KILL^%W1PRM("W5ORDDT")' /> 

<style>
body {
       background-color: #403F44
     }

</style>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w5proc.jsp" %>

function TfrClick(kv)
{
 PutHrf("HRFBG",HrefWithoutFirst(self) )

 ClearColor(kv)

 //var to="w5mnp.jsp?JB="+GetJB()+"&CDKV="+kv
 var to="w5hzprt.jsp?JB=<m:out expr='$G(JB)' />&CDKV="+kv
 self.location.replace(to)
}

function ClearColor(kv)
{
 var tb=GetId("TblTfr")
 var i
 for ( i=0; i<tb.rows.length ; i++ )
 { 
  idtd=tb.rows[i].cells[0].id
  //alert("idtd="+idtd+"  kv="+kv )

  if ( idtd ==  ("kv"+kv)  )
  {
   //alert("ok")
   GetId(idtd).style.color="red"
  }
  else
  {
   GetId(idtd).style.color="black"
  }
 }
}

function Close()
{
 <m:if expr='$G(%ARG("MSD"))'>
 
 </m:if>

 Back2Rest()
}

function OnLoad()
{
 setCookie("SMALL"+GetJB(),"1",1)
 var prm="w5hztfr.OnLoad"
 var a=<m:serverExec expr='W $$^W3VLDTM($ZD($H,"DDMMYY"),$$T^%L1TIME($P($H,",",2)+1000))' varName='PRM' varValue='prm' />
 //alert("a="+a)
 if ( +a == -3 )
 {
  Msg("FUTDAT","","font-size:<m:out expr='$$^W3FSZ(20)' />;background-color:red;color:white","","",72,72)
 }
}

</script>

</head>

<body onLoad="OnLoad()">

 <m:exec expr='D ^W5HZTFR' />

 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</m:session>

</body> 
</html>


















































































