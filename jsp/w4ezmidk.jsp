<html>
<head>
<title>Create & update "Tree - Items" table</title>
<!-- ---------------- W4EZMIDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr="D ^%W1ARG" />
<m:if expr="$G(MSD)" >
  <m:exec expr='D PUT^%W1PRM("MSD",$G(%ARG("MSD")))' />
</m:if>

<m:exec expr='D ^W3CSS S MSD=$$GET^%W1PRM("MSD")' />
<script>

<%@ include file="w1tbl.jsp" %>
<%@ include file="w1swapline.jsp" %>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4itcard.jsp" %>

<m:exec expr='D FORMAT^%W1JS' />

function View()
{
 return '<m:out expr='+$G(%ARG("VIEW"))' />'
}

function VwEd()
{
 if ( View() == '2' ) return true
 return false
}

function Edit()
{
 if ( View !== '1' ) return true
 return false 
}

function Refresh()
{
 SetChn()
 var prm="w4ezmidk.Refresh;"+GetMain()
 //alert("prm="+prm)
 var a=<m:serverExec expr="S PRM=$$^W4PRMSRV(PRM) D REFRESH^W4EZMIDK(PRM) W 1" varName="PRM" varValue="prm" />
 MsgA("DONE")
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&NEW")
 hrf=HrefWithoutPrmS(hrf,"&CDMV2EZM")
 hrf=HrefWithoutPrmS(hrf,"&CDMV2PR")

 self.location.replace(hrf)
}

function Vsv(prm)
{
 parent.ShowEzm(GetJB(),prm)
}

function ChangeFrom()
{
  var from=GetVl("from")
  if ( from == "" )
  { 
   GetId("copyfrom").style.color="grey"
   GetId("copyfrom").disabled=true
   GetId("showfrom").style.color="grey"
   GetId("showfrom").disabled=true
  }
  else
  {
   GetId("copyfrom").style.color="black"
   GetId("copyfrom").disabled=false
   GetId("showfrom").style.color="green"
   GetId("showfrom").disabled=false
  } 
}

function ShowFrom()
{
 var from=GetVl("from")
 var to="w3showfrom.jsp?JB="+GetJB()+"&FROM="+from
 CallIfr(to,"ifr",self,10,"280","400","100","120")
}


function CopyFrom()
{
 SetChn()
 var from=GetVl("from")
 Vsv("&COPYFROM="+from)
}

function SwapLineAction(newline)
{
 var oldcrd=getCookie("OLDCRD"+GetJB())
 if ( oldcrd==null || oldcrd == 'undefined' ) return

 prm="w4ezmidk.Action;"+newline+";"+oldcrd
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SWAPN^W4EZMIDK(PRM)' varName='PRM' varValue='prm' />

 a=Trim(a)
 if ( a !=='1')
 {
   //alert("a="+a)
   MsgA("ERROR")
   return false
 }

  SetChn()
  Vsv()

  return true
} 

function CompAlut(cd)
{
 SetChn()
 var Main=GetMain()
 var manot=Manot(Main)
 var prm="w4ezmidk.CompAlut;"+Main+";"+cd+";"+manot+";"+ClearNum(GetVl("qnt"+cd))+";"+ClearNum(GetVl("ahex"+cd))+";"+GetVl("em"+cd)+";"+View()
 //alert("CompAlut.prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$COMP^W4EZMIDK(PRM)' varName='PRM' varValue='prm' />
 var alvl=Trim(a)
 //alert("CompAlut.a="+a)

 var al=GetId("alut"+cd)
 if ( al !== null && al !== undefined ) al.innerHTML=Format(alvl,2)

 if ( AutoManot() )
 {
  GetId("manot").innerHTML=CompAutoManot(Main)
 }
} 

function AddMam()
{
 <m:if expr='+$$PRKUP^W4EZMIDK=0!$$VWED^W4EZMIDK' >
  return 0
 </m:if>
 
 return <m:out expr='+$$MAM^W4PRM' />
}

