<html>
<!-- -------------------- w4msgai.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>

function Submit()
{
 var w4ain=AIN()
 prm="w4msgai.Submit"
 var a=<m:serverExec expr='D VOZVR3^W4MENUBT W 1' varName='PRM' varValue='prm' />

 var jb=GetJB()

 var ppp=parent.parent.parent
 var hrfp=ppp.location.href

 <m:if expr='$$GRITVW^W4PRM'>
  ReviewW4Menu(ppp)
  return
 </m:if> 

 ppp.bot.location.reload()

 if ( ppp.ord !== null && ppp.ord != undefined )
  {
   ppp.ord.location.replace("w4hzord.jsp?JB="+GetJB()+"&TXT=")
  }
  var to
  var cdkv=Cdkv()
  var srch="<m:out expr='$$GETP^%W1PRM("SRCH")' />"

  if ( cdkv =="" || cdkv == "0" || isNaN(cdkv) )
  { 
    to="w4hztfr.jsp?JB="+jb+"&CDKV="+cdkv+"&FIRST=1";
  }
  else if ( srch == "" || srch.indexOf("<UNDEF") > -1 )
  { 
    to="w4hzprtn.jsp?JB="+jb+"&CDKV="+cdkv+"&SHID=&FIRST=1";
  } 
  else
  { 
     to="w4hzprtn.jsp?JB="+jb+"&SRCH="+srch+"&FIRST=1"
  }

  if ( Small() && w4ain )
  {
    to=ToMnSmall("0","ORD")
    ppp.location.replace(to)
    return
  }

  ppp.tfr.location.replace(to)

} 


function Cancel()
{
 parent.ifrHide("MUST")
}

</script>

</head>

<body bgcolor="#fafad2" " >

 <m:exec expr='D ^W4CSS,^W4MSGAI' />

</body>
</m:session>
</html>


















































































































































































