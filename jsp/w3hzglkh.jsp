<html>
<!-- -------------------- w3hzglkh.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
  <m:setSessionId expr='$$^%W1SsID("W3HZGLKH")' />
</m:if>
<m:exec expr='D INIT^W3HZGLK' />

<style>
 td {font-size:<m:out expr='$$^W3FSZ(11)'/> }
</style>
<script>

<%@ include file="w1procg.jsp" %>

var cnt=0
var sec=0 

function AddCnt()
{
 cnt=cnt+1
 return cnt
}

function Search()
{
 to="w3hzglk.jsp"

 var vld='0'
 var valel=document.getElementsByName("valid")
 if ( valel[0].checked ) vld='1' 
 if ( valel[1].checked ) vld='2' 
 ;
 var to=to+"?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />"
 to=to+"&SUGL="+GetVl("group")
 to=to+"&MELKH="+GetVl("melkh")
 to=to+"&ADLKH="+GetVl("adlkh")
 to=to+"&LKH1="+U2L(GetVl("lkhname"))
 to=to+"&COMP="+GetVl("comp")
 to=to+"&TZ="+GetVl("tz")
 to=to+"&CITY="+GetVl("city")
 to=to+"&TEL="+GetVl("tel")
 to=to+"&ADVSEARCH=<m:out expr='$G(%ARG("ADVSEARCH"))' />"
 to=to+"&VALID="+vld
 to=to+"&CREDONLY="+GetVl("credonly")

 var tbl=GetId("TblCol")

 if (tbl== undefined || tbl == null ) return ;
 var ch,tx

 for ( i=1; !(i > tbl.rows.length); i++)
 {
  ch=GetId("col"+i)
  if ( ch !== null && ch !== undefined )
  {
   if (!ch.checked) { to=to+"&NOCOL"+i+"=1" }
  }
 }

 PutHrf("HRFL",HrefWithoutFirst(self))
 //alert(to)
 var st='<p>&nbsp;</p><div style="text-align:center;font-size:<m:out expr='$$^W3FSZ(14)' />">WAIT ...</div>'
 document.writeln(st)
 setTimeout(function(){self.location.replace(to)},500)

}

function Back()
{
 <m:if expr='$$DLVWEB^W4DLVCSR!$$ONLINE^W4DLVCSR'>
 var to="w3stam.jsp?JB="+GetJB()
 self.location.replace(to)
 return
 </m:if>

 if ( BackHref("HRADVS") ) return
 if ( BackHref("HRFHB") ) return

 parent.hd.document.getElementById("customers").selectedIndex=0
 parent.hd.Stam()
 return

}

function OnLoad()
{
}

</script>
</head>
<body onLoad='OnLoad()'>
<div align="center">

 <m:exec expr='D ^W3HZGLKH' />

 <br />
 <hr>
 <br />
 <span style="<m:out expr='$$FONTFM^W3CSS' />;font-size:<m:out expr='$$^W3FSZ(14)' />;color:red" ><m:out expr='$$^%W1DICT("SIGNCOLUMNSFORSHOW")' /></span>
 <br />
 <table id="TblCol" dir="<m:out expr='$$^%W1DIR' />" style="<m:out expr='$$FONTFM^W3CSS' />;font-size:<m:out expr='$$^W3FSZ(12)' />;font-weight:bold" >
  <m:exec expr='D COL^W3HZGLK' />
 </table>
 <br />
 <hr>
 <div dir="<m:out expr='$$^%W1DIR' />" >
  <input type="button" style="color:green" value="<m:out expr='$$^%W1DICT("SHOW")' />" onClick="Search()" >
  &nbsp;&nbsp;
  <input type="button" style="color:red" value="<m:out expr='$$^%W1DICT("BACK")' />" onClick="Back()" >
 </div>
</div>  
</m:session>
</body>
</html>


















































































































































































