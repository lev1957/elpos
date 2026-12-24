P1PRMTCH ; [ 08.10.06 09:48 ] [ 17.09.06 12:52 ] [ 17.05.06 13:57 ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
 D ^P1CNVTCH
 ;S N="" F  S N=$O(^P1PRM("TOUCH",N)) Q:N=""  D
 .I N'?1N.N,N["/",$D(@$$^W4DEVI@(N)) M ^P1PRM("TOUCH",@$$^W4DEVI@(N))=^P1PRM("TOUCH",N) K ^P1PRM("TOUCH",N)
 S %SCRN="P1PRMTCH"
 S GLD=$$^%L1GLD
 D GET
SC D ^%L1SC
 D IS3^%L1GET
 I %S=1 G SC
 I %S=0 G END
 F I=1:1 Q:'$D(^TEMP($P,"TCH",I))  D
 .S A=$G(^(I)),PORT=$P(A,"\") Q:PORT?.P
 .S DEV=$$IND^%L1INDTC(PORT) Q:DEV=""
 .K ^[GLD]P1PRM("TOUCH",DEV)
 .S ^[GLD]P1PRM("TOUCH",DEV,"PORT")=$P(A,"\",2)
 .S ^[GLD]P1PRM("TOUCH",DEV,"KB")=$P(A,"\",3)
 .S ^[GLD]P1PRM("TOUCH",DEV,"XMIN")=$P(A,"\",4)
 .S ^[GLD]P1PRM("TOUCH",DEV,"XMAX")=$P(A,"\",5)
 .S ^[GLD]P1PRM("TOUCH",DEV,"YMIN")=$P(A,"\",6)
 .S ^[GLD]P1PRM("TOUCH",DEV,"YMAX")=$P(A,"\",7)
 .Q:'$P(A,"\",2)
 .S ^%CVET(+$G(@$$^W4DEVI@(DEV)))=$S($P(A,"\",8)=1:15,1:1)
END K ^TEMP($P,"TCH") L  Q
 ;
GET ;
 K ^TEMP($P,"TCH")
 S DEVN="",I=0 F  S DEVN=$O(^PLUK(DEVN)) Q:DEVN=""  D
 .;S DEV=$G(^[GLD]dev(DEVN)) Q:DEV=""
 .S DEV=DEVN
 .S I=I+1,$P(^TEMP($P,"TCH",I),"\",1)=DEVN
 .S $P(^TEMP($P,"TCH",I),"\",2)=$G(^[GLD]P1PRM("TOUCH",DEV,"PORT"))
 .S $P(^TEMP($P,"TCH",I),"\",3)=$G(^[GLD]P1PRM("TOUCH",DEV,"KB"))
 .S $P(^TEMP($P,"TCH",I),"\",4)=$G(^[GLD]P1PRM("TOUCH",DEV,"XMIN"))
 .S $P(^TEMP($P,"TCH",I),"\",5)=$G(^[GLD]P1PRM("TOUCH",DEV,"XMAX"))
 .S $P(^TEMP($P,"TCH",I),"\",6)=$G(^[GLD]P1PRM("TOUCH",DEV,"YMIN"))
 .S $P(^TEMP($P,"TCH",I),"\",7)=$G(^[GLD]P1PRM("TOUCH",DEV,"YMAX"))
 .S $P(^TEMP($P,"TCH",I),"\",8)=$S($G(^%CVET(+$G(@$$^W4DEVI@(DEV))))=15:1,1:0)
 Q
HZGDEV(PORT,SM) ;
 S %SAY=$J($$FUNC^%UCASE($G(^[GLD]dev(+PORT))),20)_"++22,"_SM_",HH,I" X %XMSG
 Q
