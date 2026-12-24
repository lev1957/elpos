<html>
<!-- ----------- w4caj.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<script>
<%@ include file="w1procg.jsp" %>

<m:exec expr="D FORMAT^%W1JS" />

function Sum()
{
 return GetVl("sum")
}

function PyNmb()
{
 return GetVl("pynmb")
}

function First()
{
 return GetVl("first")
}

function PaymNumberChanged()
{
 var pynmb=PyNmb()
 //alert("pynmb="+pynmb)

 if ( pynmb > 1 )
 {
  GetId("first").disabled =false
  //alert("firstlen="+First().length )
  if ( First() == "" )
  {
   GetId("first").value=Format(Sum()/pynmb,2)
  }
  return
 }

 GetId("first").disabled =true
} 

function Submit()
{
 var sum=Sum()

 if ( isNaN(sum) )
 { 
  MsgA("FLDNUM","PAYMENTSUM!D")
  FocSelID("sum")
  return
 }

 if ( sum < 1 && sum > -1 ) 
 {
  MsgA("SUMTOOSMALL")
  FocSelID("sum")
  return
 }

 var pynmb=PyNmb()
 if ( pynmb > 1)
 {
  var first=First()
  if ( isNaN(first) )
  {
   MsgA("FLDNUM","PAYMENTSUM!D")
   FocSelID("first")
   return
  }
  if ( +first == 0 )
  {
   MsgA("NOZERO")
   FocSelID("first")
   return
  }

  if ( sum-first-(pynmb-2) < 1 )
  {
   MsgA("FIRSTPAYMENTTOOBIG")
   FocSelID("first")
   return
  }
 }

 var prm="w4caj.Submit;"
 prm=prm+sum+";"+GetVl("crkind")+";"+PyNmb()+";"+First()

 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SAVE^W4CAJ(PRM) W 1' varName='PRM' varValue='prm' />

 var href=HrefWithoutFirst(parent)
 href=HrefWithoutPrmS(href,"&VZOK")

 var to=href+"&VZOK=1&FIRST=0"
 //alert("to="+to)

 parent.location.replace(to)

}

function Back()
{
 parent.ifrHide('MUST','ifr')
}

function OnLoad()
{
 GetId("sum").focus()
}
</script>

</head>

<body onLoad="OnLoad()">
<m:exec expr='D ^W4CAJ' />
</m:session>
</body>
</html>


