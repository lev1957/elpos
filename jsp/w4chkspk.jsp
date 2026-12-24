<html>
<!-- -------------------- w4chkspk.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG I $G(%ARG("FIRST")) D KILL^%W1PRM("CASHCUR")' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4CASH")' />
</m:if>
<m:exec expr='D ^W3CSS' />

<head>
<script>
<%@ include file="w1proc.jsp" %>
<%@ include file="w4procl.jsp" %>

<m:exec expr="D FORMAT^%W1JS" />

function Submit()
{
 //self.document.writeln("WAIT...")
 var to="w4chkspk.jsp?JB="+GetJB()+"&MEDAT="+Dat("MEDAT")+"&ADDAT="+Dat("ADDAT")
 var to=to+"&MESHUM="+GetVl("meshum")+"&ADSHUM="+GetVl("adshum")
 self.location.replace(to)
}

function OnClickTr(sh,org,nom) 
{
 var prm="w4cashrep.OnclickTr-c;"+sh
 var c=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("CASHCUR",PRM) W 1' varName='PRM' varValue='prm' />

 SaveScrollY(self,"SCRY")
 PutHrf("HRFHBPY",HrefWithoutFirst(self))
 var to="w4sppy.jsp?JB="+GetJB()+"&NOM="+nom+"&VIEWONLY=1"
 //alert("to="+to)
 self.location.replace(to)
 return;
}

function Show()
{
  var i
  var checks=document.getElementsByName("checks")
  //alert("checks.length="+checks.length+" checks[0].checked="+checks[0].checked)
  for ( i=0 ; i< checks.length ; i++ )
  {
    if ( checks[i].checked ) { ClickPadKind(i) ; return }
  } 
}

function ClickPadKind(nom)
{
  //alert("nom="+nom)
  var hrf=HrefWithoutFirst(self)
  hrf=HrefWithoutPrmS(hrf,"&CHECKS")
  hrf=HrefWithoutPrmS(hrf,"&MESHUM")
  hrf=HrefWithoutPrmS(hrf,"&ADSHUM")
  hrf=hrf+"&CHECKS="+nom+"&MESHUM="+GetVl("meshum")+"&ADSHUM="+GetVl("adshum")
  self.location.replace(hrf)
}

function ClickPad(nom,chk)
{
  var vl=GetVl("padsgn"+nom+"_"+chk)
  //alert(" vl="+vl) 
  var sum=GetVl("sum"+nom+"_"+chk)

  if ( vl == '1' )
  {
    GetId("pad"+nom+"_"+chk).value=sum
    GetId("pad"+nom+"_"+chk).style.color="brown"
    GetId("itra"+nom+"_"+chk).value=0
    GetId("itra"+nom+"_"+chk).style.color="brown"
    GetId("totpd").value=Format(+GetVl("totpd")+(+sum),2)
    GetId("itra").value=Format(+GetVl("itra")-sum,2)
    GetId("paddat"+nom+"_"+chk+"IDdd").style.backgroundColor="yellow"
    GetId("paddat"+nom+"_"+chk+"IDdd").focus()
  }
  else
  {
    GetId("pad"+nom+"_"+chk).value=0
    GetId("pad"+nom+"_"+chk).style.color="brown"
    GetId("itra"+nom+"_"+chk).value=sum
    GetId("itra"+nom+"_"+chk).style.color="brown"
    GetId("paddat"+nom+"_"+chk+"IDdd").value=""
    GetId("totpd").value=Format(+GetVl("totpd")-(+sum),2)
    GetId("itra").value=Format(+GetVl("itra")+(+sum),2)
  }
}

function Print()
{
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&PRINT")+"&PRINT=1"
 self.location.replace(hrf)
}

function Sbm()
{
  var a,i,nom,chk,sgn,prm,pad,paddat,el
  var tbl=GetId("TblChk")
  //alert("Sbm")
  for ( i = 1 ; i < tbl.rows.length ; i++  )
  {
    el=tbl.rows[i].cells[6]
    if ( el == null || el == undefined ) continue ;

    nom=ClearNum(tbl.rows[i].cells[2].innerHTML)
    chk=Clear(tbl.rows[i].cells[4].innerHTML)
    chk=chk.replace(/\&nbsp;/g,"")
    pad=GetVl("pad"+nom+"_"+chk)
    paddat=GetVl("paddat"+nom+"_"+chk+":D")

    sgn=GetId("padsgn"+nom+"_"+chk)
    //alert("nom="+nom+"  chk="+chk+" pad="+pad+" paddat="+paddat+" sgn="+sgn) 
    if ( sgn !== null && sgn !== undefined )
    {
      prm="w4chkspk.Submit;"+nom+";"+chk+";"+pad+";"+paddat
      a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SAVE^W4CHKSPK(PRM) W 1' varName='PRM' varValue='prm' /> 
    }
  } 

  MsgI("DONE")
}

function Back()
{
 BackHref("HRFB")
}

function OnLoad()
{
 <m:if expr='$G(%ARG("PRINT"))'>
  ChangeFontSize(-1)
  self.print()
  Back()
  return
 </m:if>

 SetScrollY("SCRY")
}

</script>
</head>
<body onLoad="OnLoad()" >
 <div align="center">
  <m:exec expr='D ^%W1HD("CHKSPKREPORT")'/>
 </div>

 <m:exec expr='D ^W4CHKSPK' />
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</body>
</m:session>
</html>


















































































































































































