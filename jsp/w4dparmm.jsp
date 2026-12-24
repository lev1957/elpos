<html>
<!-- -------------------- w4dparmm.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4BO")' />
</m:if>
<m:exec expr='S EEFROM="W4BO" D ^W3CSS' /> 
<style>
table { font-size:8pt }
</style>
<script>

<%@ include file="w1proc.jsp" %>

function ShowReport()
{
 var to="w4dparmm.jsp?JB="+GetJB()+"&YYYYMM="+GetVl("yyyy")+GetVl("mm")+"&GROUP="+GetVl("group")+"&WIDTH0=1700&WIDTH=1700"
 self.location.replace(to)
}

var oldel
var oldcolor

function CurrentLine(el,par,medt,addt)
{
  if ( oldel !== null && oldel !== undefined )
  { 
   oldel.style.backgroundColor=oldcolor
  }
 oldcolor= el.style.backgroundColor
 el.style.backgroundColor="yellow" // lightyellow"
 oldel=el

 var to="w4dparmm1.jsp?JB="+GetJB()+"&PAR="+par+"&MEDT="+medt+"&ADDT="+addt+"&DAYS=<m:out expr='$G(%ARG("DAYS"))' />"
 CallIfr(to,"ifr",self,10,"30%","90%",GetScrollX()+300,40)
}

function ChangeKind()
{
 var el=document.getElementsByName("kind")
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&GROUP")
 hrf=HrefWithoutPrmS(hrf,"&PRSUM")
 hrf=HrefWithoutPrmS(hrf,"&DAYS")
 hrf=HrefWithoutPrmS(hrf,"&WIDTH")
 hrf=HrefWithoutPrmS(hrf,"&MEDAY")
 hrf=HrefWithoutPrmS(hrf,"&ADDAY")
 hrf=HrefWithoutPrmS(hrf,"&DIF")
 
 hrf=hrf+"&GROUP="+GetVl("group")
 hrf=hrf+"&PRSUM="+GetVl("persum")

 var days=""
 var k=0
 var zn=0
 for ( i=1 ; i<8 ; i++ )
 { 
  zn=GetVl("day"+i)
  days=days+zn
  if ( zn == '1' ) k=k+1
 }

 hrf=hrf+"&DAYS="+days
 hrf=hrf+"&MEDAY="+GetVl("meday")
 hrf=hrf+"&ADDAY="+GetVl("adday")

 var wd=<m:out expr='+$G(%ARG("WIDTH0"))' />

 var dif=GetVl("adday")-GetVl("meday")+1
 if ( k>0 ) wd=Math.round(wd*k/7)
 //alert("dif="+dif )
 if ( dif>0 ) wd=Math.round(wd*dif/30)
 
 if ( wd > ( InnerWidth(self)-80)  )
 {
  hrf=hrf+"&WIDTH="+(+wd+80)
 }

 //alert("hrf="+hrf)
 self.location.replace(hrf)
}

function Print()
{
 GetId("tdshow").innerHTML=""
 GetId("tdprint").innerHTML=""
 GetId("tdback").innerHTML=""
 GetId("excel").innerHTML=""
 
 self.print()
 setTimeout("Back()",7000)
}

function Back()
{
 BackHref("REPBACK")
} 

function ChnShowColor()
{
 var show=GetId("show")
 show.style.backgroundColor="red"
 show.style.color="yellow"
 show.style.fontWeight="bold"
}

function OnLoad()
{
 scrollTo(1700,0)

 InputClickListener("show",GetId("TblPrm"),"ChnShowColor()")
}

function OnUnload()
{
 /*
  var prm="w4dparmm1.OnUnload"
  var a=<m:serverExec expr='K @$$^W4MAIN("VRM") W 1' varName='PRM' varValue='prm' />
 */
}

</script>
</head>

<body onLoad="OnLoad()" onUnload="OnUnload()" align="center"
 <m:if expr='$G(%ARG("WIDTH"))' >
  style="overflow-x:auto;width:<m:out expr='$G(%ARG("WIDTH"))' />"
 </m:if>
>
<div align="center">
 <m:exec expr='D ^%W1HD("MMITEMSREPORT")' />

 <m:if expr='$G(%ARG("WAIT"))' >
  <table style="direction:<m:out expr='$$^%W1DIR' />;font-size:<m:out expr='$$^W3FSZ(14)' />"><tr><td><m:out expr='$$^%W1DICT("WAIT")' /></td></tr></table>
 </m:if>

 <m:if expr='+$G(%ARG("YYYYMM"))=0' >

  <m:if expr='+$G(%ARG("WAIT"))=0' >
   <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="90%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
    <tr>
      <td width="25%"><m:exec expr='D YY^W4DPARMM' /> </td>
      <td width="25%"><m:exec expr='D MM^W4DPARMM' /> </td>
      <td>&nbsp;</td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("short",$$^%W1DICT("SHOWREPORT"),"ShowReport()","color:darkgreen","wh,22,,120")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("back",$$^%W1DICT("BACK"),"Back()","color:red","wh,22,,120")' /></td>
    </tr> 
   </table>
  </m:if>

 </m:if>

 <m:if expr='+$G(%ARG("YYYYMM"))' >
  <m:exec expr='D ^W4DPARMM' />
 </m:if>
</div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































