<html>
<head>
<title>Create & update table</title>
<!-- ---------------- W4RPRABS1 --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4RPRABS1" D ^%W1ARG,^W3CSS' />

<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1proc.jsp" %>

function ColJ()
{
 return Tbl().rows[0].cells.length
}

function Tbl()
{
 return GetId("Tbl")
}

function GetNom(i)
{
 var tb=Tbl()
 var tr=tb.rows[i]
 if ( tr == null || tr == undefined ) return ""
 if ( tr.id == null || tr.id == undefined ) return ""
 var trid=tr.id
 return trid.substr(4)
}

function ChangeCause(Id)
{
  var tsid="tshl"+Id
  var cmid="cmnt"+Id
  var vl=GetVl("cause"+Id)
  //alert("Id="+Id+" vl="+vl)
  if ( vl == '' || vl == '0' )
   {
     GetId(tsid).disabled=true;
     GetId(tsid).style.color="grey"
     GetId(tsid).value=0
     GetId(cmid).disabled=true;
     GetId(cmid).style.color="grey"
     return
   }

   GetId(tsid).disabled=false
   GetId(tsid).select()
   GetId(tsid).style.color="black"
   GetId(cmid).disabled=false
   GetId(cmid).style.color="black"
   return
}

function Back()
{
 if ( BackHref("HRFABS") ) return

 var to="w4rprabs.jsp?JB="+GetJB()
 self.location.replace(to)
}

function Save()
{
 var tbl=Tbl()
 var dt,cause,prm="" 
 for ( i=1 ; i < tbl.rows.length ; i++ ) 
 {
   dt=tbl.rows[i].id
   cause=GetVl("cause"+dt)
  if ( cause !== "" && cause !==" " )
  { 
   prm=prm+dt+"~"+GetVl("cause"+dt)+"~"+GetVl("tshl"+dt)+"~"+GetVl("cmnt"+dt)+";"
  }
 }
 prm=prm.substr(0,prm.length-1)
 //alert("prm="+prm)
 var a=<m:serverExec expr='D SAVE^W4RPRAB1(PRM) W 1' varName='PRM' varValue='prm' />
 MsgA("SAVED")
 Back()
}

function OnLoad()
{
}

</script>
</head>

<body onLoad="OnLoad()">
<m:exec expr='D ^W4RPRAB1' />
</m:session>
</body>
</html>





