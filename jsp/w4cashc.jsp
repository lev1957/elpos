<html>
<!-- ----------- w4cashc.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4CASHC")' />
</m:if>
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS D KILL^%W1PRM("HFKD2CSR"),KILL^%W1PRM("VIRTKB") D PUT^%W1PRM("HFKD2CSR",+$G(%ARG("HFKD")))' />

<style>
 .digit {
  font-size:14pt;
 }
 .max {
  font-size:14pt;
  color:red 
 } 
</style>

<script>
<%@ include file="w1proc.jsp" %>
<%@ include file="w4digit.jsp" %>
<%@ include file="w4virtkb.jsp" %>

function OnChangeInp(Id)
{
  //alert("OnChangeInp.Id="+Id)
  var vl=GetVl(Id)
  var el=GetId(Id+"S")
  if ( el !== null && el !== undefined )
  { 
    var shtar=Id.substr(1)
    var sum = parseInt(shtar)*vl ;
    if ( shtar.length >2 && shtar.substr(0,1) == "0" )  sum=(sum*.01).toFixed(2)
    //alert("shtar="+shtar+" vl="+vl+"  sum="+sum)
    el.value=sum
  }

  Total()

}

function OnKeyUp(Id)
{
 var vl=GetVl(Id)
 
 <m:if expr='$G(%ARG("HFKD"))=3'> 
 var max=GetNumHTML("max_"+Id)
 //console.log("Id="+Id+" vl="+vl+" max="+max)
 if ( +vl> +max ) GetId(Id).value="Max"
 </m:if>
}

function Total()
{
  var total=+GetVl("S200S")+(+GetVl("S100S"))+(+GetVl("S50S"))+(+GetVl("S20S"))
  total=total+(+GetVl("M10S"))+(+GetVl("M05S"))+(+GetVl("M02S"))+(+GetVl("M01S"))
  total=total+(+GetVl("M050S"))+(+GetVl("M010S"))
  GetId("TOTAL").value=total
  
  var dif=GetId("dif")
  if ( dif !== null && dif !== undefined )
  {
    var mg=GetNumHTML("CSRTOTAL")
    dif.innerHTML=Format(total-mg,2)
    var stay=GetId("STAYCSR")
    if ( stay !== null && stay !== undefined ) 
    {
      var taked=GetVl("TAKED")
      var added=GetVl("ADDED")
      stay.innerHTML=Format(total-taked+(+added),2)
    } 
  }
}

function Cnc()
{
 Back()
}

function Sbm()
{
 var prm="w4cashc.Sbm;^^"+GetVl("rkvid")
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SBM^W4CASHC(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 /*
 //alert("a="+a)
 if ( a == "0" || a == 200 )
 {
  MsgA("DONE") 
 }

 else { 
  MsgA("ERROR "+a)
 }
*/
 Back()
}

function Submit()
{
 var prm="w4cashc.Submit;<m:out expr='$G(%ARG("HFKD"))'/>~"+ClrVl("WHO")+"^"+ClrVl("COMMENT")+"^"
 prm=prm+GetVl("S200")+"^"+GetVl("S100")+"^"+GetVl("S50")+"^"+GetVl("S20")+"^"
 prm=prm+GetVl("M10")+"^"+GetVl("M05")+"^"+GetVl("M02")+"^"+GetVl("M01")
 prm=prm+"^"+GetNumHTML("SOLD")+"^"+GetNumHTML("CASH0")
 prm=prm+"^"+GetVl("TAKED")+"^"+GetVl("ADDED")
 prm=prm+"^"+GetNumHTML("HZ1")+"^"+GetNumHTML("HZ2")+"^"
 prm=prm+"^"+GetVl("M050")+"^"+GetVl("M010")
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SBM^W4CASHC(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)

 if ( isNaN(a) )
 {
  MsgI(a)
  var el=GetId("WHO")
  if (el) setTimeout('GetId("WHO").focus()',2000)
  return
 }

 if ( a == "0" || a == 200 )
 {
  MsgI("DONE") 
 }

 else { 
  MsgI("ERROR "+a)
 }

 setTimeout('Back()',2000)
}

function Back()
{
  <m:if expr='$G(%ARG("WIN"))="IFR"'>
   parent.ifrHide('MUST')
   return
  </m:if>

  BackHref("HRFC",parent)
  return
}

function Print2CSR(dt,pos,sec)
{
 var prm="w4cash.Print2CSR;"+dt+"^"+pos+"^"+sec
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PRINT^W4CASHC(PRM) W 1' varName='PRM' varValue='prm' />
 MsgI("DONE")
}

function Cycle()
{
  OnChangeInp("S200")
  OnChangeInp("S100")
  OnChangeInp("S50")
  OnChangeInp("S20")
  OnChangeInp("M10")
  OnChangeInp("M05")
  OnChangeInp("M02")
  OnChangeInp("M01")
  OnChangeInp("M050")
  OnChangeInp("M010")

  t=setTimeout("Cycle()",100)
}

var t 
function OnLoad()
{
 <m:if expr='+$G(%ARG("DT"))=0'>
 GetId("WHO").focus()
 Cycle()
 </m:if>
}

function OnUnload()
{
}

</script>

</head>
<body onUnload='OnUnload()' onLoad='OnLoad()' >
<m:exec expr='D ^W4CASHC' />

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</m:session>
</body>
</html>






