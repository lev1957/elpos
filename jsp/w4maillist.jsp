<html>
<!-- -------------------- w4maillist.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>
<%@ include file="w1procg.jsp" %>

function ChkAll()
{
 var i
 var chkall=GetId("chkall")
 if ( chkall == null ) return 
 
 var arrmail=document.getElementsByName("chk")
 for ( i=0 ; i< arrmail.length ; i++ ) 
 {
   chkid=arrmail[i].id
   if ( chkid !== null && chkid !== "" )
   {
    GetId(chkid).checked = chkall.checked
   }
 } 
}

function ValidMail(mail)
{
 if ( typeof mail == 'undefined' ) mail=""

 var ind1=mail.indexOf("@")
 var ind2=mail.indexOf(".")

 if ( ind1<0 || ind2<0 || ind2<ind1 ) return false
 return true
}

function SendMail(to)
{
 if ( typeof to == 'undefined' ) to=""
 if ( to == "" ) return
 //alert("SendMail.to="+to)
 if ( !ValidMail(to) ) 
 {
   alert(to+" - invalid !")
   return
 }

 var hrf=parent.parent.rep.location.href

 //alert("SendMail.hrf="+hrf)
 var sbj="Elpos%20Report"
 var bd="%0aClick the link%0a%0a"+escape(hrf)

 if ( to !== "" )
 {
  var prm="=TO="+to+"=HD="+sbj+"=BD="+bd
  var a=<m:serverExec expr='W $$CMD^W4MAIL(PRM)' varName='PRM' varValue='prm' />
 }

 return Trim(a)
}


function Send()
{
 var mailtx=GetVl("mailtx")
 if ( ValidMail(mailtx) ) SendMail(mailtx)

 var i,chkid,nmb,mailid,email,res
 var arrmail=document.getElementsByName("chk")
 for ( i=0 ; i< arrmail.length ; i++ ) 
 {
   chkid=arrmail[i].id
   if ( chkid !== null && chkid !== "" )
   {
    //alert("chkid="+chkid)
    if ( GetId(chkid).checked )
    {
      nmb=chkid.substr(3)
      //alert("nmb="+nmb)
      if ( nmb !=="" && !isNaN(nmb) )
      {
       mailid="mail"+nmb
       //alert("mailid="+mailid)
       email=GetHTML(mailid) 
       //alert("email="+email)

       if ( ValidMail(email) )
       {
         res=SendMail(email)
       }
      } // -- nmb
    } //--chk.checked
   }// chkid !== null
 } // -- for 

 MsgA("DONE")

 Back()
}

function Back()
{
 parent.ifrHide("MUST")
}

</script>

</head>

<body>

 <m:exec expr='D ^W4MAILLS' />

</body>
</m:session>
</html>


















































































































































































