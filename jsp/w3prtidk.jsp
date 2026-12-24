<html>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<head>

<title>Create & update items table</title>

<!-- ---------------- W3PRTIDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS,^W4CSS K ^TMPLAST(JB)" />
<m:if expr="$G(MSD)" >
  <m:exec expr='D PUT^%W1PRM("MSD",MSD)' />
</m:if>

<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1proc.jsp" %>
<%@ include file="w4itcard.jsp" %>
<%@ include file="w1color.jsp" %>
<%@ include file="w1upload.jsp" %>

var oldel,oldbgcolor

function CreateSet()
{
 var to="w3seted.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&SETKIND=1&FIRST=1&TREE=1"
 to=to+"&SET="+GetVl("srcid")
 //setCookie("RELOAD"+GetJB(),"1",1)
 //var hrf=parent.location.href
 //PutHrf("HRFB-S",hrf)
 CallIfr(to,"ifr",self,10,"94%","94%","3%","3%")
}

function ClickGrAdd(sug)
{
  var to="w3ptsed.jsp?JB="+GetJB()+"&MSD=<m:out expr='+$$GETP^%W1PRM("MSD")' />&GRADD=1&NEW=1&GRMAIN="+sug
  CallIfr(to,"ifr",self,10,"96%","96%","2%","2%")
}

