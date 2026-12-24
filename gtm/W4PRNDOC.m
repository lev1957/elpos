W4PRNDOC(ORD,PRMDB) ; [ 26.06.25 13:20 ] [ 24.06.25 15:39 ] [ 23.06.25 18:54 ] 
 N (JB,%ARG,ORD,PRMDB)
 N MBUT
 S I=0
 S DZ=$$^W4DZ
 S DT=$$^%L1DC($$TRH^W4HZMST(ORD),3)
 I 'DT!'$$HZM^W4MSL(ORD) S DT=$$^%L1DC($$DATK^W4HZMST(ORD),3)
 I 'DT S DT=$$^W4DZ
 S PSL=$$PSL^W4HZMST(ORD)
 S NCAB=$$NCAB^W4HZMST(ORD)
 ;
 I $G(PRMDB)="" D 
 .N N S N="",PRMDB="" F  S N=$O(@$$^W4GL("PAR")@(N)) Q:N=""  D  Q:PRMDB
 ..N PRN S PRN=$$PRINTIG^W3PRMDP(N)
 ..I PRN[">",$G(@$$^W4GL("W3PAR")@(N)) S PRMDB=1
 ;
 S NMB=$$NMB^W4HZMST(ORD)
 I '$$HZM^W4MSL(ORD),'$$TAW^W4DLPK(NMB)!'$$MDBMSD^W4PRM S PRMDB=0 ; --- 28/01/18
 S PRMDB=+$G(PRMDB)
 ;
 S MBUT("HEADER")="!"_$$^%W1DICT("ORDER")_" "_ORD
 ;
 S LOC=+$$PRNLOCAL^W4PRM
 ;
 I DT'<DZ!$$SF^W4PRM,'PSL!$$MGR^W4KOTMLZ!$$SF^W4PRM D
 .I $G(PRMDB) D  Q
 ..I '$$PAPJ^W4PRM D
 ...S I=I+1
 ...S MBUT(I)="PRINTORDERCOPYMDB;PrintOrderCopy('"_ORD_"','"_LOC_"','1');white;blue;"
 ..
 ..S I=I+1
 ..N PRNORD S PRNORD="PRINTORDERCOPYNOMDB"
 ..I $$PAPJ^W4PRM D
 ...S PRNORD="SHOWORD2SCR"
 ..S MBUT(I)=PRNORD_";PrintOrderCopy('"_ORD_"','"_LOC_"','0');white;blue;"
 ..
 ..S I=I+1
 ..S MBUT(I)="PRINTMDBNOORDER;PrintOrderCopy('"_ORD_"','"_LOC_"','2');white;blue;"
 .
 .S I=I+1
 .S MBUT(I)="PRINTORDERCOPY;PrintOrderCopy('"_ORD_"','"_LOC_"','0');white;blue;"
 .
 ;
 D
 .I $$SUPER^W3PRM,'$$HZM^W4MSL(ORD) Q
 .S I=I+1
 .N PRNORD S PRNORD="PRINTCOPY2DISPATCHER"
 .I $$PAPJ^W4PRM S PRNORD="PRINTINVOICE2MSL"
 .S MBUT(I)=PRNORD_";Print2Dispatcher('"_ORD_"');"
 ;
 I PSL D
 .Q:$$PAPJ^W4PRM
 .S I=I+1
 .S MBUT(I)="PRINTDLVDOC;PrintDlvDoc('"_ORD_"','0');"
 .S I=I+1
 .S MBUT(I)="PRINTDLVDOCWITHOUTPRICE;PrintDlvDoc('"_ORD_"','1');"
 ;
 I '$$PAPJ^W4PRM D
 .S I=I+1
 .S MBUT(I)="PRINTBILLCOPYCONC;PrintBill('"_ORD_"','1');"
 .S I=I+1
 .S MBUT(I)="PRINTBILLCOPYDET;PrintBill('"_ORD_"','0');"
 ;
 I DT'<DZ,$$HZM^W4MSL(ORD),$G(@$$^W4PRM@("MDBKOT")) D
 .N PRN S PRN=$G(^("MDBKOT"))
 .S I=I+1
 .S MBUT(I)="PRINTMDBKOT;PrintMdbKot('"_ORD_"','"_PRN_"');white;blue;"
 ;
 I NCAB,$$TSHL^W4HZMST(ORD) D
 .S I=I+1
 .S MBUT(I)="PRINTINVOICECOPY;PrintInvoiceCopy('"_ORD_"');"
 ;
 S I=I+1
 S MBUT(I)="CLOSE;Close();white;red"
 ;
 D ^W4TBLBUT(.MBUT,"V")
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
