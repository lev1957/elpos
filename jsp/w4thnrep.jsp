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

function ShowDeps()
{
 var hrf=HrefWithoutFirst(self)

 <m:if expr='$G(%ARG("DEPRKZ"))'>// -- from W4DEPRKZ
 hrf=HrefWithoutPrmS(hrf,"&DEPDET")
 if ( GetId("detail"))
 {
  if ( GetId("detail").checked)
  {
   hrf=hrf+"&DEPDET=1"
 }
 MsgI("WAIT")
 setTimeout(function(){self.location.replace(hrf)},500)
 }
 return
 </m:if>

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
  for ( i=1 ; i<12 ; i++ )
  {
    var el=GetId("shaot"+i)
    if (el) hrf=hrf+GetVl("shaot"+i)+","
  }
  hrf=hrf.substr(0,hrf.length-1)
 </m:if>

 <m:if expr='$G(%ARG("LATE"))'>
  hrf=hrf+"&LATEHOUR="+GetVl("shaot:T")
 </m:if>

  if ( GetId("deprkz"))
  {
    if ( GetId("deprkz").checked)
    {
     hrf=hrf+"&DEPRKZ=1"
    }
}


  if ( GetId("detail"))
  {
   if ( GetId("detail").checked)
   {
    hrf=hrf+"&DEPDET=1"
   }
  }

 //alert("hrf="+hrf)
 MsgI("WAIT")
 setTimeout(function(){self.location.replace(hrf)},500)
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

function ClickDep(dep,el)
{
  //alert("dep="+dep)
 if ( GetId("show") ) 
 {
   GetId("show").style.backgroundColor="red"
   GetId("show").style.color="yellow"
 }

 <m:if expr='$$DELIS^W4PRM'>
  if ( dep == "8" && el.checked )
  {
    if (GetId("shaot1")) GetId("shaot1").value="5" ;
    if (GetId("shaot2")) GetId("shaot2").value="7" ;
    if (GetId("shaot3")) GetId("shaot3").value="8" ;
    if (GetId("shaot4")) GetId("shaot4").value="9" ;
    if (GetId("shaot5")) GetId("shaot5").value="10" ;
    if (GetId("shaot6")) GetId("shaot6").value="11" ;
    if (GetId("shaot7")) GetId("shaot7").value="12" ;
    if (GetId("shaot8")) GetId("shaot8").value="13" ;
    if (GetId("shaot9")) GetId("shaot9").value="14" ;
    if (GetId("shaot10")) GetId("shaot10").value="15" ;
    if (GetId("shaot11")) GetId("shaot11").value="16" ;
  } 
  else
  {
    if (GetId("shaot1")) GetId("shaot1").value="7" ;
    if (GetId("shaot2")) GetId("shaot2").value="8" ;
    if (GetId("shaot3")) GetId("shaot3").value="10" ;
    if (GetId("shaot4")) GetId("shaot4").value="12" ;
    if (GetId("shaot5")) GetId("shaot5").value="14" ;
    if (GetId("shaot6")) GetId("shaot6").value="15" ;
    if (GetId("shaot7")) GetId("shaot7").value="" ;
    if (GetId("shaot8")) GetId("shaot8").value="" ;
    if (GetId("shaot9")) GetId("shaot9").value="" ;
    if (GetId("shaot10")) GetId("shaot10").value="" ;
    if (GetId("shaot11")) GetId("shaot11").value="" ;
  }
 </m:if>
}

function Print()
{
 GetId("divbut").style.visibility="hidden"
 self.print()
 
 setTimeout("Back()",5000)
}

function Back()
{
 <m:if expr='$G(%ARG("WIN"))="IFR"'>
  parent.ifrHide("MUST","ifr")
  return
 </m:if>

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

function DepHide(dep,depnum,hidetrh)
{
  if ( typeof hidetrh == "undefined" ) hidetrh=false
  dep.style.display="none"
  if (hidetrh)
  {
   var deptrh=GetId("deptrh"+depnum)
   if (deptrh) deptrh.style.display="none"
  }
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
 
 var mdep=document.getElementsByName("dep")
 var mtbl=document.getElementsByName("tbl")

 var i,dep,depid,depnum,tbid
 for ( i=0 ; i< mdep.length ; i++ )
 {
  dep=mdep[i]
  depid=dep.id
  depnum=depid.substr(3)
  tbid="tbl"+depnum
  tb=GetId(tbid) 
  //console.log("tbid="+tbid+" tb="+tb)

  if ( !tb ) 
  {
   DepHide(dep,depnum,false)
  }

  if (tb)
  {
   if ( tb.rows.length <2 )
   {
     DepHide(dep,depnum,false)
   }
  }// -- tb
 }// -- for

 var mdep=document.getElementsByName("depcnc")
 var mtbl=document.getElementsByName("tblcnc")

 for ( i=0 ; i< mdep.length ; i++ )
 {
  dep=mdep[i]
  depid=dep.id
  depnum=depid.substr(6)
  tbid="tblcnc"+depnum
  tb=GetId(tbid) 

  if ( !tb ) 
  {
   DepHide(dep,depnum,true)
   //console.log("depidcnc="+depid) 
  }

  if (tb)
  {
   if ( tb.rows.length <2 )
   {
     DepHide(dep,depnum,true)
     //console.log("depidcnc="+depid+" tbidcnc="+tbid) 
   }
  } // -- tb

 } // -- for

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
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































