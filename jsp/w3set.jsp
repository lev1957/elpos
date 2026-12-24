<html>
<head>
<title>Create & update groups table</title>
<!-- ---------------- W3SET.JSP --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" />

<script>

<m:exec expr='D PARSE^%W1JS,LEN^%W1JS,CLRNMB^%W1JS' />

<%@ include file="w1procg.jsp" %>
<%@ include file="w1tbl.jsp" %>


function GetSh(nset)
{
 var tb=GetId("TblSet");
 var i,cd;
 for (i=1; i<tb.rows.length; i++ )
 {
   cd=tb.rows[i].cells[0].innerHTML
   cd=ParseTxt(cd,"&nbsp;",2,2)
   //alert("cd="+cd+" nset="+nset)
   if (cd == nset ) return i
 }
 return 0
}

function ShowSet(nset,opn,prm)
{
 //alert("nset="+nset+"  opn="+opn)
 if (typeof prm=='undefined' ) prm=""
 SaveScrollY(self,"SYSS");
 var cur=nset
 if (opn==0) cur=0
 var prm="&CUR="+cur
 parent.ShowSet(0,prm)
}

function GetFld(st,i)
{
 var fld=ParseTxt(st,";",i,i) 
 if (fld==="") fld="&nbsp;"
 return fld;
}

function OnLoad()
{
 <m:if expr='+$G(%ARG("PARENT"))=0' >
  var par=parent.document.getElementById("parent").value
  if ( +par>0 )  
  {
   ShowSet(1,"")
  }
 </m:if>
 SetScrollY('SYSS')
}

</script>
</head>

<body onLoad="OnLoad()">
<m:exec expr='D ^W3SET' />
</m:session>
</body>
</html>











