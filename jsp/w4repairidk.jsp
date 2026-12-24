<html>
<head>
<title>Create & update table</title>
<!-- ---------------- W4REPAIRIDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4REPAIRIDK" D ^%W1ARG,^W3CSS' />

<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1proc.jsp" %>

function ColJ()
{
 return Tbl().rows[0].cells.length
}

function Tbl()
{
 return GetId("Tbl")
}

function GetNom(i)
{
 var tb=Tbl()
 var tr=tb.rows[i]
 if ( tr == null || tr == undefined ) return ""
 if ( tr.id == null || tr.id == undefined ) return ""
 var trid=tr.id
 return trid.substr(4)
}

function DelRow(sh)
{
 var tb=Tbl()
 tb.deleteRow(sh)
} 

function InsertRow(nom)
{
 var oved=ParseTxt(nom,"^",2,2)
 var oved1=ParseTxt(nom,"^",3,3)
 nom=ParseTxt(nom,"^",1,1)

 NewLine(nom,oved,oved1)
}

function NewLine(nom,oved,oved1)
{
 //alert("nom="+nom)

 oved1=oved1.replace(/'/g,'\`')
 var tb=Tbl()
 var colj=ColJ()
 var sh,nextsh,nextid,newah ;
 
 var tr=GetId("trid"+nom)
 //alert("tr="+tr)

 if (tr == null || tr == undefined ) { sh =tb.rows.length-1 }
 else ( sh = tr.rowIndex )
 //alert("sh="+sh)

 var nexttr=tb.rows[sh+1]
 if ( nexttr == null || nexttr == undefined ) { nextid="trid"+tb.rows.length }
 else
  {
   nextid=nexttr.id
   if ( nextid == null || nextid == undefined ) { nextid="trid"+tb.rows.length }
  } 
 nextsh=nextid.substr(4)
 //alert("nextsh="+nextsh)

 newsh=+nom+((+nextsh-nom)/2)
 var newsh1=newsh+"^"+oved+"^"+oved1
 var newId="trid"+newsh
 //newId=newId.replace(".","")
 //alert("newId="+newId)
 
 var ind=sh+1
 var tr=tb.insertRow(ind)
 tr.id=newId

 for (var j=0; j<colj; j++)
 { tr.insertCell(0) ; }

 for (var j=0; j<colj; j++)
 { tr.cells[j].innerHTML="&nbsp;" }

 var tdc=0
 tr.cells[tdc].style.textAlign="center"
 var a='<span style="font-size:<m:out expr='$$^W3FSZ' />'
 a=a+';color:green;cursor:pointer"'
 a=a+' onClick="InsertRow(\''+newsh1+'\')" > + </span><br />'
 a=a+'<span style="color:red;cursor:pointer;font-size:<m:out expr='$$^W3FSZ(18)' />"'
 a=a+' onClick="DeleteRow(\''+newsh+'\')" > - </span>'
 tr.cells[tdc].innerHTML=a

 tr.style.backgroundColor="lightyellow"

 tdc=tdc+1
 tr.cells[tdc].style.textAlign="center"
 tr.cells[tdc].style.direction="ltr"
 tr.cells[tdc].id="oved"+newsh
 tr.cells[tdc].innerHTML=oved
 ; 
 tdc=tdc+1
 tr.cells[tdc].innerHTML=oved1
 ; 
 tdc=tdc+1
 dat=GetHTML("dat"+sh)
 tr.cells[tdc].innerHTML=dat
 tr.cells[tdc].id="dat"+newsh
 tr.cells[tdc].style.textAlign="center"
 ; 
 tdc=tdc+1
 tr.cells[tdc].style.textAlign="center"
 tr.cells[tdc].style.direction="ltr"
 var prm="w4repairidk.NewLine-In;"+newsh+";"+dat
 //alert("prm="+prm)
 var selin=<m:serverExec expr='N DT S PRM=$$^W4PRMSRV(PRM) S DT=$$^%L1DC($P(PRM,";",2),3),PRM=$P(PRM,";") W $$SELTIME^W4REPAIR("IN",+DT,+PRM,0)' varName='PRM' varValue='prm' />
 //alert("selin="+selin)
 tr.cells[tdc].innerHTML=selin

 tdc=tdc+1
 tr.cells[tdc].style.textAlign="center"
 tr.cells[tdc].style.direction="ltr"
 var prm="w4repairidk.NewLine-Ou;"+newsh+";"+dat
 var selou=<m:serverExec expr='N DT S PRM=$$^W4PRMSRV(PRM) S DT=$$^%L1DC($P(PRM,";",2),3),PRM=$P(PRM,";") W $$SELTIME^W4REPAIR("OU",+DT,+PRM,0)' varName='PRM' varValue='prm' />
 //alert("selou="+selou)
 tr.cells[tdc].innerHTML=selou

 tdc=tdc+1
 tr.cells[tdc].style.textAlign="center"
 tr.cells[tdc].innerHTML="&nbsp;"
 tr.cells[tdc].id="worktime"+newsh

 tdc=tdc+1
 tr.cells[tdc].style.textAlign="center"
 tr.cells[tdc].innerHTML='<input name="chn" id="chn'+newsh+'" type="checkbox" disabled="disabled" checked="checked" />'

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

 GetId("selhrIN"+nom).value="00"
 GetId("selmnIN"+nom).value="00"
 GetId("selhrOU"+nom).value="00"
 GetId("selmnOU"+nom).value="00"

 for ( var j=1; j< tb.rows[sh].cells.length ; j++ )
 {
   if ( tb.rows[sh].cells[j].style.backgroundColor=="red" )
   {
    tb.rows[sh].cells[j].style.backgroundColor="white"
   }
   else
   {
    tb.rows[sh].cells[j].style.backgroundColor="red"
   }
   OnChange(sh);
 }
  
}


function OnChange(sh)
{
 var tb=Tbl()
 if ( tb.rows[sh] === null ) return;
 var chn=document.getElementById("chn"+sh)
 if (chn==null || chn== undefined ) return;

 var trid=GetId("trid"+sh)
 if ( trid !== null && trid !== undefined )
 {
  trid.style.backgroundColor="lightyellow"
 }  

 var hrin=GetVl("selhrIN"+sh)
 var mnin=GetVl("selmnIN"+sh)
 var hrou=GetVl("selhrOU"+sh)
 var mnou=GetVl("selmnOU"+sh)
 var prm="w4repair.OnChange;"+hrin+";"+mnin+";"+hrou+";"+mnou
 var wtime=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$WORKTIME^W4REPAIR(PRM)' varName='PRM' varValue='prm' />
 GetId("worktime"+sh).innerHTML="&nbsp;"+wtime+"&nbsp;"
 chn.checked=true
}

function Show()
{
  var sugov=ClrVl("sugov")
  if ( sugov == " " ) sugov=""
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&SUGOV")
  hrf=hrf+"&SUGOV="+sugov
  self.location.replace(hrf)
 
}

function OnLoad()
{
 var tb=Tbl()
 if ( tb == null || tb == undefined ) return 
 //alert("rows="+tb.rows.length)

 <m:if expr='+$$GROUP^W4REPAIR=0'>
 /* 
 var ov="<m:out expr='$G(%ARG("OVED"))'/>"
 var ov1="<m:out expr='$$OVED1^W4REPAIR($G(%ARG("OVED")))'/>"
 if ( tb.rows.length==1 ) { NewLine(0,ov,ov1) }
 */
 </m:if>

}

</script>
</head>

<body onLoad="OnLoad()">
<m:exec expr='D ^W4REPAIR' />
</m:session>
<iframe name="cwindow" id="ifr" class="ifr"></iframe>
</body>
</html>





