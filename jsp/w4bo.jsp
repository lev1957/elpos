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

img {
 width:<m:out expr='$$^W4KF(16)'/>px;
 height:<m:out expr='$$^W4KF(16)'/>px;
}
</style>

<%@ include file="w3dhtml.jsp" %>
<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w3calc.jsp" %>

function OnClickPrsnlMenu(i,fl,proc)
{
 var hrf=HrefWithoutFirst(self)
 var prm=i
 var a=<m:serverExec expr='D PUT^%W1PRM("PRSNLMENU",1),PUT^%W1PRM("PRSNLCUR",PRM) W 1' varName='PRM' varValue='prm' />
 var to=fl+"?JB="+GetJB()+"&PRSNLPROC="+proc
 //alert("to="+to)
 self.location.replace(to)
}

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
 fr.style.width="<m:out expr='$$^W4KF(320,"1!")' />px"
 fr.style.height="<m:out expr='$$^W4KF(580,"1!")' />px"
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

function CreatePrsnlArea()
{
 var hrfm=self.location.href 
 PutHrf("HRFSRV",hrfm)
 var to="w4bo.jsp?JB="+GetJB()+"&FIRST=1&PRSNLSET=1"
 self.location.replace(to)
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
 var prm="w4bo.FindAll;"+ClrVl("findtxt")
 //alert("w4bo.FindAll.prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PREPFINDALL^%W1WEBMN(PRM)' varName='PRM' varValue='prm' />
 var to="w4prsmnu.jsp?JB="+GetJB()+"&FIRST=1"
 self.location.replace(to)
}
 
function Exit()
{
 <m:if expr='$G(%ARG("BO1"))!$$GETP^%W1PRM("BO1")' >
  self.close()
  return 
 </m:if>

 <m:if expr='+$$PRSNLSET^%W1WEBMN'>
  var prm=""
  var a=<m:serverExec expr='D PUT^%W1PRM("PRSNLSET",0) W 1' varName='PRM' varValue='prm' />
  if ( BackHref("HRFSRV") ) return
  self.location.replace("w4service.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&PRSNLSET=0")
  return
 </m:if>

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
 var hrf=HrefWithoutFirst(self)
 PutHrf("HRFS",hrf)
 self.location.replace("w4shv.jsp?JB="+GetJB()+"&FIRST=1")
}

function ShvaSiteReports()
{
 var to="https://reports.pelecard.biz/Account/Login?ReturnUrl=%2f%d7%90%d7%99%d7%aa%d7%95%d7%a8-%d7%a2%d7%a1%d7%a7%d7%90%d7%95%d7%aa"
 OpenWindow(to)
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

function Protocols()
{
 PutHrf("HRFB-S",HrefWithoutFirst(self))
 self.location.replace("w4prot.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(MSD)' />&FIRST=1")
}

function SideRstgProt()
{
  PutHrf("HRFB-S",HrefWithoutFirst(self))
  var to="w4rstgprtcl.jsp?JB="+GetJB()+"&FIRST=1"
  self.location.replace(to)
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
 //alert("JB="+GetJB()+" Tablet="+TabletValue())

 hrf=HrefWithoutFirst(self) 
 PutHrf("HREFBO",hrf)

 <m:if expr='$$USPRSNL^W4BO'>
  PersonalArea()
  return
 </m:if>
 SetScrollY("MENUBO")
}

function OnUnload()
{
}

</script>

</head>

<body onLoad="OnLoad()" onUnload="OnUnload()" >

<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
<iframe name="cwindow" id="ifr" class="ifr"></iframe>

 <div align="center" id="divwork" style="position:absolute;top=0;visibility:hidden">
  <input type="text" id="work" size="<m:out expr='$$^W4WORKSZ' />">
 </div>

 <m:exec expr='D ^%W1HD("MAINMENU")'/>

 <m:exec expr='D ^%W1WEBMN("BO")' />
</m:session>

</body> 
</html>


















































































