<html>
<!-- -------------------- w4hbmaserrlist.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<style>
 table {
         font-size:<m:out expr='$$^W3FSZ(14)' />
       }
 p {
         font-size:<m:out expr='$$^W3FSZ(18)' />
       }
</style>

<script>
<%@ include file="w1proc.jsp" %>


function ChoiceInv(hb,coddoc)
{
  var hbold=GetVl("HB",parent)
  GetId("HB",parent).value=hb

  if ( hb !== hbold )
  {
    var hbmasres=GetId("hbmasres",parent)
    if ( hbmasres) hbmasres.value=""
    var hbmas=GetId("HBMAS",parent)
    if (hbmas) hbmas.value=""
    var custtz=GetId("CUSTTZ")
    if (custtz) custtz.value="" 
    var hbmas=GetId("HBMAS")
    if ( custtz !== null && custtz !== undefined ) custtz.value="" 
    if ( hbmas !== null && hbmas !== undefined ) hbmas.value="" 
    var sbmbtn=GetId("sbmbtn",parent)
    if (sbmbtn) sbmbtn.style.display="block"
  }

  Back()
}

function ShowInv(hb,coddoc)
{
 if ( coddoc == "HMK" )
 {
   var prm="w4vvhbms.ShowInvoice;"+hb
   //alert("prm="+prm)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM),A="" S:PRM A=$G(@$$^W4GL("P1HB")@(PRM)) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
   a=Trim(a)

   a=ParseTxt(a,"\\",1,1)
   //alert("a="+a)
   if ( a == "<PUSTO>" ) a=""

   if ( a !=="" && !isNaN(a) )
   {
     //w1procgShowOrd(a)
     var to="w4pchbp.jsp?JB="+GetJB()+"&ORD="+a+"&WIN=OPEN"
     OpenWindow(to)
     return
   }
 }

 if ( coddoc !== "HMK" )
 {
   var prm="w4vvhbms.ShowInvoice;"+coddoc+";"+hb
   var a=<m:serverExec expr='N A,HB,CODDOC S PRM=$$^W4PRMSRV(PRM),A="" S CODDOC=$P(PRM,";"),HB=$P(PRM,";",2) S:$L(CODDOC)&$L(HB) A=$G(@$$^W4GL("KLIN")@(CODDOC,HB)) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
   var lk=Trim(a)
   
   if ( coddoc == "H" && lk.indexOf("+") > -1 )
   {
     lk=ParseTxt(lk,"+",1,1)
     var to="w4lhbvw.jsp?JB="+GetJB()+"&NOM="+hb+"&LKH="+lk+"&OPNWND=1"
     OpenWindow(to)
     return
   }

   if ( coddoc == "TZ" ) coddoc="HBZ"
   var to="w4hsbyvw.jsp?JB="+GetJB()+"&NOM="+hb+"&LKH="+lk+"&VD="+coddoc+"&OPNWND=1"
   OpenWindow(to)
   return
 }
}

function Back()
{
  parent.ifrHide('MUST')
}

</script>

</head>

<body>

 <m:exec expr='D ^W4HBMSLI($G(%ARG("CODDOC")))' />

</body>
</m:session>
</html>


















































































































































































