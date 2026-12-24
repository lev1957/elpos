<html>
<!-- -------------------- w1dict.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W1DICT")' />
</m:if>

<m:exec expr='D ^%W1ARG,^W3CSS' /> 

<style>
body, div, p {
  user-select: text;
}
</style>

<script>

<%@ include file="w1procg.jsp" %>

function ShowDict()
{
 var lng1=GetVl("sel1")
 var lng2=GetVl("sel2")

 self.location.replace("w1dict.jsp?JB="+GetJB()+"&LNG1="+lng1+"&LNG2="+lng2)
}

function Changed(ind)
{
 var chnid="chn"+ind
 GetId(chnid).checked=true
}

function Submit()
{
 var i,tbl,prm,a,chnvl ;
 var tbl=GetId("TblDict")
 var lng2=GetVl("sel2")

 for (i=1 ; i<tbl.rows.length ; i++ )
 {
   trid=tbl.rows[i].id
   chnvl=GetVl("chn"+trid) 
   if ( chnvl == '1' )
   {
     prm="w1dict.Submit;"+trid+";"+lng2+";"+ClWeb(U2L(GetVl("vl2"+trid),lng2))
     //alert("prm="+prm)
     a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SAVE^W1DICT(PRM) W 1' varName='PRM' varValue='prm' />
   }
 }
 MsgA("DONE")
}

function Back()
{
 BackHref("HRFB")
}

</script>
</head>

<body>

 <m:exec expr='D ^W1DICT' />

</body>
</m:session>
</html>


















































































































































































