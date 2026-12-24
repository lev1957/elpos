<html>
<!-- -------------------- w4snifim.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS'  />

<script>
<%@ include file="w1prcg.jsp" %>

function MsgVw(txt)
{
  var pord=parent.ord
  if ( pord=null || pord == undefined ) pord=parent.parent.ord
  if ( pord=null || pord == undefined ) pord=parent.parent.parent.ord
  if ( pord=null || pord == undefined ) return
  pord.MsgI(txt)
}

function Send(snif)
{
 var prm="w4snifim.Send;"+snif
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SEND^W4SNIFIM(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 var res=ParseTxt(a,":",1,1)
 var ord=ParseTxt(a,":",2,2)
 var msger=ParseTxt(a,":",3,3)
 var prm='w4snifim.Send'

 if ( res == 'OK' )
 {
  MsgVw("DONE")
  Sleep(2)
  if ( ord == "" ) ord='<m:out expr='$G(%ARG("ORD"))' />'
  a=<m:serverExec expr='D PUT^%W1PRM("OLDHZM",$$GET^%W1PRM("HZM")) W 1' varName='PRM' varValue='prm' />
  to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord
  parent.parent.location.replace(to)
  return true;
 }

 if ( res == 'ER:' )
 {
  //alert("msger: a="+a)
  MsgVw(msger,ord)
  Sleep(3)

  if ( msger.indexOf("PAYMENTDELETINGERROR" ) > -1 )
  {
    if ( +ord > 0 )
    {
     var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord
     a=<m:serverExec expr='D PUT^%W1PRM("OLDHZM",$$GETP^%W1PRM("HZM")) W 1' varName='PRM' varValue='prm' />
     var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord
     parent.parent.location.replace(to)
    }
  }

  return false;
 }
}

function Back()
{
 parent.ifrHide('MUST')
}
</script>
</head>

<body>

 <m:exec expr='D ^W4SNIFIM' />

</body>
</m:session>
</html>


















































































































































































