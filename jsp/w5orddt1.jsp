
<html>
<!-- -------------------- w5orddt1.jsp --------------->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<title>Delivery Order</title>
<m:exec expr='N W3CSS D ^%W1ARG,^W3CSS D PUT^%W1PRM("W5ORDDT","W5ORDDT1")' />

<style>
 td { padding:<m:out expr='$S($$^W4SIMUL:4,1:7)'/>px }

 body {
      <m:out expr='$$BGBDSMALL^W3CSM(1)' />
      }

table#orddt1 input {
       background-color:#ebebeb;
      }
</style>

<%@ include file="w3dhtml.jsp" %>

<script type="text/javascript">

var acnCount=0;
var tou;
<%@ include file="w1proc.jsp" %>
<%@ include file="w4lkadr.jsp" %>
<%@ include file="w4procl.jsp" %>
<%@ include file="w3procdet.jsp" %>

<m:exec expr="D READONLY^%W1JS,FORMAT^%W1JS,LEN^%W1JS,PARSE^%W1JS" />

function MsgClose()
{
 GetId("ifrmsg").style.visibility="hidden"
 if ( rkv !== null && rkv !== undefined )
  { rkv.focus(); rkv.select()
    return false
  }
 return true 
}

function Back2Order()
{
 var to='w3hzord.jsp?JB=<m:out expr='+$G(JB)' />&CODE=<m:out expr='$G(%ARG("CODE"))' />&W6=<m:out expr='$$^W6ARG' />'
 self.location.replace(to)
}

var b=-1; c=null;

function Continue()
{
 var code="<m:out expr='$$GET^%W1PRM("CODE")' />"

 var svlk=true

 var prm=ClrVl("NAME")+";"+ClrVl("COMP")+";"+ClrVl("TELB")
 prm=prm+";"+ClrVl("PELE")+";"+ClrVl("EMAIL")

 var a=<m:serverExec expr='W $$VLD^W5ORDDT1(PRM)' varName='PRM' varValue='prm' />
 //alert("a="+a) 

 if ( a !== "OK" )
 {
   var cder=ParseTxt(a,"^",1,1)
   var fldprm=ParseTxt(a,"^",2,2)
   var fld=ParseTxt(a,"^",3,3)

   Msg(cder,fldprm)

   rkv=GetId(fld)

   if ( rkv !== null && rkv !== undefined )
   {
    rkv.focus()
   }
   return
 }

 CallTfr(code,svlk)

 var wn=self.location.replace("w5orddt2.jsp?JB="+GetJB());
}

function LoadBt()
{ 
}

function OnUnload()
{
 KillMsgTop()
}

</script>
</head>

<body>

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

<m:exec expr='N CODE S PRM="IN" S CODE=$G(%ARG("CODE")) D ^W5ORDDT1(PRM,CODE)' />

</m:session>
</body>
</html>













































































































































