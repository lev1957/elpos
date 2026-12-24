<html>
<!-- ----------- w4paycap.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4PAYCAP" D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4digit.jsp" %>
<%@ include file="w4proc.jsp" %>

function Click(tblid,tdid)
{
  var i,tdi;
  var t=GetId(tblid) ;
  if ( t== null || t == undefined ) return ;
  for ( i=1; i < t.rows.length ; i++ )
   {
     tdi=t.rows[i].cells[0].id
     if ( tdi == tdid )
       { t.rows[i].cells[0].style.backgroundColor="yellow" }
     else
       { t.rows[i].cells[0].style.backgroundColor="white" }
   }
   var prm="w4paycap.Click;"+tblid+";"+tdid
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SET^W4PAYCAP(PRM) W 1' varName='PRM' varValue='prm' />
}

function Sbm()
{
 var prm="w4paycap.Sbm"
 var a=<m:serverExec expr='W $D(^[$$^W3MAIN]W4PAY($$COUNTRY^W3PRM,3,"PAYM",+$$GET^W4TMPPAY(3,"SA")))' varName='PRM' varValue='prm' /> 
 //alert("Sbm: a="+a) 
 if ( a>0 )
  {
   prm="w4paycap.Sbm1"
   var sa=<m:serverExec expr='W +$$GET^W4TMPPAY(3,"SA")' varName='PRM' varValue='prm' /> 
   //alert("sa="+sa)
   self.location.replace("w4pay.jsp?JB="+GetJB()+"&VT=3&VZ=PAYM&SUM=<m:out expr='$G(%ARG("SUM"))' />&PRMC="+sa)
   return
  }

 self.location.replace("w4pay.jsp?JB="+GetJB()+"&VT=3&VZ=CRCARD&SUM=<m:out expr='$G(%ARG("SUM"))' />")
}

function Cnc()
{
 <m:if expr='$$^W4CBFROM' >
   self.location.replace("w4lcbcr.jsp?JB="+GetJB()+"&LKH=<m:out expr='$$GET^%W1PRM("LKH")' />")
   return
 </m:if>

 if ( Ashram() ) { ExitAshram(); return }

 self.location.replace("w4pay.jsp?JB="+GetJB()+"&FIRST=1")
}

function OnLoad()
{
} 
</script>

</head>
<body onLoad='OnLoad()'  >
<m:exec expr='D ^W4PAYCAP' />

</m:session>
</body>
</html>


