function Upload(cd,ev)
{
 SaveScrollY(self,"SYIS")
 SaveScrollY(self,'PRTIDK')
 setCookie("OLDPAR"+GetJB(),"cd"+cd,1)

 PutHrf("HRFBPIC",HrefWithoutFirst(self))
 var a

 a='<form name="uploadForm" action="w3upload.jsp?JB='+GetJB()+'&CD='+cd+'&MSD=<m:out expr='$G(%ARG("MSD"))' />" enctype="multipart/form-data" method="post">'
 a=a+' <div align="center"> <br /><br />'
 a=a+' &nbsp;&nbsp;<input type="file" name="file" size="80" /><br/><br />'
 a=a+' <input type="button" name="Upload" Value="Upload" onClick="uploadForm.Upload.value=\'Uploading...\';document.uploadForm.action=\'w3upload.jsp?JB='+GetJB()+'&CD='+cd+'&MSD=<m:out expr='$G(%ARG("MSD"))' />\';document.uploadForm.submit()">&nbsp;&nbsp'
 a=a+' <input type="button" name="Close" Value="Close" onClick="hideddrivetip()" />'
 a=a+' </div></form>'
 //alert(a)
 ddrivetip(a,"#eaeaea",600,"gray");
 positiontip(ev)
}