function TotAlut()
{
 var Main=GetMain()
 var prm="w4ezmidk.TotAlut;"+Main
 if ( View() == '2' )
 {
  prm=prm+";1" 
 }

 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$TOTALUT^W4EZMIDK($$CODP^W4EZMIDK(PRM),1)' varName='PRM' varValue='prm' />
 a=Trim(a)
 var totalut=+a
 //alert("totalut="+totalut)

 GetId("totalut").innerHTML=Format(totalut,2)

 if ( AutoManot() )
 {
  GetId("mhmzr").innerHTML=Format(totalut,2)
  var mhlmam=totalut*100/(100+AddMam())
  GetId("mhlmam").innerHTML=Format(mhlmam,2)
 }

 var manot=Manot(Main)
 var mhlmam=GetNumHTML("mhlmam")

 //alert("totalut="+totalut+"  mhlmam=" + mhlmam +" manot="+manot )

 if ( !isNaN(manot) )
 {
  if ( +manot > 0 )
  {
   GetId("alutone").innerHTML=Format(totalut/manot,2)
   if ( totalut > 0 )
   {
    GetId("profit").innerHTML=Format((mhlmam-totalut)*100/totalut,2)
   }
   else { GetId("profit").innerHTML="" }

   if ( +mhlmam > 0 )
   {
    GetId("foodcost").innerHTML=Format(totalut/mhlmam,2)
   }
   else
   {
    GetId("foodcost").innerHTML=""
   }
  }
 } 
}

function ShowMidot(el)
{
  var elid=el.id
  el.style.backgroundColor="yellow"
  var to="w4find.jsp?JB="+GetJB()+"&ID="+elid+"&GL=MLMIDA&PROC=SetMida('"+elid+"')"
  CallIfr(to,"ifr",self,10,"250px","350px")
}

function SetMida(elid)
{
 var ind=elid.substr(2)
 if ( ind == "" ) return
 var el=GetId(elid)
 if ( el == undefined || el == null ) return
 var elvl=el.value
 if ( elvl == "" ) return
 el.style.backgroundColor="white"
 var prm="w4ezmidk.SetMida;"+elvl+";"+GetMain()+";"+ind
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$NMMD^W4EZMIDK(PRM)' varName='PRM' varValue='prm' /> 
 a=Trim(a)
 //alert("a="+a)
 if (a.indexOf("ERR;")>-1)
 {
   MsgA(ParseTxt(a,";",2,2),ParseTxt(a,";",3,3))
   el.value=ParseTxt(a,";",4,4)
   return 
 }

 GetId("emn"+ind).innerHTML=Txt4Inp(a)

 CompAlut(ind)
 TotAlut()
}

function OldManot()
{
  setCookie("MANOT"+GetJB(),GetVl("manot"),1)
}

function ChangePrcMzr()
{ 
 SetChn()
 var prc=GetVl("prcmain")*Manot(GetMain())
 GetId("mhmzr").innerHTML=Format(prc,2)
 var mhlmam=prc*100/(100+<m:out expr='+$$MAM^W4PRM' />)
 GetId("mhlmam").innerHTML=Format(mhlmam,2)

 TotAlut()
}

