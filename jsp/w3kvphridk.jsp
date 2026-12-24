<html>
<head>

<title>Items Groups houers table</title>

<!-- ---------------- W3KVPHRIDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS K ^TMPLAST(JB)" />
<m:if expr="$G(MSD)" >
  <m:exec expr='D PUT^%W1PRM("MSD",MSD)' />
</m:if>

<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1procg.jsp" %>

function SetChn()
{
 setCookie("w3kvphr"+GetJB(),1,1) 
} 

function GetTblPrt()
{ 
 return document.getElementById("TblPrt")
} 

function OnChange(cd)
{
 var chn=document.getElementById("chn"+cd)
 if (chn==null || chn== undefined ) return;
 chn.checked=true
 SetChn()
 GetId("tr"+cd).style.backgroundColor="lightblue"
}

function GetCdI(i)
{ 
 var tb=GetTblPrt()
 if (tb===null || tb===undefined) return -1
 var cdel=tb.rows[i].cells[0];
 if (cdel===null || cdel===undefined) return -1;
 var cd=cdel.innerHTML;
 if ( cd.indexOf("&nbsp;")>-1 ) { cd=cd.replace(/\&nbsp\;/g,"") ;} 
 return cd
}

function GetICd(cd)
{ 
 var tb=GetTblPrt() ;
 if (tb===null || tb===undefined) return -1 ;
 var i,cdi,cdel ;
 for (i=1; i<tb.rows.length; i++)
 {
  cdel=tb.rows[i].cells[0];
  if ( cdel !== null && cdel !== undefined )
  {
   cdi=cdel.innerHTML;
   if ( cdi.indexOf("&nbsp;")>-1 ) { cdi=cdi.replace(/\&nbsp\;/g,"") ;} 
   if (cd==cdi) return i; 
  }
 }
 return -1;
}

function OnLoad()
{
 //alert("load")
 if ( InnerWidth() < 1300 )
 {
  ChangeFontSize(-1,self)
 }
 var tb=GetTblPrt()
 if (tb===null || tb===undefined) return;
 if (tb.rows.length >1 )
 { 
  SetScrollY()
 }
}

</script>
</head>

<body onLoad="OnLoad()">
<m:exec expr='D ^W3KVPHR' />
</m:session>
</body>
</html>




