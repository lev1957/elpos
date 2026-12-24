<html>
<!-- -------------------- w1shell.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<title>Shell</title>
<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W1SHELL")' />
</m:if>

<m:exec expr='D ^%W1ARG,^W3CSS' /> 

<style>
body, div, p {
  user-select: text;
}
</style>

<script>

<%@ include file="w1prcb.jsp" %>

var bg=1

function Cmd(nn,i)
{
  var a1=""
  var el=GetId("ou"+nn)
  //alert("el="+el)
  if ( el !==null && el !== undefined )
  {
   var vl=GetVl("cmd"+nn)
   var prm="w1shell.Cmd;"+nn+";"+vl
   //alert("prm="+prm)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CMD^W1SHELL(PRM)' varName='PRM' varValue='prm' />
   //alert("a="+a)
   el.innerHTML=ParseTxt(a,";",1,1)
   if ( ParseTxt(a,";",1,1)=="$ZSY\=0" )
   {
      var ou=""
      var col=ParseTxt(a,";",2,2)
      //alert("col="+col) 
      var k=0
      for ( i=1 ; i< (+col+1 ); i++ ) 
      {
        prm=i+""
        a1=<m:serverExec expr='W $$OU^W1SHELL(PRM)' varName='PRM' varValue='prm' />
        //alert("a1="+a1)
        ou=ou+a1+"<br><br>"
        k=k+1
        //if ( k>20) break;
       //alert("ou="+ou)
      }
      //alert("ou="+ou+" nn="+nn)
      el.innerHTML=ou
      //alert("ou="+ou)
      /*
      if ( i < (+col+1) )
      {
        var con=confirm("Continue ?")
        if ( con ) Cmd(nn,i)
      }
      */
   }
  } 
}

function Clear(nn,i)
{
  var el=GetId("cmd"+nn)
  if ( el !==null && el !== undefined )
  {
   el.value=""
  } 
  el=GetId("ou"+nn)
  if ( el !==null && el !== undefined )
  {
   el.innerHTML=""
  } 
}

function Back()
{
 BackHref("HRFB")
}
</script>
</head>

<body>

 <m:exec expr='D ^W1SHELL' />

</body>
</m:session>
</html>