function ChangeManot()
{
 var tbl=GetId("TblEzm")
 var i,cd,alut,qn,ahex,qnel,qnv

 var oldmanot=getCookie("MANOT"+GetJB())

 if ( oldmanot == null || oldmanot == undefined ) oldmanot=0

 if ( isNaN(oldmanot) ) oldmanot=0

 var manot=GetVl("manot")
 if ( isNaN(manot) )
 {
   MsgA("NUMBERONLY")
   GetId("manot").value=oldmanot
   return
 }

 if ( manot == "" || manot == "0")
 {
   MsgA("NOZERO")
   GetId("manot").value=oldmanot
   return
 }
  
 var prm="w4ezmidk.ChangeManot;"+GetMain()+";"+manot

 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETMANOT^W4EZMIDK(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)

 var mhmzr=ParseTxt(a,";",1,1)
 var mhlmam=ParseTxt(a,";",2,2)

 if ( mhmzr == 'ERR' )
 {
   MsgA(mhlmam)
   return
 }

 GetId('mhmzr').innerHTML=Format(mhmzr,2)
 GetId('mhlmam').innerHTML=Format(mhlmam,2)

 if ( + oldmanot >0 && +manot > 0 && +oldmanot !== +manot )
 { 
  for ( i=1 ; i<tbl.rows.length ; i++ )
  {
   cd=tbl.rows[i].cells[0].innerHTML
   cd=ClearNum(cd)
   qnel=GetId("qnt"+cd)
   if ( qnel !== null && qnel !== undefined )
   {
    qnv=Format( GetVl("qnt"+cd)*manot/oldmanot,3)
    qnel.value=qnv
    CompAlut(cd)
   }
  }
 }

 TotAlut()
}

function ShowItemTree(code)
{
 var to="w4ezmidk.jsp?JB="+GetJB()+"&MAIN="+code+"&VIEW=2&MLPRT=1&CLOSE=1"
 //alert("to="+to)
 CallIfr(to,"ifr",self,10,"90%","90%")
}

function Close()
{
 parent.ifrHide("MUST","ifr")
}

function OnLoad()
{
  var scrY=getCookie("SYIS<m:out expr="$G(JB)" />");
  setCookie("SYIS<m:out expr='$G(JB)' />",0,1);
  if (scrY==null) scrY=0;
  if (scrY==undefined) scrY=0;
  if (scrY=="") scrY=0;
  scrollTo(1,scrY)

   var wasLoad=getCookie("WASLOAD")
   //alert("WASLOAD="+wasLoad)
   if ( wasLoad !==null && wasLoad !== undefined )
   {
    if ( wasLoad == '1' ) return
   }
   setCookie("WASLOAD",'1',1)
   <m:if expr='+$$VIEW^W4EZMIDK=0' >
    parent.MainChange(GetJB())
   </m:if>
}

function AutoManot()
{
 <m:if expr='(+$$PRKUP^W4EZMIDK=0!$$VWED^W4EZMIDK)&$$AUTOMANOT^W3PRM'>
  return true
 </m:if>

 return false
}

function CompAutoManot(mn)
{
  var prm="w4ezmidk.Manot;"+mn+";"+View()
  //alert("prm="+prm)
  a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$COMPMANOT^W4EZMIDK(PRM,1)' varName='PRM' varValue='prm' />
  //alert("Manot.a="+a)
  a=Trim(a)
  return Format(a,3)
}

function Manot(mn)
{
 var a 
 if ( AutoManot() )
 {
  var manot=CompAutoManot(mn)
  return manot
 }

 a=GetVl("manot")
 if ( isNaN(a) || a == "" )
 {
  a=GetNumHTML("manot")
  return a
 }

 return a
}

function GetMain()
{
 var mn=GetVl("main")
 if ( mn !== "" ) return mn
 return ( '<m:out expr='$G(%ARG("MAIN"))' />')
}

function SetChn()
{
 setCookie("EZMCHN"+GetJB(),"1",1)
}

function Save(mn)
{
 var a=<m:serverExec expr='D SAVE^W4EZMIDK(MAIN) W 1' varName="MAIN" varValue="mn" />
 MsgA("SAVED")
} 

</script>
</head>

<body onLoad="OnLoad()">
<m:exec expr='D ^W4EZMIDK' />

<iframe id="ifr" class="ifr"></iframe>

<div id="divbrd"
 style="position:absolute;border:solid 2px brown;visibility:hidden"
 onmouseup="MouseUp(event,'TblEzm')"
 onmousemove="MouseMove(event,'TblEzm')"
>
</m:session>
</body>
</html>















