W3VHOD ; [ 21.06.12 10:07 ] [ 20.06.12 21:46 ] [ 12.06.12 10:29 ]
INIT ;
 D ^%W1ARG,^W3CSS
 D PUT^%W1PRM("OUTCOMP",$$OUTCOMP^W3VHOD)
 D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",$G(%ARG("MSD")))
 Q
 ;
PSW(COMP)
 I $G(COMP)="" Q ""
 Q $$PSW^W4L(COMP,$$^W4GL("W3COMP"))
 ;
CHKPSW(PRM)
 S USR=$TR($P(PRM,";"),"-$!","")
 S PSW=$P(PRM,";",2)
 S COMP=$P(PRM,";",3)
 ;;I $$D^W3L(USR)'=11 Q 0
 I $$PSW(COMP)'=PSW Q 0
 Q 1
 ;
PUT(PRM) ;
 N (JB,%ARG,%REM,PRM)
 S CODE=$P(PRM,";")
 S CODE=$TR(CODE,"-~!","")
 D PUT^%W1PRM("CODE",CODE)
 ;S COMP=$$OUTCOMP
 S NAME=$P(PRM,";",2)
 S TIME=$P(PRM,";",3)
 S COMP=$P(PRM,";",4)
 ; 1   2     3      5    6    7       9       13    14   15     16               27      31   32        38    39      40     41      42        43        47            56    57   58  59    60
 ;NMB;NAME;STREET;;DAT;SHAA;COMMENT;;DMSH;;;;FLOOR;FLAT;HOME;ENTRANCE;;;;;;;;;;;CODE;;;;CITY;PELE;;;;;;AHUZ;DATIDdd;DATIDmm;DATIDyy;SHAAhrid;SHAAmnid;;;;COMP;;;;;;;;;EMAIL;MIKUD;FAX;TELB;HZMLAK
 S NAME=$$SPA^%L1FRM($$CNWEB^%L1FRM(NAME))
 I $L(NAME) D
 .S NAME=$$INVH^%L1FRM(NAME)
 .D PUT^W3L(CODE,NAME,"LKH")
 .I $$D^W3L(CODE)<11 D
 ..N GL D GL^W3L
 ..S @GL@(CODE,1)="*"
 ..S @GL@(CODE,2)="*"
 ..S @GL@(CODE,3)="*"
 ..S @GL@(CODE,4)="*"
 ;
 N ST S ST=$G(@$$^W4TMPORD)
 S GLC=$$^W4GL("W3COMP")
 S $P(ST,"~")=CODE
 S $P(ST,"~",2)=$$LKH^W3L(CODE)
 S $P(ST,"~",3)=$$KTV^W4L(COMP,GLC)
 N DAT S DAT=$ZD($H,"DD.MM.YY")
 S $P(ST,"~",5)=DAT
 S $P(ST,"~",6)=TIME
 S $P(ST,"~",7)=$$CMNT^W3L(CODE)
 S $P(ST,"~",9)=$$DMSHNIS^W4L(COMP,GLC)
 S FLOOR=$$KOMA^W3L(CODE) ; -- DOP-T
 I FLOOR="" S FLOOR=$$KOMA^W4L(COMP,GLC)
 S $P(ST,"~",13)=FLOOR
 S $P(ST,"~",14)=$$DIRA^W3L(CODE) ; -- DOP-T
 S $P(ST,"~",15)=$$BAIT^W4L(COMP,GLC)
 S $P(ST,"~",16)=$$CNISA^W4L(COMP,GLC)
 S $P(ST,"~",27)=CODE
 S $P(ST,"~",31)=$$IR^W4L(COMP,GLC)
 S $P(ST,"~",32)=CODE
 S $P(ST,"~",38)=$$HNH^W4L(COMP,GLC)
 F J=39:1:41 S $P(ST,"~",J)=$P(DAT,".",J-38)
 S $P(ST,"~",42)=+TIME
 S $P(ST,"~",43)=$P(TIME,":",2)
 S $P(ST,"~",47)=$$LKH^W4L(COMP,GLC)
 S $P(ST,"~",56)=$$EMAIL^W3L(CODE)
 S $P(ST,"~",57)=$$MIKUD^W4L(COMP,GLC)
 N FAX S FAX=$$FAX^W3L(CODE)
 I FAX=""!($L(FAX)<7) S FAX=$$FAX^W4L(COMP,GLC)
 S $P(ST,"~",58)=FAX
 S $P(ST,"~",59)=$$TEL^W4L(COMP,GLC)
 ;
 S @$$^W4TMPORD=ST
 Q
 ;
OUTCOMP(STAM)  ;
 I $$OUTCOMP^W3PRM Q $$OUTCOMP^W3PRM
 I $G(%ARG("OUTCOMP")) Q %ARG("OUTCOMP")
 I $$GETP^%W1PRM("OUTCOMP") Q $$GETP^%W1PRM("OUTCOMP")
 Q 0
 ;
CODE(STAM)  ;
 I $G(%ARG("CODE")) Q %ARG("CODE")
 I $$GETP^%W1PRM("CODE") Q $$GETP^%W1PRM("CODE")
 Q 0
 ;
SELSHAA ;
 W "<select id=""shaa"" >",!
 N I,SHAA S SHAA=$G(@$$^W4GL("W3PRM")@("OUTCOMPSHAA"))
 F I=1:1:$L(SHAA,";") D
 .W "  <option value="""_$P(SHAA,";",I)_""">"_$P(SHAA,";",I)_"</option>",!
 W " </select>",!
 Q
