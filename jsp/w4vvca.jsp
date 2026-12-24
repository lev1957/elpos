<html>
<!-- -------------------- w4vvca.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^W3CSS,^W4CSS'  />

<script>
<%@ include file="w1prcg.jsp" %>

function Submit() 
{
 var crcard=GetVl("crcard")
 var p1=GetVl("p1")
 var pn=GetVl("pn")
 var pc=GetVl("pc")
 var mmyy=GetVl("mmyy")
 var cvv=GetVl("cvv")
 var tz=GetVl("tz")

 if ( crcard == "" )
 {
   MsgA("CRCARDMUST")
   GetId("crcard").focus()
   return
 }

 if ( crcard.length < 7 )
 {
   MsgA("CRCARDWRONG")
   GetId("crcard").focus()
   return
 }
/*
 if ( ( p1 == "" || +p1 == 0 ) && ( pn == ""|| +pn == 0 ) )
 {
   MsgA("PAYMENTMUST")
   GetId("p1").focus()
   return
 }

 if ( ( +pn > 0 ) && ( pc == "" || +pc == 0 ) )
 {
   MsgA("NEXTPAYMENTMUST")
   GetId("pc").focus()
   return
 }

 if ( ( +pc > 0 ) && ( pn == "" || +pn == 0 ) )
 {
   MsgA("PAYMENTSNUMBERMUST")
   GetId("pc").focus()
   return
 }
*/
 if ( tz == "" || tz.length <9 )
 {
  MsgA("IDWRONG")
  GetId("tz").focus()
  return
 }

 var prm="w4vvca.Submit;"+crcard+";"+p1+";"+pc+";"+pn+";"+mmyy+";"+cvv+";"+tz+";<m:out expr='$G(%ARG("SUM"))' />;<m:out expr='$G(%ARG("H2"))' />"
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SUBMIT^W4VVCA(PRM)' varName='PRM' varValue='prm' />

 if ( a == "1" )
 {
  MsgA("DONE")
  self.location.replace("w3stam.jsp?JB="+GetJB())
  return
 }

 if ( a !== "1" )
 {
  var msg=ParseTxt(a,"~",1,1)
  var Id=ParseTxt(a,"~",2,2)
  MsgA(msg)
  if ( Id !== "" )
  {
    var fld=GetId(Id)
    if ( fld ) fld.focus()
    return
  }

  if ( msg == "TOOLATE" )
 {
   self.location.replace("w3stam.jsp?JB="+GetJB())
   return
  }
 }

}

function OnLoad()
{

}

</script> 
</head>

<body onLoad="OnLoad()" >

 <m:exec expr='D ^W4VVCA($G(%ARG("JB")),$G(%ARG("SUM")))' />

</body>
</m:session>
</html>


















































































































































































