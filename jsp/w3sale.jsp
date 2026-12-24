<html>
<!-- -------------------- w3sale.jsp ---------------- -->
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

function PBot()
{
  var pbot=parent.parent.bot
  if ( pbot== null || pbot == undefined) pbot=parent.parent.parent.bot
  return pbot
}

function AddMvc2()
{
 var prm="w3sale.AddMvc2;"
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

 //alert("prm="+prm)
 <m:if expr='$G(%ARG("MVC"))=2&(+$$WASMVC2^W3MVC=0)'>
 //var res=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D CLRMVC2^W3MVC W $$ADDMVC2ITEMS^W3MVC(PRM)' varName='PRM' varValue='prm' />
 var res=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$ADDMVC2ITEMS^W3MVC(PRM)' varName='PRM' varValue='prm' />
 //alert("w3sale.AddMvc2.res="+res)
 </m:if>

 <m:if expr='$G(%ARG("MVC"))="LM"&(+$$WASLMVC^WLMSALE=0)'>
 var res=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$ADDMVC^WLMSALE(PRM)' varName='PRM' varValue='prm' />
 //alert("w3sale.AddMvc2-LM.res="+res)
 </m:if>
  HideMe()

  POrd().location.reload() // -- 22/11/23 -- LEHAZIG PRITIM BE HAZMANA AHAREY MIVZA

  var hrf=PBot().location.href
  hrf=HrefWithoutPrmS(hrf,"&NOFUNC")
  hrf=hrf+"&NOFUNC=0"
  PBot().location.replace(hrf)

  setTimeout("ToTermOrd()",400)
}

function ToTermOrd()
{
 var pbot=parent.parent.bot
 if ( pbot == null && pbot == undefined ) pbot=parent.parent.parent.bot

 //alert("w3sale.ToTermOrd.pbot="+pbot.location.href)

 if ( pbot !== null && pbot !== undefined )
 {
   var vt=getCookie("MOUSEVT"+GetJB())
   setCookie("MOUSEVT"+GetJB(),"",0)
   if ( vt==null || vt==undefined) vt=""
   if ( vt == "" )
   {
     vt=getCookie("vt"+GetJB())
     if ( vt==null || vt==undefined) vt=""
   }
   pbot.TermOrd(vt)
 }
}


function HideMe()
{
 parent.ifrHide('MUST')
}

function Back()
{
 HideMe()
 ToTermOrd() 
}

function AddMvcLM()
{
 AddMvc2()
}

function OnLoad()
{
 var vibi
 var vib=true
 var t=GetId("TbMvc")

 var i,el,mh,N
 for ( i=1 ; i < t.rows.length ; i++ )
 {
   Id=t.rows[i].id
   N=Id.substr(2)
   el=GetId("sign"+N)
   var elmhmvc=GetId("mhmvc"+N)
   if ( elmhmvc )
   {
    mh=elmhmvc.innerText
    //alert("mh="+mh)
    if ( mh.indexOf("-")>-1 || mh.indexOf("%") > -1) el.checked=true
   } 

   vibi=el.checked
   //alert("i="+i+" Id="+Id+"  N="+N+ " vibi="+vibi )
   if ( !vibi ) vib=false
 }

 //alert("vib="+vib) 
 if ( vib )
 {
  var sa=getCookie("SALEAUTO"+GetJB())
  //alert("sa="+sa)
  setCookie("SALEAUTO"+GetJB(),"1",1)
  if ( sa == null || sa == undefined || sa == "" )
  {
   AddMvc2()
   return
  }
 else ( Back() ) 
 }
}
</script>

</head>

<body bgcolor="#fafad2" onLoad="OnLoad()">

<m:if expr='+$G(%ARG("MVC"))=2'>
 <m:exec expr='D ^W3SALE($G(%ARG("MTN")))' />
</m:if>

<m:if expr='$G(%ARG("MVC"))="LM"'>
 <m:exec expr='D ^WLMSALE($G(%ARG("MTN")))' />
</m:if>

</body>
</m:session>
</html>


















































































































































































