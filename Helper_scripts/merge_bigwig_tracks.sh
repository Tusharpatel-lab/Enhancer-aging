#!/usr/bin/env bash

#bigwigAverage 3.5.5; ENCFFxxx downloaded from ENCODE (https://www.encodeproject.org/)
#Circulatory

bigwigAverage -b /ENCFF530SJR.bigWig /ENCFF814GOY.bigWig -o /circ_Y_me1.bw -v -p max

bigwigAverage -b /ENCFF192ZXQ.bigWig /ENCFF732PDF.bigWig /ENCFF488SDA.bigWig /ENCFF329ROI.bigWig -o /circ_M_me1.bw -v -p max &

bigwigAverage -b /ENCFF993ZFJ.bigWig /ENCFF689RRW.bigWig /ENCFF128JOE.bigWig /ENCFF059AEX.bigWig -o /circ_O_me1.bw -v -p max &

bigwigAverage -b /ENCFF966NNR.bigWig /ENCFF667VGW.bigWig -o /circ_Y_me3.bw -v -p max &

bigwigAverage -b /ENCFF465LKH.bigWig /ENCFF962SOI.bigWig /ENCFF388FRI.bigWig /ENCFF618TKH.bigWig -o /circ_M_me3.bw -v -p max &

bigwigAverage -b /ENCFF635VMQ.bigWig /ENCFF414RCI.bigWig /ENCFF650RZI.bigWig /ENCFF342GPE.bigWig -o /circ_O_me3.bw -v -p max &

bigwigAverage -b /ENCFF142WOT.bigWig /ENCFF791FGK.bigWig -o /circ_Y_ac.bw -v -p max &

bigwigAverage -b /ENCFF800PJD.bigWig /ENCFF043JJO.bigWig /ENCFF456NOT.bigWig /ENCFF326LWU.bigWig -o /circ_M_ac.bw -v -p max &

bigwigAverage -b /ENCFF407YHG.bigWig /ENCFF927MAP.bigWig /ENCFF178APV.bigWig /ENCFF296PQK.bigWig -o /circ_O_ac.bw -v -p max &


#Nervous 

bigwigAverage -b /ENCFF497JIB.bigWig /ENCFF670WSX.bigWig /ENCFF175NAT.bigWig -o /nerv_Y_me1.bw -v -p max &

bigwigAverage -b /ENCFF580IAT.bigWig /ENCFF392HKC.bigWig /ENCFF339RYU.bigWig -o /nerv_M_me1.bw -v -p max &

bigwigAverage -b /ENCFF223IPT.bigWig /ENCFF607FXW.bigWig /ENCFF318NCZ.bigWig /ENCFF429NBR.bigWig -o /nerv_O_me1.bw -v -p max &

bigwigAverage -b /ENCFF448HFZ.bigWig /ENCFF731KVE.bigWig /ENCFF550KKI.bigWig -o /nerv_Y_me3.bw -v -p max &

bigwigAverage -b /ENCFF440KFW.bigWig /ENCFF161VJG.bigWig /ENCFF372VUI.bigWig /ENCFF105MRV.bigWig -o /nerv_M_me3.bw -v -p max &

bigwigAverage -b /ENCFF462MRQ.bigWig /ENCFF557HYU.bigWig /ENCFF041TFY.bigWig /ENCFF123QKH.bigWig -o /nerv_O_me3.bw -v -p max &

bigwigAverage -b /ENCFF721ZRS.bigWig /ENCFF783DTK.bigWig /ENCFF461WRX.bigWig -o /nerv_M_ac.bw -v -p max &

bigwigAverage -b /ENCFF965WPK.bigWig /ENCFF180TKJ.bigWig /ENCFF894IET.bigWig /ENCFF737XXA.bigWig -o /nerv_O_ac.bw -v -p max &

#Digestive

bigwigAverage -b /ENCFF510QHX.bigWig /ENCFF772HIG.bigWig /ENCFF359JKU.bigWig -o /diges_Y_me1.bw -v -p max

bigwigAverage -b /ENCFF684GCD.bigWig /ENCFF850AFK.bigWig /ENCFF557GNE.bigWig -o /diges_M_me1.bw -v -p max &

bigwigAverage -b /ENCFF602GZK.bigWig /ENCFF577VOZ.bigWig /ENCFF816SFM.bigWig -o /diges_O_me1.bw -v -p max &

bigwigAverage -b /ENCFF376JJP.bigWig /ENCFF106VMM.bigWig -o /diges_Y_me3.bw -v -p max &

bigwigAverage -b /ENCFF553ZMA.bigWig /ENCFF983QVB.bigWig /ENCFF949NNQ.bigWig /ENCFF119NPH.bigWig /ENCFF958SIW.bigWig -o /diges_M_me3.bw -v -p max &

bigwigAverage -b /ENCFF358EBR.bigWig /ENCFF452XYN.bigWig /ENCFF658QBC.bigWig -o /diges_O_me3.bw -v -p max &

bigwigAverage -b /ENCFF228RNB.bigWig /ENCFF883EEB.bigWig /ENCFF571SWC.bigWig -o /diges_Y_ac.bw -v -p max &

bigwigAverage -b /ENCFF472TGU.bigWig /ENCFF135FCK.bigWig /ENCFF757ZQU.bigWig -o /diges_M_ac.bw -v -p max &

bigwigAverage -b /ENCFF922UBS.bigWig /ENCFF674ECS.bigWig -o /diges_O_ac.bw -v -p max &

#Heart

bigwigAverage -b /ENCFF530SJR.bigWig /ENCFF814GOY.bigWig -o /H3K4me1_34.bw -v -p max

bigwigAverage -b /ENCFF993ZFJ.bigWig /ENCFF689RRW.bigWig /ENCFF128JOE.bigWig -o /H3K4me1_70.bw -v -p max &

bigwigAverage -b /ENCFF966NNR.bigWig /ENCFF667VGW.bigWig -o /H3K4me3_34.bw -v -p max &

bigwigAverage -b /ENCFF635VMQ.bigWig /ENCFF414RCI.bigWig /ENCFF650RZI.bigWig -o /H3K4me3_70.bw -v -p max &

bigwigAverage -b /ENCFF142WOT.bigWig /ENCFF791FGK.bigWig -o /H3K27ac_34.bw -v -p max &

bigwigAverage -b /ENCFF407YHG.bigWig /ENCFF927MAP.bigWig /ENCFF178APV.bigWig -o /H3K27ac_70.bw -v -p max &
