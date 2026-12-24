function InsertRow(cd,tb)
{
 //alert("cd="+cd)
 var sh=0;
 for (var i=1; i<tb.rows.length; i++)
 {
  if (+cd===+GetCdI(i,tb)) { sh=i; break; }
  if (cd===GetCdI(i,tb)) { sh=i; break; }
 }
 //alert("sh="+sh)
 if (sh==0 ) return;
 if ( tb.rows[sh] === null ) return;

 var colj=tb.rows[0].cells.length

 InsRowSh(sh+1,colj,tb)
}


function InsRowSh(sh1,colj,tb)
{ 
 var tr=tb.insertRow(sh1,tb)
 var td;

 for (var j=0; j<colj; j++)
 { tr.insertCell(0) ; }

 for (var j=0; j<colj; j++)
 { tr.cells[j].innerHTML="&nbsp;" }
 ;

 tr.cells[1].innerHTML='<input type="text" id="newcd" size="7" maxlength="7" value="'+a + '" onFocus="this.select()" />' ;

 a='<input type="button" name="submcd" id="submcd" style="<m:out expr='$$FONTFM^W3CSS' />;color:green" value="<m:out expr='$$^%W1DICT("GO")' />" onClick="NewLine('+sh1+')" />'

 tr.cells[2].innerHTML=a
 var newcd=document.getElementById("newcd")
 if (newcd !== null && newcd !== undefined)
  { newcd.focus(); }
}


function NewCode(sh1,tb)
{
 var tr=tb.rows[sh1]
 var a=""
 document.getElementById("newcd").value=""
}


function DelRow(sh1,tb)
{
 tb.deleteRow(sh1)
} 


function CopyRow(sh1,tb)
{
 var a='<m:out expr='$$^%W1DICT("COPYFROM")' />&nbsp;'
 a=a+'<input type="text" size="5" maxlength="8" name="copyfrom" id="copyfrom" />&nbsp;'
 a=a+'<input type="button" value="<m:out expr='$$^%W1DICT("GO")' />"'
 a=a+' onClick="CopyFrom('+sh1+')" />'

 tb.rows[sh1].cells[2].innerHTML=a

 setTimeout(function(){GetId("copyfrom").focus()},300)
} 

var newname ;
var a=1


function CopyFrom(sh1,tb)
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

 NewLine(sh1,cdfrom,tb)
}


function DeleteRow(cd,tb)
{
 var sh=0;
 for (var i=1; i<tb.rows.length; i++)
 {
  if (+cd===+GetCdI(i,tb)) { sh=i; break; }
  if (cd===GetCdI(i,tb)) { sh=i; break; }
 }

 //alert("sh="+sh)

 if (sh==0 ) return;
 if ( tb.rows[sh] === null ) return;

 var bgclr=Parse("<m:out expr='$$BGTB^W3CSS($$COLOR^W3CSS)' />",":",2,2)

 for ( var j=1; j< tb.rows[sh].cells.length ; j++ )
 {
   if ( tb.rows[sh].cells[j].style.backgroundColor=="red" )
    {
      tb.rows[sh].cells[j].style.backgroundColor=bgclr
    }
   else 
    {
          tb.rows[sh].cells[j].style.backgroundColor="red" ;
          OnChange(GetCdI(sh,tb));
    } 
 }

 cd=cd+""
 
 // var a=<m:serverExec expr="D DELROW^W3PRTIDK(CD) W 1" varName="CD" varValue="cd" />
} 


function OnChange(cd)
{
 var chn=document.getElementById("chn"+cd)
 if (chn==null || chn== undefined ) return;
 chn.checked=true
}


function GetCdI(i,tb)
{ 
 if (tb===null || tb===undefined) return -1
 var cdel=tb.rows[i].cells[1];
 if (cdel===null || cdel===undefined) return -1;
 var cd=cdel.innerHTML;
 if ( cd.indexOf("&nbsp;")>-1 ) { cd=cd.replace(/\&nbsp\;/g,"") ;} 
 return cd
}

function GetICd(cd,tb)
{ 
 if (tb===null || tb===undefined) return -1 ;

 var i,cdi,cdel ;
 for (i=1; i<tb.rows.length; i++)
 {
  cdel=tb.rows[i].cells[1];
  if ( cdel !== null && cdel !== undefined )
  {
   cdi=cdel.innerHTML;
   if ( cdi.indexOf("&nbsp;")>-1 ) { cdi=cdi.replace(/\&nbsp\;/g,"") ;} 
   if (cd==cdi) return i; 
  }
 }
 return -1;
}





