
<html>
<!--   ------------------- w3hzmenu.jsp -------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG S JBOLD=$G(JB) K:$G(%ARG("NEWPAGE")) JB,%ARG("JB")' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>
<m:exec expr='S JSP="W3HZMENU" D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD")) D:$D(%ARG("PR800")) PUT^%W1PRM("PR800",%ARG("PR800"))' />
<m:exec expr="D ^W3CSS" />

<script>

<m:exec expr="D LEN^%W1JS" />
<%@ include file="w1proc.jsp" %>

function openPic1(cd)
{ 
 var path=<m:serverExec expr='S A=$$GETPIC^W3ENTER(CD) S:A="" A="NOK" W A' varName="CD" varValue="cd" />;
 if (path=="NOK") { path=""; }
 path=ParseTxt(path,"~",2,2)
 if (path==="") return;
 var path="<img src='"+path+"' />"
 //alert(path)
 ddrivetip(path,'white',250);
}

function closePic1()
{ 
 hideddrivetip()
}

function ShowGr1(gr)
{
  var tbl=GetId("TblPrt"+gr)
  if (tbl==null || tbl==undefined) return;
  if (tbl.rows.length>1)
  {
    while (tbl.rows.length >1 ) {tbl.deleteRow(1)}
    return    
  }

 //var scry=GetScrollY(self)

 self.location.replace("w3hzmenu.jsp?MSD=<m:out expr='$G(%ARG("MSD"))' />&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&KV="+gr+"#KV"+gr)
}

function ShowGr(gr)
{ 
  var tbl=GetId("TblPrt"+gr)
  if (tbl==null || tbl==undefined) return;
  if (tbl.rows.length>1) return ;
  var a=<m:serverExec expr='N A S A=$$GETKV^W3HZMENU(KV) S:A="" A="<PUSTO>" W A' varName='KV' varValue='gr' />
  if ( a== '<PUSTO>' ) a=""
  var par
  var ln=LenDlm(a,";")
  //alert("a="+a+"   ln="+ln)
  var nm,desc,mh,pic
  for (ii=1; ii< ln ; ii++ )
  {
    par=ParseTxt(a,";",ii,ii)+""
    //alert("ii="+ii+"  par="+par)
    var nm=<m:serverExec expr='N A S A=$$NPNAME^W3HZMENU(NP) S:A="" A="<PUSTO>" W A' varName='NP' varValue='par' />
    //alert("nm="+nm)
    var desc=<m:serverExec expr='N A S A=$$NPDESC^W3HZMENU(NP) S:A="" A="<PUSTO>" W A' varName='NP' varValue='par' />
    if ( desc == '<PUSTO>' ) desc =""
    //alert("desc="+desc)
    var mh=<m:serverExec expr='N A S A=$$NPMH^W3HZMENU(NP) S:A="" A="<PUSTO>" W A' varName='NP' varValue='par' />
    if ( mh == '<PUSTO>' ) mh =""
    var pic="&nbsp;"
    <m:if expr='$$PICTURE^W3PRM()' >
      pic=<m:serverExec expr='N A S A=$$NPPIC^W3HZMENU(NP) S:A="" A="<PUSTO>" W A' varName='NP' varValue='par' />
      if ( pic == '<PUSTO>' ) pic =""
    //alert("pic="+pic)
    </m:if>
    var ht='<td width="80%">'+nm+'</td>'
    ht=ht+desc+mh+pic
    tbl.insertRow(tbl.rows.length)
    var nr=tbl.rows.length-1
    tbl.rows[nr].insertCell(0)
    tbl.rows[nr].cells[0].innerHTML=pic
    tbl.rows[nr].insertCell(0)
    tbl.rows[nr].cells[0].innerHTML=mh
    tbl.rows[nr].insertCell(0)
    tbl.rows[nr].cells[0].innerHTML=nm+desc
    tbl.rows[nr].cells[0].width="80%"
    tbl.rows[nr].cells[1].width="8%"
 
    tbl.insertRow(tbl.rows.length)
    nr=tbl.rows.length-1
    tbl.rows[nr].insertCell(0)
    tbl.rows[nr].cells[0].colspan=3
    tbl.rows[nr].cells[0].height="3pt"
    tbl.rows[nr].cells[0].innerHTML="<hr>"
  }

}

function OnLoad()
{
 <m:if expr='$G(%ARG("SCRY"))' >
  scrollTo(1,<m:out expr='+$G(%ARG("SCRY"))' />)
 </m:if>
}

</script>
</head>

<body style="<m:out expr='$$BGBODY^W3MSD(+$G(%ARG("MSDR")))' />" >
<%@ include file="w1toltip.jsp" %>
<m:exec expr='D ^W3HZMENU' />
</m:session>

</body>
</html>























