<html>
<head>
<title>Create & update districts table</title>
<!-- ---------------- W3AZRIDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W3AZRIDK" D ^%W1ARG,^W3CSS' />

<m:if expr="$G(MSD)" >
  <m:exec expr='S EEFROM="W3AZRIDK" D PUT^%W1PRM("MSD",$G(MSD))' />
</m:if>

<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1procg.jsp" %>

function GetCity()
{
 return '<m:out expr='$G(%ARG("NIR"))' />'
}

function GetTblAzr()
{
 return document.getElementById("TblAzr")
}

function InsertRow(cd)
{
 //alert("InsertRow. cd="+cd)
 var tb=GetTblAzr()
 if ( tb == undefined || tb == null ) return;

 var sh=0;
 var tblen=tb.rows.length
 //alert("InsertRow.tblen="+tblen)

 var cdi
 for (var i=1; i<tblen; i++)
 {
  cdi=GetCdI(i)
  //alert("cdi="+cdi)
  if (+cd===+cdi ) { sh=i; break; }
 }
 //alert("sh="+sh)
 if (sh==0 ) return;
 if ( tb.rows[sh] === null ) return;

 var nm=document.getElementById("name"+cd)

 if (nm===null || nm=== undefined ) return ;
 var nmv=nm.value

 if (nmv.length<1) 
 { MsgA("FILLDISTRICTNAME"); nm.focus();return; }

 var colj=tb.rows[0].cells.length
 //alert("InsertRow. colj="+colj) 
 InsRowSh(sh+1,colj)
}


function InsRowSh(sh1,colj)
{ 
 //alert("InsRowSh. sh1="+sh1+"  colj="+colj)
 var tb=GetTblAzr()
 if (tb == undefined || tb == null ) return ;

 var tr=tb.insertRow(sh1)
 var td;
 for (var j=0; j<colj; j++)
 { tr.insertCell(0) ; }

 for (var j=0; j<colj; j++)
 { tr.cells[j].innerHTML="&nbsp;" }
 ;

 var prm=GetCity()
 //alert("InsRowSh: prm="+prm)

 var a=<m:serverExec expr='S SEFROM="W3AZRIDK" W $$NEWCOD^W3AZRIDK(PRM)' varName='PRM' varValue='prm' />

 tr.cells[1].innerHTML='<input type="text" id="newcd" size="5" maxlength="5" value="'+a + '" onClick="this.select()" onKeyPress="OnKeyPress('+sh1+')" />' ;

 a='<input type="button" name="submcd" id="submcd" style="<m:out expr='$$FONTFM^W3CSS' />;color:green" value="<m:out expr='$$^%W1DICT("GO")' />" onClick="NewLine('+sh1+')" />'

 a=a+'&nbsp;<input type="button" name="delcd" id="delcd" style="<m:out expr='$$FONTFM^W3CSS' />;color:red" value="<m:out expr='$$^%W1DICT("DELETE")' />" onClick="DelRow('+sh1+')" />'
 //alert("a="+a)
 tr.cells[2].innerHTML=a
 var newcd=document.getElementById("newcd")
 if (newcd !== null && newcd !== undefined)
  { newcd.focus(); }
}

function OnKeyPress(sh1)
{
}

function OnKeyPressNm(sh1)
{
}

function NewCode(sh1)
{
 var tb=GetTblAzr()
 if ( tb == null || tb == undefined ) return ;
 var tr=tb.rows[sh1]
 var prm=GetCity()
 document.getElementById("newcd").value=<m:serverExec expr='S SEFROM="W3AZRIDK" W $$NEWCOD^W3AZRIDK(PRM)' varName='PRM' varValue='prm' /> 
}


function DelRow(sh1)
{
 var tb=GetTblAzr()
 tb.deleteRow(sh1)
} 

var newname


