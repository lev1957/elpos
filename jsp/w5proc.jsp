
<%@ include file="w5proc1.jsp" %>

function RefreshColor(cd)
{
 var prm="w5proc.RefreshColor;"
 var old=<m:serverExec expr='N A S A=$$CUR^W5HZPRT S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 //alert("old="+old+" cd="+cd )
 if ( old !== "<PUSTO>" )
 {
  RestColor(old)
 }
 NewColor(cd)
}

function SaveVrm(cd)
{
 RefreshColor(cd)

 var qn=GetVl("qn"+cd)
 var prc=GetNumHTML("prc"+cd)
 var cmnt=GetVl("cmnt"+cd)
 var txt=cd+";"+qn+";"+ClWeb(cmnt)
 var prm="w5hzprt.SaveVrm;"+txt
 var a=<m:serverExec expr='S TXT=$$CNWEB^%L1FRM(TXT) D SVVRM^W5HZPRT(TXT) W 1' varName='TXT' varValue='txt' />
}

function SaveItem(cd)
{
 var prm="w5hzprt.SaveItem;"+cd
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SVPRT^W5HZPRT(PRM) W 1' varName='PRM' varValue='prm' />
}

function Ezat(cd)
{
 var prm="w5hzprt.Ezat;"+cd
 var ezat=<m:serverExec expr='N CD S CD=$$^W4PRMSRV(PRM) W $$^W4EZAT(CD)' varName='PRM' varValue='prm' />
 if (ezat == 1) return true
 return false
}

function Tsf(cd)
{
 <m:if expr='$$^W6&($G(@$$^W4PRM@("W6NOADD")))'>
   return false
  </m:if>

  var prm="w5hzprt.Tsf;"+cd
  var tsf=<m:serverExec expr='N CD S CD=$$^W4PRMSRV(PRM) W $$TSF^W4HZPRTN(CD)' varName='PRM' varValue='prm' />
  if (+tsf > 0 || Ezat(cd) ) return true
  return false
}

function ShowSmallOrd(win)
{
 if ( win == undefined || win == null ) { win= parent }
 var to="w3hzord.jsp?JB="+GetJB()+"&W6=<m:out expr='$$^W6ARG' />"
 win.location.replace(to)
}

function MsgClose()
{
  var ifr=GetId("ifrmsg")
  ifr.style.visibility="hidden"
  return true
}

function Back2Groups()
{
 var to="w5hztfr.jsp?JB="+GetJB()
 self.location.replace(to)
}

function Back2Items()
{
 var to="w5mnp.jsp?JB="+GetJB()+"&CDKV=<m:out expr='$$GET^%W1PRM("CDKV")' />"
 self.location.replace(to)
}

function Back2MnP()
{
 var prm="w5proc.Back2MnP;"
 var tsf=<m:serverExec expr='K @$$^W4MAIN("VRM")@("CUR") W 1' varName='PRM' varValue='prm' />
 Back2Items()
}

function RestColor(old)
{
 var tbid=GetId("TblPrt"+old)
 if ( tbid !== null && tbid !== undefined )
 {
 tbid.style.backgroundColor="white"
 }
}

function NewColor(cd)
{
 var tbid=GetId("TblPrt"+cd)
 if ( tbid !== null && tbid !== undefined )
 {
  tbid.style.backgroundColor="<m:out expr='$$CURCOLOR^W3CSM' />"
 }
}

function GetNomId(elid)
{
 var k,nomid,smb
 nomid=""
 for ( k=elid.length-1 ; k>-1 ; k-- )
 {
  smb= elid.substr(k,1)
  if ( isNaN(smb) ) { return nomid }
  nomid=smb+nomid
 }
 return nomid 
}

function Back2Rest()
{
 <m:if expr='$$ONEMSD^W5MSD' >
  BackHref("HRFOP")
  return
 </m:if>

 var to="w5msd.jsp"
 var msd=getCookie("LBMSD")
 var msdr="<m:out expr='$$GET^%W1PRM("MSDR")' />"
 if ( msdr !=="" && msdr.indexOf("UNDEF") <0 )
 { to=to+"?MSDR="+msdr }

 if (msd !== "" ) { to=to+"#L"+msd ; setCookie("LBMSD","",0) }
 
 self.location.replace(to)
}


