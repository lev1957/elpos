%L1SZ(FILE) ; [ 10.11.07 09:36 ] [
 I $G(FILE)="" Q ""
 N fsize,fdate,fname
 S fsize=$J("",14)
 s fdate=$J("",10)
 S fname=$J("",64)
 D &libfstat.fstat(FILE,.fsize,.fdate,.fname)
 i fsize?.p s fsize=""
 i fdate?.p s fdate=""
 i fdate s fdate=$$^%L1DC(fdate,3)
 q FILE_"^"_fsize_"^"_fdate
