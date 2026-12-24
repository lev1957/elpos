<form name="uploadForm" action="w3upload.jsp" enctype="multipart/form-data" method="post">
  <input type="file" name="file"/>
  <input TYPE=Button name='Upload' Value='Upload' onClick="uploadForm.Upload.value='Uploading...';document.uploadForm.action='w3upload.jsp';document.uploadForm.submit()">
</form>

