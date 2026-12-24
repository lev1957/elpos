<html>
<!-- -------------------- w4sale.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S W3CSS("NOBODY")="" D ^%W1ARG,^W3CSS' />

<script>
<%@ include file="w1prcg.jsp" %>
<%@ include file="w4proc.jsp" %>

function POrd()
{
  var pord=parent.parent.ord
  if ( pord== null || pord == undefined) pord=parent.parent.parent.ord
  return pord
}

function AddMvc3()
{
 var prm="w4sale.AddMvc3;"
 var Tb=GetId("TbMvc")
 var i,Id,N,el
 if ( Tb !==null && Tb !== undefined)
 {
   for ( i=1 ; i < Tb.rows.length ; i++ )
   {
     Id=Tb.rows[i].id
     N=Id.substr(2)
     el=GetId("sign"+N)
     if ( el !== null && el !== undefined )
     {
       if ( el.checked )
       {
         prm=prm+N+";"
       }
     }
   }
 }

 //alert("AddMvc3.prm="+prm)
 var res=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$ADDMVC^W4SALE(PRM)' varName='PRM' varValue='prm' />
 //alert("w4sale.AddMvc3.res="+res)

 parent.ifrHide("MUST")
 //alert("hidden")
 OrdReload()
 setTimeout('ToTermOrd()',500)
}

function ClickLblChk(IdL,IdC,Rz)
{
  var IdTr,elch
  var ell=GetId(IdL)
  if ( ell == null || ell == undefined ) return
  //alert("IdC="+IdC)
  var elc=GetId(IdC)
  if ( elc == null || elc == undefined ) return

  var i,IdCh
  var qnmtn=0
  //alert("elc.checked="+elc.checked )
  if ( !elc.checked )
  {
   var tb=GetId("TbMvc")
   for ( i=1 ; i < tb.rows.length ; i++ )
   {
     IdTr=tb.rows[i].id
     IdTr=IdTr.substr(2)
     IdCh="sign"+IdTr
     //alert("IdCh="+IdCh) 
     elch=GetId(IdCh)
     if ( elch !== null && elch !== undefined && IdCh !== IdC )
     {
       //alert("IdCh="+IdCh+" elch.checked="+elch.checked ) 
       if ( elch.checked && ParseTxt(IdCh,"-",1,1) == ParseTxt(IdC,"-",1,1))
       {
         MsgA("ONESETITEMONLY")
         elc.checked = true // -- it will false
       }
     }
   }
  }

  if ( elc.checked )
  {
    ell.innerHTML="<img src='w4chkboxn.png' height='"+Rz+"px' width='"+Rz+"px'>"
  }
  else
  {
    ell.innerHTML="<img src='w4chkboxc.png' height='"+Rz+"px' width='"+Rz+"px'>"
  }
} 

function ToTermOrd()
{
 var pbot=parent.parent.bot
 if ( pbot == null && pbot == undefined ) pbot=parent.parent.parent.bot

 //alert("AddMvc3.pbot="+pbot)
 if ( pbot !== null && pbot !== undefined )
 {
   var vt=getCookie("MOUSEVT"+GetJB())
   setCookie("MOUSEVT"+GetJB(),"",0)
   //alert("ToTermOrd.vt="+vt)
   if ( vt==null || vt==undefined || vt == "" )
   {
     vt=getCookie("vt"+GetJB())
     //alert("ToTermOrd.vt1="+vt)
    if ( vt==null || vt==undefined) vt=""
   }
   pbot.TermOrd(vt)
 } 
}

function Back()
{
 parent.ifrHide('MUST')
 ToTermOrd()
}

</script>

</head>

<body bgcolor="#fafad2" >

 <m:exec expr='D ^W4SALE($G(%ARG("MVC")))' />

</body>
</m:session>
</html>


















































































































































































