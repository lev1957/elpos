<html>
<!--  ----------- w4bo.jsp ------------- -->      
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>Back office</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG K:$G(%ARG("NEW")) JB,%ARG("JB")' />
<m:if expr='+$G(JB)=0' >
 <m:setSessionId expr='$$^%W1SsID("W4BO")' />
</m:if>
<m:exec expr='D INIT^W4BO' /> 

<style>
td { 
 font-size:<m:out expr='$$^W3FSZ(11)' />;
}

img {
 width:<m:out expr='$$^W4KF(16)'/>px;
 height:<m:out expr='$$^W4KF(16)'/>px;
}
</style>

<script>

<%@ include file="w1procg.jsp" %>

function CSRStatus()
{
 var hrf=self.location.href 
 PutHrf("HREFSH",hrf)
 self.location.replace("w4hzgsh.jsp?JB="+GetJB()+"&MLZR=<m:out expr='$G(@$$^W4PRM@("PSW"))' />&NEW=1")
 
}

function CloseDay()
{
 var hrfm=self.location.href 
 //PutHrf("HRFM",hrfm)
 setCookie("CLSDY"+GetJB(),escape(hrfm),2)
 self.location.replace("w4clsd.jsp?JB="+GetJB()+"&FIRST=1")
}

function CopyZReport()
{
 var hrfm=self.location.href 
 PutHrf("HRFM",hrfm)
 self.location.replace("w4copyz.jsp?JB="+GetJB()+"&FIRST=1")
}

function GapZReport()
{
 var hrfm=self.location.href 
 PutHrf("HRFM",hrfm)
 self.location.replace("w4gapz.jsp?JB="+GetJB()+"&FIRST=1")
}

function SendZMail()
{
 var hrfm=self.location.href 
 PutHrf("HRFM",hrfm)
 self.location.replace("w4mailz.jsp?JB="+GetJB()+"&FIRST=1")
}

function ShowCSRFilm()
{
 var hrfm=self.location.href 
 PutHrf("HRFM",hrfm)
 self.location.replace("w4serkup.jsp?JB="+GetJB()+"&FIRST=1")
}

function ShowOrder()
{
 PutHrf("HREFLS-S",HrefWithoutFirst(self))
 self.location.replace("w4fndhzm.jsp?JB="+GetJB()+"&FIRST=1")
}

function FindingDocuments()
{
 PutHrf("REFBACK",HrefWithoutFirst(self))
 self.location.replace("w4repscr.jsp?JB="+GetJB()+"&REPN=W4HIPUS&FIRST=1")
}

function PswLvl(lvl,proc)
{
  var lvlbo='<m:out expr='$G(@$$^W4GL("W4OPT")@("BO",0,"PSWLVL"))' />'
  if ( !isNaN(lvl)  )
  {
   if ( !(+lvl > +lvlbo) )
   {
     if ( proc == "" ) return
     if ( proc.indexOf("(") == -1 ) return
     eval(proc)
     return
   }
  }

  setCookie("LVLPROC"+GetJB(),proc,1)
  ShowPsw(lvl)
}

function ShowPsw(lvl)
{
 if ( typeof lvl == 'undefined' ) lvl='2'
 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL="+lvl
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="35%"
 fr.style.width="30%"
 fr.style.height="<m:out expr='$$^W4KF(520)' />px"
 fr.style.top="<m:out expr='$$^W4KF(120)'/>px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function PswOk()
{
 var proc=getCookie("LVLPROC"+GetJB())
 if ( proc == null || proc == undefined ) return
 setCookie("LVLPROC"+GetJB(),"",0)
 if ( proc == "" ) return
 if ( proc.indexOf("(") == -1 ) return

 eval(proc) 
}

function OrderPlace()
{
 var hrfm=self.location.href 
 PutHrf("HRFM",hrfm)
 self.location.replace("w4ordplc.jsp?JB="+GetJB()+"&FIRST=1")
}

function OptClick(opt)
{
 var ifr=GetId("ifr")
 
 if (ifr !== undefined && ifr !== null )
  { if (ifr.style.visibility == 'visible' ) return ;}

}

function FindAll()
{
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&FINDALL")
  hrf=hrf+"&FINDALL="+ClrVl("findtxt")
  self.location.replace(hrf)
}
 
function Exit()
{
 <m:if expr='$G(%ARG("BO1"))!$$GETP^%W1PRM("BO1")' >
  self.close()
  return 
 </m:if>

 <m:if expr='+$$PRSNLSET^%W1WEBMN'>
  self.location.replace("w4service.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&PRSNLSET=0")
  return
 </m:if>

 /*
 var prm="w4bo.Exit"
 var a=<m:serverExec expr='W +$$GETP^%W1PRM("FINDALL") D KILL^%W1PRM("FINDALL")' varName='PRM' varValue='prm' />
 if ( a == '1' )
 {
   var hrf=self.location.href
   hrf=HrefWithoutPrmS(hrf,"&FINDALL")
   self.location.replace(hrf)
   return
 */
 }

 if ( BackHref("HREFMAIN") ) return ;

 <m:if expr='+$$PRSNLSET^%W1WEBMN=0'>
  self.location.replace("w4main.jsp?MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&NEW=1")
  return
 </m:if>

}

