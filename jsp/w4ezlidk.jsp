<html>
<head>
<!-- ---------------- W4EZLIDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" />

<m:if expr="$G(MSD)" >
  <m:exec expr='D PUT^%W1PRM("MSD",MSD)' />
</m:if>

<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1procg.jsp" %>
<%@ include file="w4proclfnd.jsp" %>
<%@ include file="w1tbl.jsp" %>
<%@ include file="w3tbl.jsp" %>

function Tbl()
{
 return GetId("TblLkh")
}

function FindMain()
{
 var chkmain=GetVl("chkmain")
 var vlmain
 if ( chkmain == '1' ) { vlmain=2 }
 else { vlmain = 0 }
 //alert("chkmain="+chkmain+"  vlmain="+vlmain) 
 var prm="w4ezl.FindMain;"+GetVl("lkhr")
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S A=$$LKHR^W4L(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />

 if ( a !== '<PUSTO>' )
 {
   MsgA("CUSTASC2MAIN",a)
   GetId("LKHR").focus()
   return
 }

 Find('lkhr','lkhr','LKH','','','','','1','','&MAIN='+vlmain )
}

function SetCust(nom)
{
 //alert("SetCust.nom="+nom)

 var vl=GetVl("custcd"+nom)
 var prm="w4ezl.SetCust;"+vl+";"+nom

 GetId("custnm"+nom).innerHTML="&nbsp;"

 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETCUST^W4EZL(PRM)' varName='PRM' varValue='prm' />

 if ( ParseTxt(a,"~",1,1) !== "OK" )
 {
   MsgA(a) ;
   GetId("custcd"+nom).select()
   return
 }
  
 var nm=ParseTxt(a,"~",2,20)

 GetId("custnm"+nom).innerHTML="&nbsp;&nbsp;"+nm
}

function NewLine(nom)
{
 //alert("nom="+nom)

 var tb=Tbl()
 var colj=tb.rows[0].cells.length

 var sh,nextsh,nextid,newah ;
 
 var tr=GetId("trid"+nom)
 //alert("tr="+tr)

 if (tr == null || tr == undefined ) { sh =tb.rows.length-1 }
 else ( sh = tr.rowIndex )
 //alert("sh="+sh)

 var nexttr=tb.rows[sh+1]
 if ( nexttr == null || nexttr == undefined )
  { nextid="trid"+tb.rows.length }
 else
  {
   nextid=nexttr.id
   if ( nextid == null || nextid == undefined )
    { nextid="trid"+tb.rows.length }
  } 
 nextsh=nextid.substr(4)
 //alert("nextsh="+nextsh)

 newsh=+nom+((+nextsh-nom)/2)
 var newId="trid"+newsh
 //newId=newId.replace(".","")
 //alert("newId="+newId)

 var tr=tb.insertRow(sh+1)
 tr.id=newId

 for (var j=0; j<colj; j++)
 { tr.insertCell(0) ; }

 for (var j=0; j<colj; j++)
 { tr.cells[j].innerHTML="&nbsp;" }

 tr.cells[0].style.textAlign="center"

 var a='<span style="font-size:<m:out expr='$$^W3FSZ' />;color:green;cursor:pointer"'
 a=a+' onClick="NewLine(\''+newsh+'\')" > + </span><br />'
 a=a+'<span style="color:red;cursor:pointer;font-size:<m:out expr='$$^W3FSZ(18)' />"'
 a=a+' onClick="DeleteRow(\''+newsh+'\')" > - </span>'

 tr.cells[0].innerHTML=a

 tr.cells[1].style.textAlign="center"
 tr.cells[1].style.direction="<m:out expr='$$^%W1DIR' />"
 var prm="w4ezlidk.NewLine;"+newsh+";"
 tr.cells[1].innerHTML=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$VVLK^W4EZL(PRM)' varName='PRM' varValue='prm' /> 

 <m:if expr='$$^%W1DIR="RTL"' >
 tr.cells[2].style.textAlign="right"
 tr.cells[2].style.direction="rtl"
 </m:if>

 <m:if expr='$$^%W1DIR="LTR"' >
 tr.cells[2].style.textAlign="left"
 tr.cells[2].style.direction="ltr"
 </m:if>
 tr.cells[2].id="custnm"+newsh
}

function DeleteRow(nom)
{
 //alert("nom="+nom) 
 var tr=GetId("trid"+nom)
 if ( tr==null || tr == undefined) { return }
 sh = tr.rowIndex
 if ( sh == null || sh == undefined ) { return }
 //alert("sh="+sh)

 var tb=Tbl()
 if ( tb.rows[sh] === null ) return;
 var bgclr=Parse("<m:out expr='$$BGTB^W3CSS($$COLOR^W3CSS)' />",":",2,2)
 var color="red"

 var cd=GetVl("custcd"+nom)
 if ( cd == "" ) return

 var prm="w4ezlidk.DeleteRow;"+cd
 //alert("prm="+prm)

 var del=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N GLLK D GLLK^W4EZL W +$D(@GLLK@(PRM,"DEL"))' varName="PRM" varValue="prm" />
 if (+del >0 ) color="white"

 for ( var j=1; j< tb.rows[sh].cells.length ; j++ )
 {
   tb.rows[sh].cells[j].style.backgroundColor=color
 }

 var cd=GetVl("custcd"+nom)
 var prm="w4ezlidk.DeleteRow;"+cd
 //alert("prm="+prm)

 var a=<m:serverExec expr="S PRM=$$^W4PRMSRV(PRM) D DELROW^W4EZL(PRM) W 1" varName="PRM" varValue="prm" />
  
} 

function OnLoad()
{
 var lkhr=GetId("lkhr")
 if ( lkhr !== null && lkhr !== undefined ) lkhr.focus()
}

</script>
</head>

<body onMouseUp="ifrHide('MUST')" onLoad="OnLoad()" >
<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<m:exec expr='D ^W4EZL' />
</m:session>
</body>
</html>




