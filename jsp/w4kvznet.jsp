<html>
<!-- -------------------- w4kvznet.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4KVZNET")' />
</m:if>

<m:exec expr='S EEFROM="W4KVZNET" D ^%W1ARG,^W3CSS D:$G(%ARG("FIRST")) INIT^W4KVZNET' /> 

<script>

<%@ include file="w1procg.jsp" %>

<m:exec expr="D FORMAT^%W1JS" />

function AllBranch()
{
 var i
 var arrchk=document.getElementsByName("chkmsd")
 for ( i=0 ; i< arrchk.length ; i++ )
 {
   arrchk[i].checked=GetId("allbr").checked
 }
}

function AskSave()
{
  if ( !WasChn() ) return

  var sv=confirm(Txt4Msg("SAVECHANGES"))
  if (sv) {Save()}
}

function ChangeAct(el)
{
 var i
 var id=el.id
 var cd=id.substr(3)
 var snif=ParseTxt(cd,"-",1,1)
 var kvz=ParseTxt(cd,"-",2,2)
 var prm="w4kvznet.ChangeAct;"+snif+";"+kvz+";"+GetVl(el.id)
 //alert("ChangeAct:"+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SVACT^W4KVZNET(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a !=='1' )
 {
  MsgA(a)
  return
 }
 SetChn()
} 

function SetChn()
{
 setCookie("CHNKVZNET"+GetJB(),'1',1)
}

function ClearChn()
{
 setCookie("CHNKVZNET"+GetJB(),"",0)
}

function WasChn()
{
 var chn=getCookie("CHNKVZNET"+GetJB())
 if ( chn==null || chn == undefined ) return false
 if ( chn !== '1' ) return false 
 return true 
}

function ClearAll(kvz)
{
 var el=GetId("tr"+kvz)
 if ( el == null || el == undefined ) return

 var vl=GetVl("pail"+kvz)
 var snif 

 var cols=el.cells.length
 //alert("kvz="+kvz+"  cols="+cols)
 var el1,ind,actid,chk

 for ( var i=2 ; i<cols ; i++ )
 {
   el1id=el.cells[i].id
   //alert("i="+i+"  el1id="+el1id)

   actid="act"+ParseTxt(el1id,"td",2,2)

   //alert("actid="+actid+" vl="+vl)

   act=GetId(actid)
   if ( act !== null && act !== undefined )
   {
     if ( vl == "1" ) act.checked=true
     else ( act.checked=false )
     ChangeAct(act)  
   }
 }
}

function Send()
{
 var yes=confirm("Are You sure ?")
 if ( !yes ) return

 Save()
 
 var i,msd
 var arrmsd=document.getElementsByName("chkmsd")
 //alert("arrmsd.length="+arrmsd.length)
 var msdlst=""
 for ( i=0 ; i < arrmsd.length ; i++ ) 
 {
  if ( arrmsd[i].checked )
  { 
    msd=arrmsd[i].id.substr(3)
    //alert("i="+i+"  msd="+msd)
    msdlst=msdlst+msd+";"
  }
 }

 msdlst=msdlst.substr(0,msdlst.length-1)
 var msg="NORESTCHOICED"

 if ( msdlst.length > 0 )
 {
  var prm="w4kvznet.Send;<m:out expr='$G(%ARG("MSDR"))'/>;"+msdlst 
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SENDS^W4KVZNET(PRM)' varName='PRM' varValue='prm' />
  //alert("a="+a)
  a=Trim(a) 
  msg="DONE"
  if ( a !=='1') msg=a  
 }

 MsgA(msg)
}

function Save()
{
 ClearChn()
 var prm="w4kvznet.Save;<m:out expr='$G(%ARG("MSDR"))' />"
 //alert("ChangePrice:"+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SAVE^W4KVZNET(PRM) W 1' varName='PRM' varValue='prm' />
 MsgA("SAVED")
}

function Print()
{
 var hrf=HrefWithoutFirst()
 hrf=HrefWithoutPrmS(hrf,"&PRINT")
 self.location.replace(hrf+"&PRINT=1")
}

function Back()
{
 AskSave()
 ClearChn()
 BackHref("HRFBACK",self)
}

function ToItems()
{
 var to="w4prtnet.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&FIRST=1"
 self.location.replace(to)
}

function OnLoad()
{
 <m:if expr='$G(%ARG("PRINT"))' >
  self.print()
 </m:if> 
}

</script>
</head>

<body style="background-color:white;color:black" onLoad="OnLoad()" >

 <m:exec expr='D ^W4KVZNET' />

</body>
</m:session>
</html>


















































































































































































