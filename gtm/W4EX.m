W4EX(RKV,PR) ; [ 08.07.26 13:28 ] [ 31.10.19 16:19 ] [ 31.01.17 14:24 ] 
 I '$D(TS0)!'$D(TS1) D ^%L1TS
 I '$D(FLCSV) Q
 ;;N $ZT S $ZT="G ER^W4EX"
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ER^W4EX"
 N VL S VL=RKV
 ;
 U FLCSV
 N LNG S LNG=$$^%W1LNG I $E(LNG)'?1U S LNG="H"
 I $G(PR)="DICT" D
 .S VL=$$INVH^%L1FRM($$TV^%W1DICT(LNG,RKV))
 .S VL=$TR(VL,TS0,TS1)
 I $G(PR)="H" S VL=$$^%W1D2U(VL)
 I $G(PR)="N" D
 .S VL=$J(VL,2,2)
 I $G(PR)="D" S VL=$TR(VL,".","/")
 W VL,","
 U 0
END ; 
 Q
 ;
WEXR ;
 U FLCSV W !
 U 0
 Q
 ;
OPCSV(COD) ;
 N $ZT S $ZT="G ER"
 D FLCSV(COD)
 N A,B,I,J
 S RZD=","
 C FLCSV:(DELETE)
 zsy "rm -f "_FLCSV
 O FLCSV:(REWIND:NEWVERSION:WRITE)
 D PUT^%W1PRM("FLCSV",FLCSV)
EOPCSV
 Q
 ;
CLCSV ;
 ;;N $ZT S $ZT="D SVER^%L1X G ECLCSV"
 N $ZT S $ZT="D SVER^%L1X G ER"
 C FLCSV
 ;;ZSY "unix2dos "_FLCSV ;; 31/01/17
ECLCSV Q
 ;
DIRL(STAM) ;
 N DIR S DIR=$$WEBL^W3MAIN_+$$GET^%W1PRM("MSD")_"/"
 Q
 ;
EXCEL(STAM) ;
 N A,FL,FLCSV
 S FLCSV=$$GETP^%W1PRM("FLCSV") I FLCSV="" Q "<NOTEXCELFILE>"
 S FL=$P(FLCSV,"/",$L(FLCSV,"/")-1,255)
 S A="<a href="""_FL_"""><img src=""w3excel.png"" > "_FL_"</a>"
 Q A
 ;
FLCSV(COD) ;
 N SHCSV,FMT1 S FMT1="csv"
 S FL=$$WEBL^W3MAIN_$$GETP^%W1PRM("MSD")_"/"_COD_$$^W4MYDVN ;;$$FL^%W1FREPX("W4SPDOC","csv")
 N MRKZ S MRKZ=""
 I $G(@$$^W4GL("MERKAZ")) S MRKZ="_"_^("MERKAZ")_"_"
 N IND S IND=COD_MRKZ_$$^W4MYDVN
 S SHCSV=$O(@$$^W4MAIN("TMPCSV")@(IND,FMT1,9999999),-1)+1
 S @$$^W4MAIN("TMPCSV")@(IND,FMT1,SHCSV)=$H
 S FLCSV=FL_"_"_SHCSV_".csv"
 Q
 ;
ER ; 
 D SVER^%L1X 
 G END 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