function NewLine(sh1)
{
 var tb=GetTblAzr()
 var tr=tb.rows[sh1]
 var cd=document.getElementById("newcd").value
 var ir=GetCity()
 var prm=ir+";"+cd

 var a=<m:serverExec expr='S SEFROM="W3AZRIDK" W $$D^W3AZRIDK(PRM)' varName='PRM' varValue='prm' />

 if (a>0) { MsgA("DISTRICTEXIST"); return ; }

 for (var i=1; i< tb.rows.length; i++)
 {
  if (+cd === +GetCdI(i) && i !== sh1)
    { MsgA("DISTRICTEXIST"); return ; }
 }
 //alert("cd="+cd+"  sh1="+sh1)
 tr.cells[0].style.textAlign="center"
 var a='<span style="font-size:<m:out expr='$$^W3FSZ' />;color:green;cursor:pointer" onClick="InsertRow('+cd+')" > + </span><br /><span style="color:red;cursor:pointer;font-size:<m:out expr='$$^W3FSZ(18)' />" onClick="DeleteRow('+cd+')" > - </span>'
 tr.cells[0].innerHTML=a
 tr.cells[1].style.textAlign="right"
 tr.cells[1].id="cd"+cd
 tr.cells[1].innerHTML='&nbsp;'+cd+'&nbsp;'
 tr.cells[2].style.textAlign="center"
 tr.cells[2].innerHTML='<input id="name'+cd+'" type="text" size="24" maxlength="24" onChange="OnChange('+cd+')" onKeyPress="OnKeyPressNm('+cd+')" />'
 tr.cells[3].style.textAlign="center"
 tr.cells[3].innerHTML='<input id="dlvp'+cd+'" type="text" size="6" maxlength="6" onChange="OnChange('+cd+')" onKeyPress="OnKeyPressNm('+cd+')" />'
 tr.cells[4].style.textAlign="center"
 tr.cells[4].innerHTML='<input id="dlvtm'+cd+'" type="text" size="6" maxlength="6" onChange="OnChange('+cd+')" onKeyPress="OnKeyPressNm('+cd+')" />'
 tr.cells[5].style.textAlign="center"
 tr.cells[5].innerHTML='<input id="dlvcnc'+cd+'" type="text" size="6" maxlength="6" onChange="OnChange('+cd+')" onKeyPress="OnKeyPressNm('+cd+')" />'
 tr.cells[6].style.textAlign="center"
 tr.cells[6].innerHTML='<input id="mhmin'+cd+'" type="text" size="6" maxlength="6" onChange="OnChange('+cd+')" onKeyPress="OnKeyPressNm('+cd+')" />'

 var ii=7

 <m:if expr='$$POLYGON^W4PRM'>
 tr.cells[ii].style.textAlign="center"
 var prm="w3azridk.NewLine;"+cd
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SHOWSNIFIM^W3AZRIDK(PRM)' varName='PRM' varValue='prm' />
 tr.cells[ii].innerHTML=a
 ii=ii+1
 </m:if>

 var colj= tb.rows[0].cells.length
 //alert("1. ii="+ii+ "  colj="+colj )
 if ( ii >= colj ) return

 tr.cells[ii].style.textAlign="center"
 tr.cells[ii].innerHTML='<input name="show" type="checkbox" id="show'+cd+'" checked="checked" onChange="OnChange('+cd+')" />'
 ii=ii+1
 //alert("2. ii="+ii+ " colj="+colj )
 if ( ii >= colj ) return

 tr.cells[ii].style.textAlign="center"
 tr.cells[ii].innerHTML='<input name="chn" id="chn'+cd+'" type="checkbox" disabled="disabled" checked="checked" />'

 newname=document.getElementById("name"+cd)
 if (newname !== null && newname !== undefined)
  { setTimeout("newname.focus()",300); }
}

function DeleteRow(cd)
{
 var tb=GetTblAzr()
 var sh=0;
 for (var i=1; i<tb.rows.length; i++)
 {
  if (+cd===+GetCdI(i)) { sh=i; break; }
 }
 //alert("sh="+sh)
 if (sh==0 ) return;
 if ( tb.rows[sh] === null ) return;
 var bgclr=Parse("<m:out expr='$$BGTB^W3CSS($$COLOR^W3CSS)' />",":",2,2)
 for ( var j=1; j< tb.rows[sh].cells.length ; j++ )
 { if ( tb.rows[sh].cells[j].style.backgroundColor=="red" )
    {
      tb.rows[sh].cells[j].style.backgroundColor=bgclr
    }
   else { 
          tb.rows[sh].cells[j].style.backgroundColor="red" ;
          OnChange(GetCdI(sh));
        }
 }
 cd=cd+""
 var city=GetCity()
 var prm=city+";"+cd
 //alert("DeleteRow: prm="+prm)
 var a=<m:serverExec expr='S SEFROM="W3AZRIDK" D DELROW^W3AZRIDK(PRM) W 1' varName='PRM' varValue='prm' />
} 


function OnChange(cd)
{
 var chn=document.getElementById("chn"+cd)
 if (chn==null || chn== undefined ) return;
 chn.checked=true
}


function GetCdI(i)
{ 
 var tb=GetTblAzr()
 if (tb===null || tb===undefined) return -1
 var ind=1
 <m:if expr='$$POLYGON^W4PRM' >
 ind=0 
 </m:if>

 var cdel=tb.rows[i].cells[ind];
 if (cdel===null || cdel===undefined) return -1;
 var cd=cdel.innerHTML;
 //alert("GetCdI.cd="+cd)
 if ( cd.indexOf("&nbsp;")>-1 ) { cd=cd.replace(/\&nbsp\;/g,"") ;} 
 //alert("GetCdI.cd1="+cd)
 return cd
}


function Click()
{
 setCookie("upd"+GetJB(),"1",1)
}

function OnLoad()
{
 <m:if expr='(+$G(%ARG("SHOW"))=0)=0' >
  SetScrollY()
 </m:if>
}

</script>
</head>

<body onLoad="OnLoad()" onClick="Click()" >

<m:if expr='$G(%ARG("NIR"))' >
 <m:exec expr='D ^W3AZRIDK' />

 <m:if expr='$$EXIST^W3AZRIDK(NIR)=0' >
  <script>
   setTimeout('InsRowSh(1,9)',500)
  </script>
 </m:if>
</m:if>

</m:session>
</body>
</html>




