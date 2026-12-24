
<html>
<!--  ----------- w3hztfr.jsp ------------- -->      
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W3HZTFR" D ^%W1ARG S W3CSS("NOBODY")="" D ^W3CSS' /> 

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4soadim.jsp" %>

var firstload=1
function ClearColor(Color)
{
 //alert("Color="+Color)
 if (Color.indexOf(":")>-1 ) 
 { Color=ParseTxt(Color,":",2,2) }
 if (Color.indexOf("url(")>-1 ) 
 {
  Color=ParseTxt(Color,"url(",2,2)
  Color=ParseTxt(Color,")",1,1)
  Color=Color.substr(1,Color.length-2)
 }
  //alert("Color="+Color)
 return Color
}

var BGDEF=ClearColor("<m:out expr='$$BGTRGR^W3CSS' />")
var FRDEF="<m:out expr='$$FGGROUP^W3CSS' />"

var BGCUR=ClearColor("<m:out expr='$$BCURGR^W3CSS' />")
var FRCUR="<m:out expr='$$FGCURGR^W3CSS' />"

function ShowPrintMenu()
{
 if ( !Small() )
 {
  PutHrf("HRFBACK-S",HrefWithoutFirst(parent.parent,"&NEWPAGE=1"))
  var to="w3prtpc.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&CDKV=ALL"
  parent.parent.location.replace(to)
 }
}

function OnLoad()
{
 if ( !Small() )
 {
  var prm=""
  var kv=<m:serverExec expr='S KV=$S($$CURGR^W3HZTFR:$$CURGR^W3HZTFR,1:$$FIRSTGR^W3HZTFR) S:KV="" KV="<PUSTO>" W KV' varName='PRM' varValue='prm' />
  //alert("kv="+kv)
  if ( kv == '<PUSTO>' ) kv=" "
  var to='w3hzprtn.jsp?JB=<m:out expr='+$G(JB)' />&CDKV='+kv+'&NMB=<m:out expr='$G(%ARG("NMB"))' />'
  if ( W6() )
  {
   var to='w5hzprt.jsp?JB=<m:out expr='+$G(JB)' />&CDKV='+kv
  }
  //alert("w3hztfr:onload:to="+to)
  parent.prt.location.replace(to)
 }

 var frbot=parent.parent.bot
 if ( frbot !== null && frbot !== undefined )
 {
  var termid=frbot.document.getElementById("termid")
  //alert("termid="+termid) 
  if ( termid !== null && termid !== undefined )
  { 
   var tblord=parent.parent.ord.document.getElementById("TblOrd")
   if ( tblord !== null && tblord !== undefined )
   {
    if ( tblord.rows.length > 1 )
    {
     termid.style.visibility="visible"
    }
   }
  }  //  -- termid

  var misc=frbot.document.getElementById("misc")
  //alert("misc="+misc) 
  if ( misc !== null && misc !== undefined )
  { 
   var t=GetId("TblOrd",parent.parent.ord)
   if ( t !== null && t !== undefined )
   {
    if ( t.rows.length > 1 )
    {
     misc.style.visibility="visible"
    }
   }
  }

  var cncid=frbot.document.getElementById("cncid")
  //alert("cncid="+cncid) 
  if ( cncid !== null && cncid !== undefined )
  { 
   cncid.style.visibility="visible"
  }

  var cncex=frbot.document.getElementById("cncex")
  //alert("cncex="+cncex) 
  if ( cncex !== null && cncex !== undefined )
  { 
   cncex.style.visibility="visible"
  }
 } // -- frbot
}

var wascur=1
var was=null
var wassh=null

function TfrClick(sh,cur,to)
{
 setCookie("PRT5"+GetJB(),"",0)

 var prm="w3hztfr.TfrClick"
 var img =false
 wassh=<m:serverExec expr='W +$$GET^%W1PRM("CURSH")' varName='PRM' varValue='prm'/>

  //alert("sh="+sh+" BGDEF="+BGDEF+"  BGCUR="+BGCUR+" cur="+cur +" was="+was)

  if ( cur !== null && cur !== undefined )
  {
   <m:if expr='$$WW^W6&(+$$GRPIC^W3HZTFR=0)'>
    var el=GetId("tdgr"+sh)
    if ( el !== null && el !== undefined )
    {
      if ( was== null ) was=GetId("tdgr"+wassh)

      if ( was !== null && was !== undefined )
      {
       was.style.background=""
       //was.style.backgroundColor="orange"
       was.style="<m:out expr='$$GRAD1^W3CSM("lightgrey","white")' />"
       var wasid=was.id
       var wastx=GetId("att"+wasid.substr(4))
       if ( wastx !== null && wastx !== undefined ) wastx.style.color='brown'
      }

      el.style.background='url("w4hez1.png")'
      el.style.backgroundRepeat="no-repeat"
      el.style.color='red'
      el.style.fontWeight="bold"
      el.style.padding="10px"
    }
   </m:if>

   <m:if expr='(+$$WW^W6=0)!$$GRPIC^W3HZTFR'>
   //GetId("att"+curtfr).style.color=FRDEF
   if (wassh !== null && wassh !== undefined )
   {
    if ( +wassh !== 0 )
    {
     var elat=GetId("att"+wassh)
     if (elat)  elat.style.color=FRDEF
    }
   }

    <m:if expr='$$GRPIC^W3HZTFR' >
     cur.style.border="5px brown solid"
     var elat=GetId("att"+sh)
     if (elat) elat.style.color="red"

     if (was !== null && was !== undefined )  
     { 
      was.style.border="3px grey ridge"
     }
    </m:if>
   </m:if> // ------ W6=0

   was=cur

   var pprt=parent.prt
   if ( pprt !== null && pprt !== undefined)
   { 
    pprt.location.replace(to)
   }
  }


 if ( !W6() )
 { 
  var elat=GetId("att"+sh)
  if (elat) elat.style.color=FRCUR
 }

 wassh=sh

 var prm="w3hztfr.TfrClick1;"+sh
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("CURSH",PRM) W 1' varName='PRM' varValue='prm' />
 

 var frtsf=parent.tsf
 if (frtsf !== null && frtsf !== undefined)
  { frtsf.location.replace("w3hztsf.jsp?JB="+GetJB()+"&TXT=&FIRST=1") }

}

var oldsh=null
var oldcolor=null

function TfrOver(sh)
{
 <m:if expr='$$DLVWEB^W4DLVCSR'> 
  //ColorOver(sh,"att")
  var el=GetId("att"+sh)
  if ( el !== null && el !== undefined )
  {
   if ( oldsh !== null )  
   {
    var elold=GetId("att"+oldsh)
    if ( elold !== null && elold !== undefined && oldcolor!== null) elold.style.color=oldcolor
   }
   oldcolor=el.style.color
   oldsh=sh
   el.style.color="red"
  } 
 </m:if>
}

function TfrOut(sh)
{
 <m:if expr='$$DLVWEB^W4DLVCSR'> 
  //ColorOver(sh,"att")
  var el=GetId("att"+sh)
  if ( el !== null && el !== undefined && oldcolor !==null )
  {
    el.style.color=oldcolor
  } 
 </m:if>
}

</script>

</head>

 <body class="bodybgr" onLoad="OnLoad()"
  <m:if expr='+$$ONLINE^W4DLVCSR=0&(+$$^W6=0)'>
  style="width:96%;height:96%;overflow-x:hidden;<m:out expr='$$GRAD^W3CSM("#E0CFB5","#FFFFFF")' />"
  </m:if>
>
 <m:exec expr='D ^W3HZTFR' />

</m:session>

</body> 
</html>