function ShowOrd()
{
 var ord=GetVl("ord")
 if ( ord== "" || isNaN(ord) ) return

 var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&VIEW=1&FIRST=1"
 var fr=document.getElementById("ifr")

 fr.src=to+"&WIN=IFR"
 var wd=InnerWidth(self)
 var hg=InnerHeight(self) 

 fr.style.left=0.01*wd
 fr.style.width=0.96*wd
 fr.style.height=0.9*hg
 fr.style.top=0.05*hg+document.body.scrollTop
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function ClickPar(el,par)
{
 if ( oldel !== null && oldel !== undefined )
 {
  oldel.style.backgroundColor=oldbgcolor
 }

 oldbgcolor=el.style.backgroundColor
 oldel=el
 el.style.backgroundColor="yellow"

 ShowItemCard(par,'ifr',self,'&BACK=1')
}

function GetTblPrt()
{ 
 return document.getElementById("TblPrt")
} 

function InsertRow(cd)
{
 //alert("cd="+cd)
 var tb=GetTblPrt()
 var sh=0;
 for (var i=1; i<tb.rows.length; i++)
 {
  //if (+cd===+GetCdI(i)) { sh=i; break; }
  if (cd===GetCdI(i)) { sh=i; break; }
 }
 //alert("sh="+sh)
 if (sh==0 ) return;
 if ( tb.rows[sh] === null ) return;
 var nm=document.getElementById("name"+cd)
 if (nm===null || nm=== undefined ) return ;
 var nmv=nm.value
 if (nmv.length<2) 
 { MsgA("FILLITEMNAME"); nm.focus();return; }

 var colj=tb.rows[sh].cells.length
 InsRowSh(sh+1,colj)
}
 //alert("colj="+colj) 

function InsRowSh(sh1,colj,sm)
{ 
 var tb=GetTblPrt()
 var tr=tb.insertRow(sh1)
 var td;

 for (var j=0; j<colj; j++)
 { tr.insertCell(0) ; }

 for (var j=0; j<colj; j++)
 { tr.cells[j].innerHTML="&nbsp;" }
 ;
 var a="<m:out expr='$G(%ARG("CDKV"))' />"
 a=<m:serverExec expr='W $$NEWCOD^W3PRTIDK(A)' varName='A' varValue='a' />

 tr.cells[1].innerHTML='<input type="text" id="newcd" size="8" maxlength="14" value="'+Trim(a) + '" onChange="InpCd(this)" onFocus="this.select()" />' ;

 a='<input type="button" name="submcd" id="submcd" style="<m:out expr='$$FONTFM^W3CSS' />;color:green" value="<m:out expr='$$^%W1DICT("GO")' />" onClick="NewLine('+sh1+')" />'

 <m:if expr='$D(@$$^W3GL("PAR"))' >
  a=a+'&nbsp;<input type="button" name="delcd" id="delcd" style="<m:out expr='$$FONTFM^W3CSS' />;color:red" value="<m:out expr='$$^%W1DICT("DELETE")' />" onClick="DelRow('+sh1+')" />'
  a=a+'&nbsp;<input type="button" name="copycd" id="copycd" style="<m:out expr='$$FONTFM^W3CSS' />;color:blue" value="<m:out expr='$$^%W1DICT("COPY")' />" onClick="CopyRow('+sh1+')" />'
 </m:if>
 //alert("a="+a)
 tr.cells[2].innerHTML=a
 tr.cells[2].style.width="22%"

 var newcd=document.getElementById("newcd")

 if (newcd !== null && newcd !== undefined)
 { 
  if ( GetVl("fastadd") == '1' )
  {
   NewLine(sh1)
   return
  } 
  <%@ include file="w4kbabcfoc.jsp" %>
  newcd.focus();
 }
}

function NewCode(sh1)
{
 var tb=GetTblPrt()
 var tr=tb.rows[sh1]
 var a=""
 var a1=<m:serverExec expr='W $$NEWCOD^W3PRTIDK' varName='A' varValue='a' />
 document.getElementById("newcd").value=Trim(a1)
}

function DelRow(sh1)
{
 var tb=GetTblPrt()
 tb.deleteRow(sh1)
} 

function CopyRow(sh1)
{
 var tb=GetTblPrt()
 var a='<m:out expr='$$^%W1DICT("COPYFROM")' />&nbsp;'
 a=a+'<input type="text" size="5" maxlength="8" name="copyfrom" id="copyfrom" />&nbsp;'
 a=a+'<input type="button" value="<m:out expr='$$^%W1DICT("GO")' />"'
 a=a+' onClick="CopyFrom('+sh1+')" />'
 tb.rows[sh1].cells[2].innerHTML=a
 setTimeout(function(){GetId("copyfrom").focus()},300)
} 

var newname ;
var a=1

function CopyFrom(sh1)
{
 var cdfrom=GetVl("copyfrom")
 var lnfrom=GetICd(cdfrom)
 //alert("lnfrom="+lnfrom+"  sh1="+sh1+"  cdfrom="+cdfrom)
 if (lnfrom < 0 ) 
  { MsgA("COPYCODEISWRONG") ;
    var a=GetId("copyfrom")
    if (a == undefined || a == null ) return;
    a.select(); a.focus();
    return;
  }

 NewLine(sh1,cdfrom)
}

function NewLine(sh1,cdfrom)
{
 if (typeof cdfrom == 'undefined' ) cdfrom='';
 var tb=GetTblPrt()
 var tr=tb.rows[sh1]
 var cd=document.getElementById("newcd").value
 cd=ClearScanCode(cd)
 if ( cd == "" )
  { MsgA("NOTITEMCODE"); return ; }

 var prm="w3prtidk.NewLine;"+cd+";"+cdfrom
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CHKCD^W3PRTIDK(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 if (+a>0) { MsgA("ITEMEXIST"); return ; }

 for (var i=1; i< tb.rows.length; i++)
 {
  if (cd === GetCdI(i) && i !== sh1)
    { MsgA("ITEMEXIST"); return ; }
 }

 //alert("cd="+cd+"  sh1="+sh1)
 var tdi=0
 tr.cells[tdi].style.textAlign="center"
 var a='<span style="font-size:<m:out expr='$$^W3FSZ' />;color:green;cursor:pointer" onClick="InsertRow(\''+cd+'\')" > + </span><br /><span style="color:red;cursor:pointer;font-size:<m:out expr='$$^W3FSZ(18)' />" onClick="DeleteRow('+cd+')" > - </span>'
 tr.cells[tdi].innerHTML=a

 tdi=tdi+1
 tr.cells[tdi].style.textAlign="right"
 tr.cells[tdi].style.color="grey"
 tr.cells[tdi].innerHTML='&nbsp;'+cd+'&nbsp;'

 tdi=tdi+1
 tr.cells[tdi].style.textAlign="center"
 var vl=""
 if (cdfrom !=='')
  { vl=GetVl("name"+cdfrom) }
 //tr.cells[tdi].innerHTML='<input id="name'+cd+'" type="text" size="24" maxlength="<m:out expr='$$MAXITNAME^W3PRM' />" value="'+vl+'" onChange="OnChange('+cd+')" />'

 prm="w3prtidk.NewLine;"+cd
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$ITEMNAME^W3PRTIDK(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 tr.cells[tdi].innerHTML=a

 tdi=tdi+1
 tr.cells[tdi].style.textAlign="center"
 vl=""
 if (cdfrom !=='')
  { vl=GetVl("mh"+cdfrom) }

 var inpmh=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$INPMH^W3PRTIDK(PRM)' varName='PRM' varValue='prm' /> 
 inpmh=Trim(inpmh)
 //tr.cells[tdi].innerHTML='<input type="text" id="mh'+cd+'" size="6" maxlength="7" value="'+vl+'" onChange="OnChange('+cd+')" />'
 tr.cells[tdi].innerHTML=inpmh

 tdi=tdi+1
 tr.cells[tdi].style.textAlign="center"
 vl=""
 if (cdfrom !=='')
  { vl=GetId("desc"+cdfrom).innerHTML }
 var wdd=30
 if ( NoShowDesc() ) wdd=9
 tr.cells[tdi].innerHTML='<textarea id="desc'+cd+'" cols="'+wdd+'" rows="3" style="font-size:<m:out expr='$$^W3FSZ(11)' />;<m:out expr='$$FONTFM^W3CSS' />" onChange="OnChange('+cd+')" >'+vl+'</textarea>' ;

 <m:if expr='$G(%ARG("CSR"))'>
 tdi=tdi+1
 tr.cells[tdi].style.textAlign="center"
 var white="rgb(255, 255, 255)"
 var black="rgb(0, 0, 0)"
 var bgclr=white
 var clr=black
 if (cdfrom !=='')
 {
  //a=<m:serverExec expr='W $$CEVA^W4P(CD)' varName='CD' varValue='cdfrom' />
  //alert("a="+a)
  bgclr=GetId("itclr"+cdfrom).style.backgroundColor
  clr=GetId("itclr"+cdfrom).style.color
 }

 tr.cells[tdi].innerHTML='<div id="itclr'+cd+'" style="text-align:center;width:100%;height:100%;background-color:'+bgclr+';color:'+clr+';font-weight:bold;cursor:pointer" onClick=\'ItemColor(event,"'+cd+'")\'>Preview</div>' ;

 tdi=tdi+1
 tr.cells[tdi].style.textAlign="center"
 if (cdfrom !=='')
 { vl=GetId("weight"+cdfrom).checked 
   var weightchecked=""
   if ( vl ) { weightchecked=" checked='checked' "}
 }

 tr.cells[tdi].innerHTML='<input type="checkbox" '+weightchecked+' id="weight'+cd+'" onChange="OnChange('+cd+')" />'
 </m:if>

 <m:if expr='+$G(%ARG("NOPICTURES"))=0' >
  tdi=tdi+1
  tr.cells[tdi].innerHTML='&nbsp;'
 </m:if>

 tdi=tdi+1
 tr.cells[tdi].style.textAlign="center"
 var a='<m:exec expr='N GRSEL,GRSELPAR,N,NEWPRT S GRSEL=$G(%ARG("CDKV")),GRSELPAR="",NEWPRT="" D GROUP^W3PRTIDK' />';

 var prm="w3prtidk.NewLine;"+cd+";<m:out expr='$G(%ARG("CDKV"))' />"
 //alert("prm="+prm)
 var a1=<m:serverExec expr='N A S PRM=$$^W4PRMSRV(PRM) S A=$$SUBGR^W3PRTIDK(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 a1=Trim(a1)
 //alert("a1="+a1)
 if ( a1=="<PUSTO>") a1=""

 var b=' id="gr'+cd+'" onChange="OnChangeGr('+cd+')" '

 a='<select '+b+Parse(a,"<select",2,2)
 a=a+" "+a1

 <m:if expr='$G(%ARG("CSR"))' >
  var prn=<m:serverExec expr='W $$PRINTER^W3PRTIDK(CD)' varName='CD' varValue='cd' />
  a=a+" "+prn
 </m:if>

 tr.cells[tdi].innerHTML=a
 if ( cdfrom !=="" )
 {
  var fromprinter=GetId("printer"+cdfrom)
  var toprinter=GetId("printer"+cd)
  if ( fromprinter !== undefined && fromprinter !== null && toprinter !== undefined && toprinter !== null )
  {
   GetId("printer"+cd).value=GetId("printer"+cdfrom).value
  }
 }

 tdi=tdi+1
 tr.cells[tdi].style.textAlign="center"
 tr.cells[tdi].innerHTML='<input name="show" type="checkbox" id="show'+cd+'" checked="checked" onChange="OnChange('+cd+')" />'

 tdi=tdi+1
 tr.cells[tdi].style.textAlign="center"
 tr.cells[tdi].innerHTML='<input name="chn" id="chn'+cd+'" type="checkbox" disabled="disabled" checked="checked" />'

 <%@ include file="w4kbabcfoc.jsp" %>

 newname=document.getElementById("name"+cd)
 if (newname !== null && newname !== undefined)
  { setTimeout (function(){newname.focus()},300) }
}

function DeleteRow(cd)
{
 cd=cd+""
 var tb=GetTblPrt()
 var sh=0;
 for (var i=1; i<tb.rows.length; i++)
 {
  //if (+cd===+GetCdI(i)) { sh=i; break; }
  //alert(" cd="+cd+"  GetCdI="+GetCdI(i)) 
  if (cd===GetCdI(i)) { sh=i; break; }
 }
 //alert("sh="+sh)
 if (sh==0 ) return;
 if ( tb.rows[sh] === null ) return;
 var bgclr=Parse("<m:out expr='$$BGTB^W3CSS($$COLOR^W3CSS)' />",":",2,2)
 if ( NoShow(cd) ) bgclr="pink"
 for ( var j=1; j< tb.rows[sh].cells.length ; j++ )
 { if ( tb.rows[sh].cells[j].style.backgroundColor=="red" )
    {
      tb.rows[sh].cells[j].style.backgroundColor=bgclr
    }
   else { tb.rows[sh].cells[j].style.backgroundColor="red" ; OnChange(GetCdI(sh)); }
 }
 cd=cd+""
 var a=<m:serverExec expr="D DELROW^W3PRTIDK(CD) W 1" varName="CD" varValue="cd" />
} 

function ShowBorder(par)
{
 SetBorder("OLDPAR","")
 setCookie("OLDPAR"+GetJB(),"link"+par,1)

 GetId("link"+par).style.border="red 1px solid"
}

function ShowLink(par,sug)
{

 var to=""
 var el=GetId("link"+par)
 
 ShowBorder(par)
 var vl=GetVl("link"+par)
 //alert("par="+par+" vl="+vl)
 setCookie("RELOAD"+GetJB(),1,1)
 SaveScrollY(self,'PRTIDK')

 if ( vl == '.5' )
 { 
  var cdfrom=prompt(Txt4Msg("COPYFROM"))
  if ( cdfrom == null) return 
  if ( cdfrom == "") return 
  var prm='w3prtidk.ShowLink;'+cdfrom
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $D(@$$^W3GL("PAR")@(PRM))' varName='PRM' varValue='prm' />
  a=Trim(a)
  if ( +a == 0 ) 
  { 
    MsgI("CODENOTEXIST")
    return
  }

  prm='w3prtidk.ShowLink-2;'+cdfrom+";"+par
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D COPYLINK^W3PRTIDK($P(PRM,";"),$P(PRM,";",2)) W $$SELLINK^W4PARLNK($P(PRM,";",2))' varName='PRM' varValue='prm' />
  a=Trim(a)
  GetId("link"+par).innerHTML=a
  return
 }

 var hdtbl=GetId("hdtbl",parent.hd)

 <m:if expr='$$^W4ELPOS' >
 if ( hdtbl !== null && hdtbl !== undefined && +vl>0 )
  {
    hdtbl.style.display = "none"
  }
</m:if>

 if ( vl == '1' || vl== '2')
  { 
   to="w3treeed.jsp?JB="+GetJB()+"&PARENT="+par+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&FIRST=1"
   if ( vl=='2' ) to=to+"&EZT=1"
 
  }

 if ( vl == '3' )
  {
    to="w3ptsed.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&GRADD=0&NEW=1&MAIN="+par
  }

 if ( vl == '5' )
  {
    to="w3ptsed.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&GRADD=1&NEW=1&MAIN="+sug
  }

 if ( vl == '6' )
  {
    to="w3phred.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&GRADD=0&NEW=1&MAIN="+par
  }

 if ( vl == '7' )
  {
    var d=new Date()
    to="w4ezmed.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&NEW=1&MAIN="+par+"&PRKUP=2&TIME="+d.getSeconds()
  }


  if ( to == "" )
  {
    MsgI("NODATA!")
    return
  }

  CallIfr(to,"ifrmsg",self,10,"95%","95%","1%",10,'0')
}

function ShowPrinters(el,ev)
{ 
 var to=""
 var Y=ParseTxt(GetMouseXY(ev),";",2,2)
 var top=+Y-90
 var divprn=GetId("divprn")
 divprn.style.top=top+"px"
 divprn.style.left="400px"
 divprn.style.visibility="visible"
 //alert("top="+top+" Y="+Y)
 //CallIfr(to,"ifr",self,10,"250","300","400",+top+"")
}

function ClosePrinters()
{ 
 GetId("divprn").style.visibility="hidden"
}

function NoShowDesc()
{
 var short=GetId("showdescshort")
 if ( short == null || short == undefined ) return true 
 if ( short.checked ) return true
 return false
}

function ReView()
{
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&SHOWPRT")
 hrf=hrf+"&SHOWPRT="+GetVl("showprt")
 self.location.replace(hrf)
}

function ShowPrt()
{

 var tb=GetTblPrt()
 var i,cd; 
 if ( NoShowDesc() ) 
 {
   for ( i=1 ; i<tb.rows.length ; i++ )
   {
    cd=GetCdI(i)
    GetId("desc"+cd).cols="5"
   }
 }

 if ( !NoShowDesc() ) 
 {
   for ( i=1 ; i<tb.rows.length ; i++ )
   {
    cd=GetCdI(i)
    GetId("desc"+cd).cols="30"
   }
 }
}

function NoShow(cd)
{
 if ( GetId("show"+cd).checked == false ) return true
 return false 
}

function OnChangeShow(cd)
{
 OnChange(cd)

 if ( NoShow(cd) ) 
 { 
  GetId("tr"+cd).style.backgroundColor="pink"
 }
 else { GetId("tr"+cd).style.backgroundColor="white" }
}

function OnChangeGr(cd)
{
 var subgr=GetId("subgr"+cd)
 if ( subgr !== null && subgr !== undefined ) subgr.value=0
 OnChange(cd)
}

function OnChange(cd)
{
 var chn=document.getElementById("chn"+cd)
 if (chn==null || chn== undefined ) return;
 chn.checked=true
}

function GetCdI(i)
{ 
 var tb=GetTblPrt()
 if (tb===null || tb===undefined) return -1
 var cdel=tb.rows[i].cells[1];
 if (cdel===null || cdel===undefined) return -1;
 var cd=cdel.innerHTML;
 cd=ParseTxt(cd,"<",1,1) 
 if ( cd.indexOf("&nbsp;")>-1 ) { cd=cd.replace(/\&nbsp\;/g,"") ;} 
 return cd
}

function GetICd(cd)
{ 
 cd=Trim(cd)
 var tb=GetTblPrt() ;
 if (tb===null || tb===undefined) return -1 ;
 var i,cdi,cdel ;
 for (i=1; i<tb.rows.length; i++)
 {
  cdel=tb.rows[i].cells[1];
  if ( cdel !== null && cdel !== undefined )
  {
   cdi=cdel.innerText
   cdi=ClearNum(cdi)
   //alert("cd="+cd+" cdi="+cdi)
   if (cd == cdi) return i; 
  }
 }
 return -1;
}

function OnLoad()
{
 //alert("OnLoad")
 var tb=GetTblPrt()
 if (tb===null || tb===undefined) return;
 
 var Rows=w1prcgVisRows(tb)
 //alert("Rows="+Rows)
 if (Rows >1 )
 { 
   var Y=getCookie('PRTIDK'+GetJB())
   if ( Y !== null && Y !== undefined && Y !== "" )
   {
    SetScrollY('PRTIDK')
    SetBorder('OLDPAR','red')
   }
   else
   {
    SetScrollY()
   }
 }

 if (Rows == 1 )
 {
  var colj = tb.rows[0].cells.length
  InsRowSh(1,colj)
 }

 InputClickListener('CHNPRT',tb)
}

function CloseColor()
{
 GetId("ifrcolor").style.visibility="hidden"
}

function Tree11(par)
{
  var divtree=GetId("divtree"+par)
  if ( divtree !== null  && divtree !== undefined )
  {
   var ezm=GetId("ezm"+par)
   if ( ezm !== null && ezm !== undefined )
   {
    if ( ezm.checked ) 
    {
     divtree.style.visibility = "hidden"
     return
    } 
    else { divtree.style.visibility = "visible" }
   }
  }
}

function CreateTree(par)
{
  var to="w4ezmed.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&PRKUP=1&NEW=1&MAIN="+par
  //alert("to="+to)
  CallIfr(to,"ifr",self,10,"90%","90%","5%","5%")
} 

function ShowTree(par)
{
 CreateTree(par)
} 

</script>
</script>
</head>

<body onLoad="OnLoad()" 
<m:if expr='$$1024^W4WDSCR&$$PICIT^W4PRM'>
 style="width:1200px;overflow:visible"
</m:if>
>
<script>
 var nomovetip=true
</script>
<%@ include file="w1toltip.jsp" %>

<m:exec expr='D ^W3PRTIDK' />

<iframe id="ifr" class="ifr"></iframe>
<iframe id="ifrcolor" class="ifr"></iframe>
<iframe id="ifrmsg" class="ifr"></iframe>

<div id="divprn" style="top:0;width:200px;height:300px;visibility:hidden;position:absolute;background-color:lightyellow;color:black;border:1px solid black">
 <m:exec expr='D ^W4PRNLST' />
</div> 

</m:session>
</body>
</html>




