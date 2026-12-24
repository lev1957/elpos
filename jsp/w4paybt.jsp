<html>
<!--   ------------------- w4paybt.jsp -------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4PAYBT" N W3CSS S W3CSS("NOBODY")=1 D ^%W1ARG,^W4CSS' />

<script>
 window.addEventListener("pageshow",function(e) {
 setTimeout('OnLoad()',200)
});

<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>

function VwMsgI(Txt,Prm,Style,wd,hg,left,top,kind,proc)
{
 if ( typeof Txt == 'undefined' ) Txt=""
 var pvw=parent.vw
 if ( pvw !== null && pvw !== undefined )
 {
  if ( Txt == "BIGITRA" || Txt == "BIGODEF" ) kind=4
  pvw.MsgI(Txt,Prm,Style,wd,hg,left,top,kind,proc)
 }
}

function Set(Vl,ID)
 { 
  Vl=Vl+"";
  var sum=document.getElementById(ID);
  if (sum===null) {return;}
  if (sum===undefined) {return;}
  sum.value=Format(Vl,2);
 }

function SetPrOdef()
{
  prm="w4paybt.OnLoad2"
  var a=<m:serverExec expr='N HZM,ODEF S HZM=+$$GETP^%W1PRM("HZM") S:HZM @$$^W4ORD@(HZM,"SHOWODEF")=1 W 1' varName='PRM' varValue='prm' />
}

function PrintBill(ord,conc)
{
  if ( typeof conc == 'undefined') conc="?"
  var prm="w4dlvord.PrintBill;"+ord+";"+conc
  a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PCHSB^W4MENUBT(PRM)' varName='PRM' varValue='prm' />
  //alert("a="+a)
  if ( +a < 1 && +a >-20 )
   { VwMsgI("ACCOUNTNOTPRINTED") } 
  else
   { VwMsgI("ACCOUNTPRINTED") }
}

function OnLoad()
{
 console.log("w4paybt.OnLoad")
 var prm="w4paybt.OnLoad"
 var odef=<m:serverExec expr='N HZM,ODEF H .3 S HZM=+$$GETP^%W1PRM("HZM") S ODEF=+$$ODEF^W4HZMST(HZM) S:$G(@$$^W4ORD@(HZM,"SHOWODEF")) ODEF=0 W $J(ODEF,2,2)' varName='PRM' varValue='prm' />
 odef=Trim(odef)
 //alert("odef="+odef)
 console.log("odef="+odef)
 if ( +odef > 0 )
 {
  VwMsgI("BIGODEF",odef,"font-size:32pt;background-color:<m:out expr='$TR($$FNFG^W4CSS,"#","")' />;color:<m:out expr='$TR($$FNBG^W4CSS,"#","")' />;line-height:50px",450,250,"",150,0)
  setTimeout('SetPrOdef()',100)
  return
 }

 
 prm="w4paybt.OnLoad1-M"
 var mvc=<m:serverExec expr='N TX S HZM=+$$GETP^%W1PRM("HZM") S TX=$$MSG4MVC^W4PAYVW(HZM) S:TX="" TX="<PUSTO>" W TX' varName='PRM' varValue='prm' />
 //alert("mvc="+mvc)

 console.log("mvc="+mvc)

 if ( mvc !== "<PUSTO>" )
 {
   return
 }


 prm="w4paybt.OnLoad1"
 var itra=<m:serverExec expr='N HZM,ODEF S HZM=+$$GETP^%W1PRM("HZM") S ITRA=$$ITRA^W4HZMST(HZM) S:$G(@$$^W4ORD@(HZM,"SHOWITRA")) ITRA=0 W $J(ITRA,2,2)' varName='PRM' varValue='prm' />
 itra=Trim(itra)
 //alert("itra="+itra)

 console.log("itra="+itra)
 if ( +itra > 0 )
 {
  var hrf=parent.location.href
  if ( hrf.indexOf("&VT=") == -1 && !OrderHasParts() )
  {
   var prmmsg=itra,ind="BIGITRA"
   var nmb='<m:out expr='$$GETP^%W1PRM("NMB")' />'
   if (nmb<1000) prmmsg=nmb+"<>"+itra,ind="BIGITRAMSD"
   console.log("VwMsgI.itra="+itra)
   VwMsgI(ind,prmmsg,"font-size:32pt;background-color:<m:out expr='$TR($$FNFG^W4CSS,"#","")' />;color:<m:out expr='$TR($$FNBG^W4CSS,"#","")' />;line-height:50px",Kf(450),Kf(350),"",150,1)
  }
  prm="w4paybt.OnLoad3"
  var a=<m:serverExec expr='N HZM,ODEF S HZM=+$$GETP^%W1PRM("HZM") S:HZM @$$^W4ORD@(HZM,"SHOWITRA")=1 W 1' varName='PRM' varValue='prm' />
  return
 }
}
</script>
</head>

<body class="hdord" > 

 <m:exec expr='D ^W4PAYBT' />
</m:session>

</body>
</html>























