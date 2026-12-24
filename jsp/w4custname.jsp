
<html>
<!-- ----------- w4custname.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:if expr='$G(%ARG("FIRST"))' >
 <m:exec expr='D INIT^W4CSNM' />
</m:if>

<m:exec expr='S EEFROM="W4CSNM" D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4digit.jsp" %>

function Sbm()
{
 var rkv=GetVl("rkvid")
 var prm="w4custname.Sbm;"+ClrRkv(rkv)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SBM^W4SCASK(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a) 
 //alert("a="+a)
 if ( a =='1')
 {
  ShowPage()
  return
 }
 
 if ( a !== "END" )
 {
   MsgI(a)
   return
 }

 var prm="w4custname.Sbm-1;"
 var a1=<m:serverExec expr='W $$W^W4CSNM' varName='PRM' varValue='prm' />
 a1=Trim(a1)

 if ( a1 !== "1" )
 {
   MsgI(a1)
   return
 }

 a=SaveOrder()
 //alert("w4custname.Sbm.a="+a)
 if (a<1)
  {
   MsgI("ORDERSAVEERROR")
   Sleep(2)
   return
  }

 MsgIfrClose(parent,"ifrmsg")
 
 var vt=getCookie("vt"+GetJB())

 //alert("w4custnm.getCookie.vt="+vt)

 if ( vt !== null && vt !== undefined )
 {
   if ( vt !=="" ) PayInit(vt)
 } 

 var to=getCookie("to"+GetJB())
 //alert("to0="+to)
 if ( to == undefined || to == null ) return
 if ( to == "" ) return

 if ( to.indexOf("w4ordvw.jsp") > -1 && to.indexOf("&ORD=")<0 )
 { to=to+"&ORD="+a }

 //alert("to="+to)
 parent.parent.location.replace(to)
}

function WriteCsNm()
{
 var prm="w4custname.WriteCsNm"
 var a=<m:serverExec expr='W $$W^W4CSNM' varName='PRM' varValue='prm' />
}

function ShowPage()
{
  self.location.replace("w4custname.jsp?JB="+GetJB()+"&VZ=ASK")
}

function Cnc()
{
  var prm="w4custname.Cnc; "
  var a=<m:serverExec expr='W $$CNC^W4SCASK(PRM)' varName='PRM' varValue='prm' />

 if ( a == "1" )
  {
    ShowPage()
    return
  }

  if (a == 'BEG') 
   {
     prm="w4custname.Cnc2; "
     var a=<m:serverExec expr='D PUT^%W1PRM("NOFUNC",0) D RESTUR^W4SCASK W 1' varName='PRM' varValue='prm' />

     ShowBottom()

     <m:if expr='+$$GRITVW^W4PRM'>
       setTimeout('BackHref("HRFTFR")',400)
       return
     </m:if>

     parent.ifrHide('MUST','ifrmsg')
     return 
   }
}

function OnLoad()
{
  //alert("parent.name="+parent.name)
 ShowBottom()
 var rkv=GetId("rkvid")
 if (rkv == null || rkv == undefined ) return ;
 rkv.focus()
} 

function OnUnload()
{ 
} 
</script>

</head>

<body onLoad='OnLoad()' onUnload="OnUnload()" >
<m:exec expr='D ^W4SCASK' />

<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</m:session>
</body>
</html>