function QueriesAndReports()
{
 self.location.replace("w4reports.jsp?JB="+GetJB()+"&FIRST=1")
}

function Diagramms()
{
 var hrfm=self.location.href 
 PutHrf("HRFM",hrfm)

 self.location.replace("w4graph.jsp?JB="+GetJB()+"&FIRST=1")
}

function Items()
{
 self.location.replace("w4mitems.jsp?JB="+GetJB()+"&FIRST=1")
}

function Customers()
{
 self.location.replace("w4cust.jsp?JB="+GetJB()+"&FIRST=1")
}

function SupplSystem()
{
 self.location.replace("w4suppl.jsp?JB="+GetJB()+"&FIRST=1&OPENMENU=ALL")
}

function CheckSystem()
{
 self.location.replace("w4checks.jsp?JB="+GetJB()+"&FIRST=1")
}

function WorkersClockSystem()
{
 var hrfm=self.location.href 
 PutHrf("HRFM",hrfm)
 self.location.replace("w4shaon.jsp?JB="+GetJB()+"&FIRST=1")
}

function Tables()
{
 self.location.replace("w4tables.jsp?JB="+GetJB()+"&FIRST=1")
}

function Send2Shva()
{
 var hrf=HrefWithoutFirst(self)
 PutHrf("HRFB",hrf)
 self.location.replace("w4crtrm.jsp?JB="+GetJB()+"&FIRST=1&ASKCOPY=1")
}

function ShvaReports()
{
 self.location.replace("w4shv.jsp?JB="+GetJB()+"&FIRST=1")
}

function Memshakim()
{
 PutHrf("HRFB-S",HrefWithoutFirst(self))
 self.location.replace("w4memshakim.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(MSD)' />&FIRST=1")
}

function ServiceProgramms()
{
 self.location.replace("w4service.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(MSD)' />&FIRST=1")
}

function DatabaseSaving()
{
 self.location.replace("w4backupn.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(MSD)' />&FIRST=1")
}

function OnLoad()
{
 IfrUrClear()

 <%@ include file="w4prsmndo.jsp" %>

 //alert("mainsite="+MainSite())
 //alert("JB="+GetJB())
 hrf=HrefWithoutFirst(self) 
 PutHrf("HREFBO",hrf)
}

function ItemsTable()
{
 PutHrf("HRFB2M-S",HrefWithoutFirst(self))
 var nopic='<m:out expr='+$G(@$$^W4PRM@("PICIT"))=0' />'
 var to="w3prted.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&NOPICTURES="+nopic+"&CSR=1"
 self.location.replace(to)
}

function ManyReport()
{
 PutHrf("HRFB-S",HrefWithoutFirst(self))
 self.location.replace("w4manyrep.jsp?JB="+GetJB()+"&FIRST=1")
}

function ZReport()
{
 PutHrf("HRFB-S",HrefWithoutFirst(self))
 self.location.replace("w4zrep.jsp?JB="+GetJB()+"&FIRST=1")
}

function PayReport()
{
 PutHrf("REPBACK-S",HrefWithoutFirst(self))
 var to="w4rep.jsp?JB="+GetJB()+"&REPN=W4DPAY&PROG=W4DPAY&FIRST=1"

 <m:if expr='$$SUPER^W3PRM'>
 to="w4rep.jsp?JB="+GetJB()+"&REPN=W4DPAYK&PROG=W4DPAYK&FIRST=1"
 </m:if>

 self.location.replace(to)
}

function ItemsSaleReport()
{
 var hrfm=self.location.href
 PutHrf("REFBACK",hrfm)
 var to="w4repscr.jsp?JB=445&REPN=W4DITEMS&FIRST=1"
 self.location.replace(to)
}

function SystemParameters()
{
 PutHrf("HRFSRV",HrefWithoutFirst(self))
 parent.location.replace("w4sysprm.jsp?JB="+GetJB()+"&FIRST=1")
}

</script>

</head>

<body onLoad="OnLoad()" >

<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
<iframe name="cwindow" id="ifr" class="ifr"></iframe>

 <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">
    <m:out expr='$$H2U^%L1FRM($$^W3MSDG(MSD))' /> : 
    <m:out expr='$$^%W1DICT("MAINMENU")' />
   </td>
  </tr> 
 </table>
 <m:exec expr='D ^%W1WEBMN("BO")' />
</m:session>

</body> 
</html>


















































































