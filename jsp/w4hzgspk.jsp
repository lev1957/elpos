<html>
<!-- -------------------- w4hzgspk.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
  <m:setSessionId expr='$$^%W1SsID("W4HZGSPK")' />
</m:if>
<m:exec expr='D INIT^W4HZGSPK' />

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
 to="w4hzgsp.jsp"
 var to=to+"?JB="+GetJB()
 to=to+"&SPK="+GetVl("spk")
 to=to+"&SPK1="+U2L(GetVl("spkname"))
 to=to+"&CITY="+GetVl("city")
 to=to+"&TEL="+GetVl("tel")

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

 PutHrf("HRFHB-S",HrefWithoutFirst(self))
 self.location.replace(to)

}

function Back()
{
 if ( BackHref("HRFBMLT") ) { return; }
 if ( BackHref("HRFB") ) return

}

function OnLoad()
{
}

</script>
</head>
<body onLoad='OnLoad()'>
 <div align="center">
 <m:exec expr='D ^%W1HD("SUPPLLIST")'/>

 <table dir="<m:out expr="$$^%W1DIR" />" padding="1px" border="0" width="100%" style="font-size:<m:out expr='$$^W3FSZ(12)' />;color:black;font-weight:bold;<m:out expr='$$FONTFM^W3CSS' />" >
   <tr>
     <td><m:out expr='$$^%W1DICT("SPKNUMBER")' /></td>
     <td><input type="text" size="10" maxlength="12" id="spk" ></td>
     <td><m:out expr='$$^%W1DICT("SPKNAME")' /></td>
     <td><input type="text" size="16" maxlength="22" id="spkname" ></td>
     <td><m:out expr='$$^%W1DICT("CITY")' /></td>
     <td><m:exec expr='D SELCITY^W4HZGSPK' /></td>
     <td><m:out expr='$$^%W1DICT("TEL")' /></td>
     <td><input type="text" size="10" maxlength="12" id="tel" ></td>
   </tr>
 </table>

 <br />
 <hr>
 <br />
 <span style="<m:out expr='$$FONTFM^W3CSS' />;font-size:<m:out expr='$$^W3FSZ(14)' />;color:red" ><m:out expr='$$^%W1DICT("SIGNCOLUMNSFORSHOW")' /></span>
 <br />
 <table id="TblCol" dir="<m:out expr='$$^%W1DIR' />" style="<m:out expr='$$FONTFM^W3CSS' />;font-size:<m:out expr='$$^W3FSZ(12)' />;font-weight:bold" >
  <m:exec expr='D COL^W4HZGSPK' />
 </table>
 <br />
 <hr>
 <div dir="<m:out expr='$$^%W1DIR' />" >
  <input type="button" value="<m:out expr='$$^%W1DICT("SHOW")' />" onClick="Search()" >
  &nbsp;&nbsp;
  <input type="button" style="color:red" value="<m:out expr='$$^%W1DICT("BACK")' />" onClick="Back()" >
 </div>
</m:session>
</body>
</html>


















































































































































































