<html>
<!-- -------------------- w4lhbchc.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<style>
td { 
<m:if expr='$$^%W1DIR="LTR"'> 
 padding-left:5px
</m:if>

<m:if expr='$$^%W1DIR="RTL"'> 
 padding-right:5px
</m:if>
}
</style>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4procl.jsp" %>

<m:exec expr='D FORMAT^%W1JS,PARSE^%W1JS' />

function Sign(el,i)
{
 Sum()
 if (!el.checked )
  {
   GetId("SignAll").checked=false
  }
 
 var doc=GetId("TblOrd").rows[i].cells[0].innerHTML
 doc=Trim(doc)
 //alert("doc="+doc)
 var a
 if ( el.checked ) { a='1' } 
 else { a='0' }

 var prm="w4lhbchc.Sign;"+doc+";"+a
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D CRVRM^W4LHBCHC(PRM) W 1' varName='PRM' varValue='prm' />
}

function Sum()
{
 var tbl=GetId("TblOrd");
 var chkid,i;
 var chk;
 var prm="",sum=0;
 var it=0
 var vl

 for ( i=1; i <tbl.rows.length ; i++ )
 {
   chkid="chk"+i
   chk=GetId(chkid)

   if (chk !== null && chk !== undefined )
    {
      if (chk.checked ) 
       {
         vl=ClearNum(tbl.rows[i].cells[5].innerHTML)
         //if ( isNaN(vl) ) {alert(" i="+i+" vl="+vl ) }
         sum=+sum+(+vl)
         it=it+1
       } 
    }
  }
  
  //alert("sum="+sum)
  GetId("sum").innerHTML=Format(sum,2)
  GetId("it").innerHTML='<m:out expr='$$^%W1DICT("TOTALORDERS")' /> : <span style="color:black;font-size:<m:out expr='$$^W3FSZ(12)'/>" > '+it+'</span>'

}

function SignAll(how)
{
 var tbl=GetId("TblOrd");
 var chkid,i;
 var chk;
 var prm=""
 if ( typeof how == 'undefined' ) { how=true }

 for ( i=1; i <tbl.rows.length ; i++ )
 {
   chkid="chk"+i
   chk=GetId(chkid)
   //alert(chkid)
   if (chk !== null && chk !== undefined )
    {
      chk.checked = how
    }
  }

  var func='0'
  if (how) func=1
  var prm="w4lhbchc.SignAll;"+GetVl("TZ")+";"+func
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D CRALL^W4LHBCHC(PRM) W 1' varName='PRM' varValue='prm' />

  Sum()

}

function SignOrDeleteAll(el)
{
 //alert("SDA:"+el.checked)
 SignAll(el.checked)
}

function Back()
{
  BackHref("HRFHB")
} 

function Submit()
{
 var tbl=GetId("TblOrd");
 var chkid,i;
 var prm=GetVl("TZ")+";"

 var sum=GetId("sum").innerText
 sum=sum.trim()
 if (isNaN(sum) || sum =="" ) sum=0

 if (sum == 0 )
  {
    MsgA("ACCOUNTSUMMUSTBENOTZERO")
    return
  } 
  //alert("prm="+prm)

  var ahmam=<m:out expr='+$G(@$$^W4PRM@("MAM"))' />
  var prm="w4lhbnew.Submit;"+Format(sum*100/(100+ahmam),2)
  var oldtoken=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$OLD^W4HBMSTK(PRM)' varName='PRM' varValue='prm' />
  if ( oldtoken == '1' ) 
  {
   MsgA("UPDATETOKENPLEASE")
   <m:if expr='+$$TKNOMUST^W4PRM=0'>
    return
   </m:if>
  }

  var prm="w4lhbchc.Submit-2;"+sum

  var ustzopr=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D KILL^%W1PRM("TZOPR") W $$USTZOPR^W4HBMAS(PRM)' varName='PRM' varValue='prm' />
  ustzopr=Trim(ustzopr)
  var tzopr=""

  if ( ustzopr == "1" )
  {
   var res=false
   var errtz="0"
   var tzopr="<m:out expr='$$OPRTRTZ^W4HSBGET' />"

   prm="w4lhbchc.Submit-2.5;"+tzopr
   if ( tzopr.length > 6 )
   {
    errtz=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4TZ(PRM)' varName='PRM' varValue='prm' />
   }

   while ( errtz == "0" )
   {
    tzopr=prompt(Txt4Msg("OPRTRTZ"))
    prm="w4lhbchc.Submit-3;"+tzopr
    errtz=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$^W4TZ(PRM) D:A PUT^%W1PRM("TZOPR",PRM) W A' varName='PRM' varValue='prm' />
    errtz=Trim(errtz)
    if ( tzopr == "" ) errtz="0"
    if ( errtz == '0' ) 
    {
     MsgA("TZWRONG")
    } 
   }
  }

  if ( tzopr.length > 6 )
  {
    prm="w4lhbchc.Submit-4;"+tzopr
    var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETOPRTRTZ^W4LKHPRM(PRM) W 1' varName='PRM' varValue='prm' />
  }

  var to="w4lhbnew.jsp?JB="+GetJB()+"&LKH=<m:out expr='$G(%ARG("LKH"))' />"
  to=to+"&DAT=<m:out expr='$G(%ARG("DAT"))' />"
  
  //alert("to="+to)
  self.location.replace(to)
}


function OnLoad()
{
 <m:if expr='$G(%ARG("FIRST"))' >
  SignAll(true)
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$MYNAME^W4KOTHSB)' /></span>

   </td>
  </tr>
  </table>

  <m:exec expr='D ^W4LHBCHC' />
  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































