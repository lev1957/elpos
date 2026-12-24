<html>
<head>
<title>Create & update sales table</title>
<!-- ---------------- W3MVCIDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG I $G(JB) K ^TMPLAST(JB)" />
<m:if expr="$G(MSD)" >
  <m:exec expr='D PUT^%W1PRM("MSD",MSD)' />
</m:if>

<m:exec expr="D ^W3CSS" />
<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1proc.jsp" %>

function GetTblMvc()
{ 
 return document.getElementById("TblMvc")
} 

function InsertRow(cd)
{
 //alert("cd="+cd)
 var tb=GetTblMvc()
 var sh=0;
 for (var i=1; i<tb.rows.length; i++)
  {
   if (+cd===+GetCdI(i)) { sh=i; break; }
  }
 //alert("sh="+sh)
 if (sh==0 ) return;
 if ( tb.rows[sh] === null ) return;
 var nm=document.getElementById("name"+cd)
 if (nm===null || nm=== undefined ) return ;
 var nmv=nm.value
 if (nmv.length<2) 
  { MsgA("FILLITEMNAME"); nm.focus();return; }

 var colj=tb.rows[0].cells.length
 //alert("ir:colj="+colj) 
 InsRowSh(sh+1,colj)
}

function InsRowSh(sh1,colj,sm)
{ 
 //alert("irs:colj="+colj)
 var tb=GetTblMvc()
 var tr=tb.insertRow(sh1)
 var td;
 for (var j=0; j<colj; j++)
 { tr.insertCell(0) ; }

 for (var j=0; j<colj; j++)
 { tr.cells[j].innerHTML="&nbsp;" }
 ;
 tr.cells[0].innerHTML='<input type="button" name="findcd" id="findcd" style="<m:out expr='$$FONTFM^W3CSS' />;color:blue" value="<m:out expr='$$^%W1DICT("SEARCH")' />" onClick="NewCode('+sh1+')" />'

 var a=""
 a=<m:serverExec expr='W $$NEWCOD^W3MVCIDK' varName='A' varValue='a' />
 tr.cells[1].innerHTML='<input type="text" id="newcd" size="7" maxlength="7" value="'+a + '" onClick="this.select()" />' ;

 a='<input type="button" name="submcd" id="submcd" style="<m:out expr='$$FONTFM^W3CSS' />;color:green" value="<m:out expr='$$^%W1DICT("GO")' />" onClick="NewLine('+sh1+')" />'
 <m:if expr='$D(@$$^W3GL("W3MVC")@(1))' >
  a=a+'&nbsp;<input type="button" name="delcd" id="delcd" style="<m:out expr='$$FONTFM^W3CSS' />;color:red" value="<m:out expr='$$^%W1DICT("DELETE")' />" onClick="DelRow('+sh1+')" />'
 </m:if>
 //alert("a="+a)
 tr.cells[2].innerHTML=a
 var newcd=document.getElementById("newcd")
 if (newcd !== null && newcd !== undefined)
  { newcd.focus(); }
}

function NewCode(sh1)
{
 var tb=GetTblMvc()
 var tr=tb.rows[sh1]
 var a=""
 document.getElementById("newcd").value=<m:serverExec expr='W $$NEWCOD^W3MVCIDK' varName='A' varValue='a' /> 
}

function DelRow(sh1)
{
 var tb=GetTblMvc()
 tb.deleteRow(sh1)
} 
var newname ;
var a=1

