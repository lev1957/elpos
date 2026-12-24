
<html>
<!-- -------------------- w4netsnd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4IN S DTZ=$S($$GET^%W1PRM("W4LKH"):+$H,1:P1DZ)' />

<script>

<%@ include file="w1proc.jsp" %>

function MeDat()
{
}

function AdDat()
{
}

function Submit()
{
 if ( DatVld("MEDAT")===false ) return ; 
 if ( DatVld("ADDAT")===false ) return ; 

 var medat=GetVl("MEDAT:D")
 var addat=GetVl("ADDAT:D")

 var t=GetId("Tbl")
 if( !t ) return

 var rows=t.rows
 var snif,snifim=""

 for ( i=1 ; i<t.rows.length ; i++ )
 {
  tri=t.rows[i]
  nomlast=tri.cells.length-1
  lcell=t.rows[i].cells[nomlast]
  chk=lcell.querySelector("input[type='checkbox']")

  if ( chk) 
  {
   snif=chk.id
   snif=snif.substr(3)

   if (chk.checked ) snifim=snifim+snif+"~"
  }
 }
  
 if ( snifim == "" ) {
  MsgA("FILLBRANCH")
  return
 }

 var amer=GetVl("amer")

 var prm="w4netsnd.Submit;<m:out expr='$G(%ARG("MSDR"))' />~"+medat+"^"+addat+"^"+amer+"~"+snifim
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) J SEND^W4NETSND(JB,PRM) W 1' varName='PRM' varValue='prm' />

 WaitResSend()
} 

function WaitResSend()
{
  var prm="w4rstgnetrep.WaitResSend"
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$GETP^%W1PRM("NETSNDRES") S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  //alert("WaitResSend.a="+a)
  if ( a !== "<PUSTO>" && a !== "WAIT" && isNaN(a) )
  {
   MsgA(a)
   Back()
   return
  }

  GetId("datsnd").innerHTML=a
  setTimeout("WaitResSend()",1000)
  
}


function SignAll()
{
 var i,lcell,nomlast,tri,chk

 var vl=GetVl("signall")
 var t=GetId("Tbl")
 if( !t ) return

 var rows=t.rows
 for ( i=0 ; i<t.rows.length ; i++ )
 {
  tri=t.rows[i]
  nomlast=tri.cells.length-1
  lcell=t.rows[i].cells[nomlast]
  chk=lcell.querySelector("input[type='checkbox']")
  if (chk )
  {
   if ( +vl > 0 ) chk.checked=true
   else chk.checked=false
  }
 }
}

function Back()
{
  self.location.replace("w3stam.jsp")
}

</script>
</head>

<body>
 <m:exec expr='D ^W4NETSND'  />
</body>
</m:session>
</html>
