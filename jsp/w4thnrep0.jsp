<html>
<!-- -------------------- w4thnrep.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<style>
table { cellpadding: 1px }
td { padding-right: 10px }
</style>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS' />

<%@ include file="w3dhtml.jsp" %>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w3calc.jsp" %>
<%@ include file="w4search.jsp" %>

var cnt=0
var cnt1=0 
var sec=0 

function ChangeSet()
{
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&DEP")
 hrf=HrefWithoutPrmS(hrf,"&MDEP")
 hrf=HrefWithoutPrmS(hrf,"&SET")
 hrf=HrefWithoutPrmS(hrf,"&NSET")

 hrf=hrf+"&SET=1&NSET="+GetVl("SET")

 //alert("hrf="+hrf)
 self.location.replace(hrf)
}

function ShowDeps()
{
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&MDEP")
 hrf=HrefWithoutPrmS(hrf,"&SHAOT")
 hrf=HrefWithoutPrmS(hrf,"&LATEHOUR")
 hrf=HrefWithoutPrmS(hrf,"&DEPDET")
 hrf=HrefWithoutPrmS(hrf,"&DEPRKZ")
 ;
 var mdep=self.document.getElementsByName("mdep")
 var mdepprm=""
 var i,idchk,el

 //alert("mdep.length="+mdep.length)

 for ( i=0 ; i< mdep.length ; i++ )
 {
  idchk=mdep[i].id
  if ( mdep[i].checked ) mdepprm=mdepprm+idchk.substr(4)+","
 }
 mdepprm=mdepprm.substr(0,mdepprm.length-1)
 if ( mdepprm == "" ) mdepprm="."
 //alert("mdepprm="+mdepprm)
 hrf=hrf+"&MDEP="+mdepprm

 <m:if expr='$G(%ARG("DAY"))'>
  hrf=hrf+"&SHAOT="
  for ( i=1 ; i<10 ; i++ )
  {
    var el=GetId("shaot"+i)
    if (el) hrf=hrf+GetVl("shaot"+i)+","
  }
  hrf=hrf.substr(0,hrf.length-1)
 </m:if>

 <m:if expr='$G(%ARG("LATE"))'>
  hrf=hrf+"&LATEHOUR="+GetVl("shaot:T")
 </m:if>

  hrf=hrf+"&DEPRKZ=1"

 //alert("hrf="+hrf)
 self.location.replace(hrf)
}

function ChkDeps(prm)
{
 var i,idchk
 var mdep=self.document.getElementsByName("mdep")
 for ( i=0 ; i< mdep.length ; i++ )
 {
  idchk=mdep[i].id
  mdep[i].checked = prm
 }
 GetId("show").style.backgroundColor="red"
 GetId("show").style.color="yellow"
}

function ShowOrd(ord)
{                            
 var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&FIRST=1"
 CallIfr(to,"ifr",self,10,"94%","98%","3%","1%")
}

function OrdList(par,Dat,meshaa,adshaa,bids,latehour)
{
 if ( typeof meshaa == "undefined" ) meshaa=""
 if ( typeof adshaa == "undefined" ) adshaa=""
 if ( typeof bids == "undefined" ) bids=""
 if ( typeof latehour == "undefined" ) latehour=""

 var to="w4thnords.jsp?JB="+GetJB()
 to=to+"&DAT="+Dat+"&MESHAA="+meshaa+"&ADSHAA="+adshaa
 to=to+"&PAR="+par+"&BIDS="+bids+"&LATEHOUR="+latehour
 to=to+"&DISPATH=<m:out expr='$G(%ARG("DISPATH"))' />"
 CallIfr(to,"ifr",self,10,"20%","60%","40%","30%")
}

function ClickDetail()
{
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&DEPDET")
 hrf=HrefWithoutPrmS(hrf,"&DEPRKZ")
 hrf=hrf+"&DEPDET="+GetVl("detail")
 self.location.replace(hrf)
}

function ClickDepRkz()
{
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&DEPDET")
 hrf=HrefWithoutPrmS(hrf,"&DEPRKZ")
 hrf=hrf+"&DEPRKZ="+GetVl("deprkz")
 self.location.replace(hrf)
}

function Print()
{
 GetId("divbut").style.visibility="hidden"
 self.print()
 
 setTimeout("Back()",5000)
}

function Back()
{
 if ( BackHref("HRB",self) ) return ;
 var to="w4hzgmlz.jsp?JB="+GetJB()+"&DLVCSR=1"
 self.location.replace(to)
} 

function Submit()
{
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&SHAOT")
  hrf=hrf+"&SHAOT="+GetVl("shaot")
  self.location.replace(hrf)
}

function OnLoad()
{
 <m:if expr='$G(%ARG("SHOW"))'>
  var phd=parent.hd
  if ( phd !== null && phd !== undefined )
  {
   var to="w4repback.jsp?JB="+GetJB()
   to=to+"&ACTORDS=<m:out expr='$G(%ARG("ACTORDS"))' />"
   to=to+"&BIDS=<m:out expr='$G(%ARG("BIDS"))' />"
   to=to+"&TODAY=<m:out expr='$G(%ARG("TODAY"))' />"
   to=to+"&CONC=<m:out expr='$G(%ARG("CONC"))' />"
   to=to+"&DEP=<m:out expr='+$G(%ARG("DEP"))' />"
   phd.location.replace(to)
  }
 </m:if>
/*
 var mdep=document.getElementsByName("dep")
 var mtbl=document.getElementsByName("tbl")
 var i,dep,depid,tbid
 for ( i=0 ; i<mtbl.length ; i++ )
 {
  tb=mtbl(i)
  if (tb) )
  {
   if ( tb.rows.length <2 )
   {
    tbid=tb.id
    depid="dep"+tbid.substr(3)
    dep=GetId(depid)
    if (dep)
    {
     dep.style.display="none"
    }
   }
  }// -- tb
 }// -- for
*/
}

</script>
</head>

<body onLoad="OnLoad()" onMouseDown="ifrHide('MUST')" >
 <div align="center" dir="<m:out expr='$$^%W1DIR' />" >
  <m:exec expr='D ^W4THN($G(%ARG("DAT")))' />
  <m:if expr='$$^%L1DC($G(%ARG("DAT")),8)=6&$$SF^W4PRM'>
    <m:exec expr='D ^W4THN($$^%L1DC($G(%ARG("DAT")),"1+2"))' />
  </m:if> 
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































