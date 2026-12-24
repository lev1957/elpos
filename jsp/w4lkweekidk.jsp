<html>
<head>
<!-- ---------------- W4LKWEEKIDK --------------- -->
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
<%@ include file="w1tbl.jsp" %>

function Tbl()
{
 return GetId("TblDms")
}

function Find(nom,idcd,idnm)
{
 noIfrHide=0;
 var elv=GetVl(idcd)

 if ( !isNaN(elv) && elv !== '' ) { SetCust(nom,idcd,idnm); return; }

 var fr=document.getElementById("ifr")
 var proc="SetCust(\'"+nom+"\',\'"+idcd+"\',\'"+idnm+"\')"
 var to="w4find.jsp?JB="+GetJB()+"&FIND="+ClWeb(U2L(elv))+"&ID="+idcd+"&GL=LKH&PROC="+proc

 //alert("to="+to) 
 fr.src=to

 fr.style.left="400px"
 fr.style.width="500px"
 fr.style.height="450px"
 fr.style.top=(+document.body.scrollTop+150)+"px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}


function SetCust(nom,idcd,idnm)
{
 var vl=GetVl(idcd)

 //alert("SetCust.nom="+nom+" idcd="+idcd+" idnm="+idnm+" vl="+vl)

 var prm="w4lkweekidk.SetCust;"+vl+";"+nom

 GetId(idnm).innerHTML="&nbsp;"

 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETLKH^W4LKWEEK(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("a="+a)
 if ( ParseTxt(a,"~",1,1) !== "OK" )
 {
   MsgA(a) ;
   GetId(idcd).value=""
   GetId(idcd).focus()
   return
 }
  
 var nm=ParseTxt(a,"~",2,2)
 //nm=unescape(nm)

 //alert("nm="+nm+"  nmgr="+nmgr)
 GetId(idnm).innerHTML="&nbsp;&nbsp;"+nm
 setCookie("lkweek"+GetJB(),'1',1)
 
}

function NewLine(nom)
{
 //alert("NewLine.nom="+nom)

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

 var prm="w4lkweekidk.NewLine;"+newsh
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$LINE^W4LKWEEK(PRM)' varName='PRM' varValue='prm' />

 tr.innerHTML=a

 //alert("NewLine.newsh="+newsh)
 var newlk=GetId("lkh"+newsh)

 newlk.focus()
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

 var cd=GetVl("lkh"+nom)
 var prm="w4lkweekidk.DeleteRow;"+cd
 //alert('cd='+cd)
 if ( cd == "" ) return
 //alert("prm="+prm)

 var del=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N GLTMP D GLTMP^W4LKWEEK W $D(@GLTMP@(PRM,"DEL"))' varName="PRM" varValue="prm" />

 color="red"
 if ( +del > 0 ) color=bgclr
 //alert("del="+del+"  color="+color)
 
 for ( var j=1; j< tb.rows[sh].cells.length ; j++ )
 {
   tb.rows[sh].cells[j].style.backgroundColor=color ;
 }

 var a=<m:serverExec expr="S PRM=$$^W4PRMSRV(PRM) D DELROW^W4LKWEEK(PRM) W 1" varName="PRM" varValue="prm" />
  
} 

function OnLoad()
{
 var el=GetId("lkh1")
 if ( el !== null && el !== undefined ) el.focus()
}

</script>
</head>

<body onLoad="OnLoad()" onMouseUp="ifrHide('MUST')" >
<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<m:exec expr='D ^W4LKWEEK' />
</m:session>
</body>
</html>




