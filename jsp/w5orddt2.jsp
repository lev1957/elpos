
<html>
<!-- -------------------- w5orddt2.jsp --------------->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<title>Delivery Order</title>
<m:exec expr='N W3CSS D ^%W1ARG,^W3CSS S %ARG("LKH")=$$GETP^%W1PRM("CODE") D PUT^%W1PRM("W5ORDDT","W5ORDDT2")' />

<style>

 body {
      <m:out expr='$$BGBDSMALL^W3CSM(1)' />
      }

table#orddt2 input {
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

<m:exec expr="D ^W3VLDHD" />


<m:exec expr="D READONLY^%W1JS,FORMAT^%W1JS" />

function ClickDate(sh)
{
  sh=sh+""
  var dtparent=document.getElementById("DAT")
  var dtv=<m:serverExec expr='N A S A=$$^%L1DC($P($G(^[$$^W3MAIN]TMPCLN(JB,SH)),"~"),1) S:+A=0 A="NOK" W A' varName='SH' varValue='sh' />
  if (dtv=="NOK") {dtv="";}
  dtparent.value=dtv
  document.getElementById("clnd").style.visibility="hidden"
  ChangeDat("<m:out expr='$$GET^%W1PRM("CODE")' />")
}

function ChangeDat(code)
{
 //alert("CD")
 if ( code == undefined || code == null ) return
 if ( code == "" ) return
 if ( code.length < 4 ) return

 var dat=document.getElementById("DAT")
 if (dat===null || dat=== undefined) return
 var datv=dat.value
 //alert("datv="+datv)
 var td=<m:serverExec expr='N A S A=$$FILLTM^W3ORDDET(PRM) S:A="" A="NOK" W A' varName="PRM" varValue="datv" />
 if (td=="NOK") { td=""; }
 //alert("td="+td)
 var tdtm=document.getElementById("SHAATD")
 tdtm.innerHTML=td

 NoChangeCd()

 //if (!ValidateHD()) return false;

 CallTfr(code)
 LoadBt()
}

function ToDay()
{
 var dat=document.getElementById("DAT").value
 var a=<m:serverExec expr='W $$TODAY^W3ORDHD(DAT)' varName='DAT' varValue='dat' />
 if (+a===0) return false;
 return true;
}

function Back2Prev()
{
 CallTfr(Code())

 var to='w5orddt1.jsp?JB='+GetJB()
 //alert(to)
 self.location.replace(to)
}

var b=-1; c=null;

var shd=0

function DmshVl()
{
 var vl= +GetVl("DMSH")
 //alert("DmshVl.vl="+vl)
 return vl
}

function TerminateOrd(jb)
{
 var code=Code()

 var prm=ClrVl("CITY")+"^"+ClrVl("STREET")+"^"+ClrVl("HOME")
 prm=prm+"^"+ClrVl("FLOOR")
 //alert("TerminateOrd.prm="+prm)
 var a=<m:serverExec expr='W $$VLD^W5ORDDT2(PRM)' varName='PRM' varValue='prm' />

 if ( a !== "OK" )
 {
   var cder=ParseTxt(a,"^",1,1)
   var fldprm=ParseTxt(a,"^",2,2)
   var fld=ParseTxt(a,"^",3,3)

   Msg(cder,fldprm)

   var rkv=GetId(fld)

   if ( rkv !== null && rkv !== undefined )
   {
    rkv.focus()
   }
   return
 }

 if ( shd == 0 )
 { 
  var prm="w5orddt2.TerminateOrd;"
  var sum=<m:serverExec expr='W $J($$TOTORD^W4GETSUM(JB),2,2)' varName='PRM' varValue='prm' />
 
  var dms=Dms(sum)
  <m:if expr='+$$POLYGON^W4PRM=0'>
   GetId("DMSH").value=dms
  </m:if>
 }

 if ( +DmshVl() == 0 )
 {
 <m:if expr='$$POLYGON^W4PRM'>
  if ( +DmshVl() == 0 )
  {
    setTimeout(DmshVl(),1000)
    shd=shd+1
    if ( shd<3 )  return
  }
 </m:if>
 }

 var svlk=true

 if ( FldWasChanged() &  GetVl("taw") !=='1' )
 {
  KillChangeFld()

  var a=<m:serverExec expr='S:$G(CODE)="" CODE=" " W $D(^[$$^W3MAIN]LKH(CODE))' varName='CODE' varValue='code' />
  //alert("a="+a)
  if (+a > 10)
  {
   svlk=confirm(Txt4Msg("SAVECUSTDETAILS"))
  } 
 }

 CallTfr(code,svlk)
  
 var jb1=jb+""
 var bdkdt=<m:serverExec expr='W $$^W3BDKDTM' varName="JB" varValue="jb1"/>

 if (+bdkdt<-10 && +bdkdt !==-13) {Msg("INVALIDTIME","");hrfocus();return;} 
 if (+bdkdt==-13) {Msg("INVALIDDATE","");hrfocus();return;} 

 var to=PayPage()+'?JB='+jb

 <m:if expr='$$J5^W4PRM'>
  to=to+"&J5=1"
 </m:if>

 var wn=self.location.replace(to)
}

function BodyLoad()
{
 KillChangeFld()

 setCookie("CHANGECD"+GetJB(),'0',1)

 LoadBt()

 if (GetVl("CITY") == "TAKEAWAY" )
  {
    ChangeCity()
  }

}

function ChangeStreet()
{
   var street=Street()
   var city=City()

   //alert("w3orddet.ChangeStreet.street="+street+"  city="+city)

   <m:if expr='+$$POLYGON^W4PRM=0&$D(^[$$^W3MAIN]P1STREET)'>
   if ( street !== "" && city !== "" )
   {
     var prm='w3orddet.ChangeStreet;'+ClrRkv(city)+';'+ClrRkv(street)
     //alert("ChangeStreet.prm="+prm) 
     var exst=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$EXSTREET^W3SP(PRM)' varName='PRM' varValue='prm' />
     exst=Trim(exst)
     //alert("exst="+exst)
     var err=getCookie("ERRDET"+GetJB())
     if ( err == 'STREETNOTFOUND' ) setCookie("ERRDET"+GetJB(),"",0)
     if ( exst == '0' ) 
     {
       var res=confirm(Txt4Msg("SBMSTREETNOTFOUND"))
       if ( !res )
       {
         FocSelID("STREET")
         setCookie("ERRDET"+GetJB(),"STREETNOTFOUND",1) 
         return 
       }
       
     }
   }  // -- street !=="" & city !==""
  </m:if> // POLYGON=0

 LoadBt('1')  // --> Change Dms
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

<body onLoad="BodyLoad()" onUnload="OnUnload()" >

<m:if expr='$$POLYGON^W4PRM'>
 <%@ include file="w4mapdet.jsp" %>
</m:if>

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

<m:exec expr='D ^W5ORDDT2("IN")' />

</m:session>
</body>
</html>













































































































































