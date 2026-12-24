<html>
<head>
<!-- ---------------- W4ITFASTIDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS,^W4CSS D SETTOPSP^W4SPIDK" />

<m:if expr="$G(MSD)" >
  <m:exec expr='D PUT^%W1PRM("MSD",MSD)' />
</m:if>

<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1procg.jsp" %>
<%@ include file="w1tbl.jsp" %>

function Tbl()
{
 return GetId("TblPrt")
}

function Find(nom,idcd,idnm)
{
 noIfrHide=0;
 var elv=GetVl(idcd)

 if ( !isNaN(elv) || elv.substr(0,1) == "&" )
 {
  elv=ClearScanCode(elv)
  GetId(idcd).value=elv
 }

 if ( !isNaN(elv) && elv !== '' ) { SetPar(nom,idcd,idnm); return; }

 var fr=document.getElementById("ifr")
 var proc="SetPar(\'"+nom+"\',\'"+idcd+"\',\'"+idnm+"\')"
 var to="w4find.jsp?JB="+GetJB()+"&FIND="+ClWeb(U2L(elv))+"&ID="+idcd+"&GL=PAR&PROC="+proc

 //alert("to="+to) 
 fr.src=to

 fr.style.left="500px"
 fr.style.width="400px"
 fr.style.height="480px"
 fr.style.top=(+document.body.scrollTop+150)+"px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function SetPar(nom,idcd,idnm)
{
 var vl=GetVl(idcd)
 var idgr="gr"+nom
 var idprc="prc"+nom
 var idtr="trid"+nom
 var eltr=GetId(idtr)

 if ( eltr !== null && eltr !== undefined)
{
  var prm="w4fastidk.SetPar;"+vl
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W +$$^W4PRTVW(PRM)' varName='PRM' varValue='prm' />
  if ( +a > 0 )
  {
   eltr.style.backgroundColor="WHITE"
  }
  else {  eltr.style.backgroundColor="PINK" }
 }

 //alert("SetPar.nom="+nom+" idcd="+idcd+" idnm="+idnm+" vl="+vl+" idgr="+idgr)

 var prm="w4itfast.SetPar;"+vl+";"+nom

 GetId(idnm).innerHTML="&nbsp;"

 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETPRT^W4ITFAST(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("a="+a)
 if ( ParseTxt(a,"~",1,1) !== "OK" )
 {
   MsgA(a) ;
   GetId(idcd).value=""
   GetId(idcd).focus()
   return
 }
  
 var nm=unescape(ParseTxt(a,"~",2,2))
 var nmgr=unescape(ParseTxt(a,"~",3,3))
 var prc=ParseTxt(a,"~",4,4)

 //alert("nm="+nm+"  nmgr="+nmgr)
 GetId(idnm).innerHTML="&nbsp;&nbsp;"+nm
 GetId(idgr).innerHTML="&nbsp;&nbsp;"+nmgr
 GetId(idprc).innerHTML="&nbsp;&nbsp;"+prc
 ;
 var bc=GetId("bcode_"+nom)
 if ( bc !== null && bc !== undefined )
 {
   var prm="w4fastidk.SetPar;"+vl
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $G(@$$^W4GL("W4BCODE")@(+PRM))' varName='PRM' varValue='prm' />
   
   bc.value=Trim(a)
 }
 ;
 setCookie("itfast"+GetJB(),'1',1)
}

function ChangeDop(el)
{
 if ( typeof el == 'undefined' ) return
 if ( el == null || el == undefined ) return
 
 var Id=el.id
 var nom=ParseTxt(Id,"_",2,2)
 var par=GetVl("itemcd"+nom)
 var vl = el.value

 vl=ClearScanCode(vl)
 el.value=vl

 var prm="w4itfastidk.ChangeDop;"+par+"~"+ClrRkv(vl)
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETDOP^W4ITFAST(PRM)' varName='PRM' varValue='prm' />
 //alert("a="+a)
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

 var tr=tb.insertRow(sh+1)
 tr.id=newId

 for (var j=0; j<colj; j++)
 { tr.insertCell(0) ; }

 var prm="w4itfastidk.NewLine;<m:out expr='$G(%ARG("GLNM"))' />;"+newsh
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$LINE^W4ITFAST(PRM)' varName='PRM' varValue='prm' />

 tr.innerHTML=a

 var el=GetId("itemcd"+newsh)
 if ( el !== null && el !== undefined ) el.focus()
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

 var cd=GetVl("itemcd"+nom)
 var prm="w4itfastidk.DeleteRow;"+cd
 //if ( cd == "" ) return
 if ( cd == "" ) { tb.deleteRow(sh) ; return }
 //alert("prm="+prm)

 var del=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N GLTMP D GLTMP^W4ITFAST W $D(@GLTMP@(PRM,"DEL"))' varName="PRM" varValue="prm" />

 color="red"
 if ( +del > 0 ) color=bgclr
 //alert("del="+del+"  color="+color)
 
 for ( var j=1; j< tb.rows[sh].cells.length ; j++ )
 {
   tb.rows[sh].cells[j].style.backgroundColor=color ;
 }

 var a=<m:serverExec expr="S PRM=$$^W4PRMSRV(PRM) D DELROW^W4ITFAST(PRM) W 1" varName="PRM" varValue="prm" />
  
} 

function OnLoad()
{
 <m:if expr='+$D(@$$^W4GL(%ARG("GLNM")))<10'>
  NewLine(1)
 </m:if>
}
</script>
</head>

<body onMouseUp="ifrHide('MUST')" onLoad="OnLoad()" >
<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<m:exec expr='D ^W4ITFAST($G(%ARG("GLNM")))' />
</m:session>
</body>
</html>




