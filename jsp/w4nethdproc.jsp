<!-- --------------------- W4NETHDPROC.JSP --------------------- -->

function GetStam()
{
 return "w3stam.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />"
}

function Stam()
{
 parent.bd.location.replace(GetStam())
}

function TdChangeColor(nomtd)
{
 var t=GetId("menu")
 var i
 if ( t== null || t== undefined) return ;
 for ( i=0 ; i < t.rows[0].cells.length ; i++ )
  {
   if ( i== nomtd)
    {
     t.rows[0].cells[i].style.borderBottom="2px solid <m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)' />"
    }
    else
    {
     t.rows[0].cells[i].style.borderBottom="0px"
    }
  }
}

function ToNetSalesReport()
{
  if (!CheckStatus()) return ;
  var rep=document.getElementById("reports")

}

var cnt=0
var sec=0 

function AddCnt()
{
 cnt=cnt+1
 return cnt
}

function Password()
{
 var p=document.getElementById("pswid")
 if (p===null) return null;
 if (p===undefined) return null;
 return Clear(p.value)
}


function CheckPassword()
{
   var psw=Password()
   if ( psw === null || psw === undefined) { return 0;}
   if ( psw === '') return 0.1
   var pswsis='<m:out expr='$$PSW^W3MSDR($G(%ARG("MSDR")))' />'
   if ( psw !== pswsis ) return 0.2
   //alert("ok")
   var a=<m:serverExec expr='D PUT^%W1PRM("PSW",PSW) W 1' varName='PSW' varValue='psw' />
   return psw
}

function PswFocus()
{
 var p=document.getElementById("pswid")
 if (p===null) return ;
 if (p===undefined) return ;
 p.select(); p.focus();
}

function Exit()
{
 BackHref("HREFMAIN",parent)
}