function NewLine(sh1)
{
 var tb=GetTblMvc()
 var tr=tb.rows[sh1]
 var cd=document.getElementById("newcd").value
 var a=<m:serverExec expr='W $D(@$$^W3GL("W3MVC")@(1,CD))' varName='CD' varValue='cd' />
 if (a>0) { MsgA("ITEMEXIST"); return ; }
 for (var i=1; i< tb.rows.length; i++)
 {
  if (+cd === +GetCdI(i) && i !== sh1)
    { MsgA("ITEMEXIST"); return ; }
 }

 tr.cells[0].style.textAlign="center" // function
 a='<span style="font-size:<m:out expr='$$^W3FSZ' />;color:green;cursor:pointer" onClick="InsertRow('+cd+')" > + </span><br />'
 a=a+'<span style="color:red;cursor:pointer;font-size:<m:out expr=<m:out expr='$$^W3FSZ(18)' />" onClick="DeleteRow(\''+cd+'\')" > - </span>'
 tr.cells[0].innerHTML=a

 tr.cells[1].style.textAlign="right" // code
 tr.cells[1].innerHTML='&nbsp;'+cd+'&nbsp;'

 tr.cells[2].style.textAlign="right" // code
 tr.cells[2].innerHTML='<input id="qn'+cd+'" type="text" size="2" maxlength="2" onChange="OnChange('+cd+')" />'

 tr.cells[3].style.textAlign="center" // name
 tr.cells[3].innerHTML='<input id="name'+cd+'" type="text" size="24" maxlength="24" onChange="OnChange('+cd+')" />'

 tr.cells[4].style.textAlign="center" // price
 tr.cells[4].innerHTML='<input type="text" id="mh'+cd+'" size="7" maxlength="7" onChange="OnChange('+cd+')" />'

 tr.cells[5].style.textAlign="center" // picture
 tr.cells[5].innerHTML='&nbsp;'

 a=<m:serverExec expr='S %W1DAT("CHANGE")="OnChange("_CD_")" W $$STDT^%W1DAT("MEDAT"_CD)' varName='CD' varValue='cd' /> // date
 //alert(a)
 tr.cells[6].innerHTML=a
 tr.cells[6].dir="LTR"

 a=<m:serverExec expr='S %W1DAT("CHANGE")="OnChange("_CD_")" W $$STDT^%W1DAT("ADDAT"_CD)' varName='CD' varValue='cd' /> // date
 //alert(a)
 tr.cells[7].innerHTML=a
 tr.cells[7].dir="LTR"

 tr.cells[8].style.textAlign="center"
 tr.cells[8].innerHTML='<input name="show" type="checkbox" id="show'+cd+'" checked="checked" onChange="OnChange('+cd+')" />'

 tr.cells[9].style.textAlign="center"
 tr.cells[9].innerHTML='<input name="chn" id="chn'+cd+'" type="checkbox" disabled="disabled" checked="checked" />'

 newcn=document.getElementById("qn"+cd)
 if (newcn !== null && newcn !== undefined)
  { setTimeout(function(){newcn.focus()},300) }

}

function DeleteRow(cd)
{
 var tb=GetTblMvc()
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
   else { tb.rows[sh].cells[j].style.backgroundColor="red" ; OnChange(GetCdI(sh)); }
 }
 cd=cd+""
 var a=<m:serverExec expr="D DELROW^W3MVCIDK(CD) W 1" varName="CD" varValue="cd" />
} 

function OnChange(cd)
{
 var chn=document.getElementById("chn"+cd)
 if (chn==null || chn== undefined ) return;
 chn.checked=true
}

function GetCdI(i)
{ 
 var tb=GetTblMvc()
 if (tb===null || tb===undefined) return -1
 var cdel=tb.rows[i].cells[1];
 if (cdel===null || cdel===undefined) return -1;
 var cd=cdel.innerHTML;
 if ( cd.indexOf("&nbsp;")>-1 ) { cd=cd.replace(/\&nbsp\;/g,"") ;} 
 return cd
}

function Upload(cd,ev)
{
 var a
 a='<form name="uploadForm" action="w3upload.jsp?JB='+GetJB()+"&CD='+cd+'&MSD=<m:out expr='$G(%ARG("MSD"))' />" enctype="multipart/form-data" method="post">'
 a=a+' <div align="center"> <br /><br />'
 a=a+' &nbsp;&nbsp;<input type="file" name="file" size="100" /><br/><br />'
 a=a+' <input type="button" name="Upload" Value="Upload" onClick="uploadForm.Upload.value=\'Uploading...\';document.uploadForm.action=\'w3upload.jsp?JB='+GetJB()+'&CD='+cd+'&MSD=<m:out expr='$G(%ARG("MSD"))' />\';document.uploadForm.submit()">&nbsp;&nbsp'
 a=a+' <input type="button" name="Close" Value="Close" onClick="hideddrivetip()" />'
 a=a+' </div></form>'
 //alert(a)
 ddrivetip(a,"#eaeaea",800,"gray");
 positiontip(ev)
}

function OnLoad()
{
 var tb=GetTblMvc()
 if (tb===null || tb===undefined) return;
 if (tb.rows.length >1 )
 { 
  SetScrollY()
 }
 if (tb.rows.length == 1 )
 { InsRowSh(1,tb.rows[0].cells.length) }
}

</script>
</head>

<body onLoad="OnLoad()">
<script>
 var nomovetip=true
</script>
<%@ include file="w1toltip.jsp" %>

<m:exec expr='D ^W3MVCIDK' />
</m:session>
</body>
</html>




