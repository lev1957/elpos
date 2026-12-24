<html>
<head>
<!-- ---------------- W4MNLNETIDK --------------- -->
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
 return GetId("Tbl")
}

function Chn()
{
 setCookie("mnlnet"+GetJB(),'1',1)
}

function Find(el)
{
 var parentRow = el.parentNode
 while (parentRow.tagName !== "TR")
 { 
  parentRow = parentRow.parentNode;
 }
 var sh = parentRow.rowIndex;

 noIfrHide=0;

 var t=Tbl()
 var cdel=GetTbTxtEl(t,sh,0)
 //alert("sh="+sh+" cdel="+cdel)
 if ( cdel == null || cdel == undefined ) return
 var cd=cdel.value

 if ( !isNaN(cd) && cd !== '' ) { SetName(sh,cd); return; }

 var fr=document.getElementById("ifr")
 var proc="SetName('"+sh+"',par)"
 var cdid="cd"+sh
 cdel.id=cdid 

 var to="w4find.jsp?JB="+GetJB()+"&FIND="+ClWeb(U2L(cd))+"&ID="+cdid+"&GL=W4TBMNLN&MSDR=<m:out expr='$G(%ARG("MSDR"))'/>&PROC="+proc

 //alert("to="+to) 
 fr.src=to

 fr.style.left="400px"
 fr.style.width="300px"
 fr.style.height="380px"
 fr.style.top=(+document.body.scrollTop+150)+"px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function SetName(sh,cd)
{
 if ( typeof(cd) == 'undefined' ) cd=""
 if ( isNaN(cd) ) return

 var t=Tbl()

 var prm="w4mnlnet.SetName;"+sh+";<m:out expr='$G(%ARG("MSDR"))' />;"+cd
 //alert("SetName.sh="+sh+" cd="+cd+" prm="+prm)
 var vl=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$GETVL^W4MNLNET(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' /> 
 //alert("vl="+vl)
 
 var cdvl=ParseTxt(vl,"~",1,1)
 GetTbTxtEl(t,sh,0).value=cdvl

 var nm=ParseTxt(vl,"~",2,2)
 var psw= ParseTxt(vl,"~",3,3)
 var snif= ParseTxt(vl,"~",4,4)

 t.rows[sh].cells[1].innerHTML=nm

 var elpsw=GetTbTxtEl(t,sh,2)
 var elsnif=GetTbTxtEl(t,sh,3)

 if ( elpsw ) elpsw.value=psw
 //alert("snif="+snif)
 if ( elsnif ) elsnif.selectedIndex=SelIndByVl(elsnif,snif)
  
 Chn()
}

function NewLine(el)
{
 //alert("nom="+nom)

 if ( typeof el == 'undefined' ) el="" 


 var tb=Tbl()
 var colj=tb.rows[0].cells.length

 if ( typeof nom == 'undefined' ) nom=tb.rows.length
 if ( nom == "" ) nom=tb.rows.length

 var sh,nextsh,nextid,newah ;
 if ( el == "" ) sh=tb.rows.length
 else ( sh=TbRowIndex(el)+1 )

 if ( sh  == null ) sh=tb.rows.length
 if ( sh > tb.rows.length ) sh=tb.rows.length

 var tr=tb.insertRow(sh)

  
 for (var j=0; j<colj; j++)
 { tr.insertCell(0) ; }

 var prm="w4imnlnetidk.NewLine;"+sh+";<m:out expr='$G(%ARG("MSDR"))' />"
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$LINE^W4MNLNET(PRM)' varName='PRM' varValue='prm' />
 //alert("a="+a)
 tr.innerHTML=a

}

function DelRow(el)
{
 if ( typeof el == 'undefined' ) return
 var sh=TbRowIndex(el)
if ( sh == null ) return
 if ( sh<1 ) return

 var t=Tbl()
 if (sh >t.rows.length -1) return

 t.deleteRow(sh) 
} 

function VldMail(el)
{
  if ( typeof el == 'undefined' ) return
  if ( !el ) return

  var vl=el.value+""
  var ind1= vl.indexOf("@")
  var ind2= vl.indexOf(".")
  if( ind1 < 0 || ind2 < 0 || ind1 > ind2 )
  {
    MsgA("ERROR")
    setTimeout(function() { el.focus() },500)
    return
  }
}

function OnLoad()
{
 <m:if expr='+$D(@$$^W4GL("W4MNLNET"))<10'>
  NewLine("")
 </m:if>
}

</script>
</head>

<body onMouseUp="ifrHide('MUST')" onLoad="OnLoad()" >
<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<m:exec expr='D ^W4MNLNET' />
</m:session>
</body>
</html>





