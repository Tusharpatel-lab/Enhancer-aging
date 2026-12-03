#!/usr/bin/env bash

source <path/of/installation>/latest/bashbone/activate.sh -c true
#cd /directory

# Downsampling, and sanity filtering the heart ATAC-seq BAMs from ENCODE
# Actual BAMs and bigwigs not present in the folder for size reasons

# Step 1: get mapped reads per BAM
for f in *.bam; do
    count=$(samtools view -c -F 4 "$f")
    echo -e "$f\t$count"
done | tee mapped_counts.txt

# Step 2: find minimum mapped reads
min=$(awk '{print $2}' mapped_counts.txt | sort -n | head -1)
echo "Minimum mapped reads: $min"

# Step 3: downsample each BAM
while read f count; do
    frac=$(awk -v min="$min" -v c="$count" 'BEGIN {printf "%.6f", min/c}')
    echo "Processing $f (fraction: $frac)"
    if awk "BEGIN {exit !($frac >= 1)}"; then
        # No downsampling needed → just sort
        samtools sort -@ 4 -o "${f%.bam}.downsampled.bam" "$f"
    else
        frac=${frac#0.}  # remove leading "0."
        samtools view -@ 4 -s 42.$frac -b "$f" | samtools sort -@ 4 -o "${f%.bam}.downsampled.bam"
    fi
done < mapped_counts.txt

# filter bams for fragment size and blacklisted regions
# hg38-blacklist.bed for ENCODE_v3 ChIPseq
for bam in *.downsampled.bam; do
    echo "Processing $bam"
    # size selection
    alignment::postprocess -t 32 -j sizeselect -x 0:120 "$bam"
    # blacklist
    blacklist_bam="${bam%.bam}.sizeselected.bam"
    alignment::postprocess -t 32 -j blacklist -x /hg38-blacklist.bed "$blacklist_bam"
done

# TOBIAS pipeline
source <path/of/installation>/conda/bin/activate
conda activate tobias_env

mkdir -p /macs2_output
mkdir -p /ATACorrect_test2
mkdir -p /TOBIAS_score2

# Peak calling
macs2 callpeak \
    -t *.downsampled.sizeselected.blacklisted.bam \
    -f BAMPE \
    -g hs \
    -n Combined \
    -q 0.01 \
    --nomodel \
    --outdir /macs2_output

# ATAC correction
# GRCh38.fa and hg38-blacklist.bed from GRCh38_v106
for bam in /*.downsampled.sizeselected.blacklisted.bam; do
    echo "[INFO] Correcting Tn5 bias for: $bam"
    TOBIAS ATACorrect \
        --bam "$bam" \
        --genome /GRCh38.fa \
        --peaks /macs2_output/Combined_peaks.narrowPeak \
        --blacklist /hg38-blacklist.bed \
        --outdir /ATACorrect_test2 \
        --cores 32
done

# Bigwigs are with scores representing protein binding for each biological condition (higher scores = more evidence of binding)
for corrected_bw in /ATACorrect_test2/*_corrected.bw; do
    sample=$(basename "$corrected_bw" "_corrected.bw")
    echo "[INFO] Calculating footprint scores for: $sample"
    TOBIAS FootprintScores \
        --signal "$corrected_bw" \
        --regions /macs2_output/Combined_peaks.narrowPeak \
        --output /TOBIAS_score2/"$sample".bw \
        --cores 32
done

D=TOBIAS_score2

bigwigAverage -b /$D/ENCFF560XYH.downsampled.sizeselected.blacklisted.bw /$D/ENCFF279ULG.downsampled.sizeselected.blacklisted.bw /$D/ENCFF779DMG.downsampled.sizeselected.blacklisted.bw /$D/ENCFF310MWO.downsampled.sizeselected.blacklisted.bw -o /$D/age23.bw -v -p max
bigwigAverage -b /$D/ENCFF919KRC.downsampled.sizeselected.blacklisted.bw /$D/ENCFF283TUN.downsampled.sizeselected.blacklisted.bw -o /$D/age41.bw -v -p max
bigwigAverage -b /$D/ENCFF804KIW.downsampled.sizeselected.blacklisted.bw /$D/ENCFF709NIR.downsampled.sizeselected.blacklisted.bw -o /$D/age43.bw -v -p max
bigwigAverage -b /$D/ENCFF836NAJ.downsampled.sizeselected.blacklisted.bw /$D/ENCFF037LGZ.downsampled.sizeselected.blacklisted.bw /$D/ENCFF728DUT.downsampled.sizeselected.blacklisted.bw /$D/ENCFF160LDI.downsampled.sizeselected.blacklisted.bw /$D/ENCFF658MBG.downsampled.sizeselected.blacklisted.bw -o /$D/age46.bw -v -p max
bigwigAverage -b /$D/ENCFF713UOC.downsampled.sizeselected.blacklisted.bw /$D/ENCFF670QFL.downsampled.sizeselected.blacklisted.bw /$D/ENCFF541RYK.downsampled.sizeselected.blacklisted.bw /$D/ENCFF097EXD.downsampled.sizeselected.blacklisted.bw /$D/ENCFF018LUV.downsampled.sizeselected.blacklisted.bw /$D/ENCFF420QMN.downsampled.sizeselected.blacklisted.bw -o /$D/age54.bw -v -p max
bigwigAverage -b /$D/ENCFF987YOH.downsampled.sizeselected.blacklisted.bw /$D/ENCFF830YCU.downsampled.sizeselected.blacklisted.bw /$D/ENCFF580MBF.downsampled.sizeselected.blacklisted.bw /$D/ENCFF056EAW.downsampled.sizeselected.blacklisted.bw /$D/ENCFF827WPC.downsampled.sizeselected.blacklisted.bw -o /$D/age58.bw -v -p max
bigwigAverage -b /$D/ENCFF771XJN.downsampled.sizeselected.blacklisted.bw /$D/ENCFF352HQI.downsampled.sizeselected.blacklisted.bw /$D/ENCFF456PVX.downsampled.sizeselected.blacklisted.bw /$D/ENCFF440WVI.downsampled.sizeselected.blacklisted.bw /$D/ENCFF331WZQ.downsampled.sizeselected.blacklisted.bw -o /$D/age64.bw -v -p max
bigwigAverage -b /$D/ENCFF627RHW.downsampled.sizeselected.blacklisted.bw /$D/ENCFF691FEF.downsampled.sizeselected.blacklisted.bw /$D/ENCFF704VYQ.downsampled.sizeselected.blacklisted.bw /$D/ENCFF219SJO.downsampled.sizeselected.blacklisted.bw -o /$D/age71.bw -v -p max
bigwigAverage -b /$D/ENCFF152DQE.downsampled.sizeselected.blacklisted.bw /$D/ENCFF246KPS.downsampled.sizeselected.blacklisted.bw /$D/ENCFF532SLY.downsampled.sizeselected.blacklisted.bw /$D/ENCFF035JBP.downsampled.sizeselected.blacklisted.bw -o /$D/age71_sn.bw -v -p max

bigwigAverage -b $D/age23.bw $D/age41.bw $D/age43.bw -o $D/Young.bw -p 8
bigwigAverage -b $D/age46.bw $D/age54.bw $D/age58.bw -o $D/Middle.bw -p 8
bigwigAverage -b $D/age64.bw $D/age71.bw $D/age71_sn.bw -o $D/Old.bw -p 8  

computeMatrix scale-regions \
  -S $D/Young.bw $D/Middle.bw $D/Old.bw \
  -R ./data/enhancers/EnhClose_C1.bed ./data/enhancers/EnhClose_C10.bed ./data/enhancers/EnhOpen_C2.bed ./data/enhancers/EnhOpen_C3.bed ./data/enhancers/EnhOpen_C6.bed \
  -a 3000 -b 3000 \
  --samplesLabel "Young (23-43)" "Middle (46-58)" "Old (64-71)" \
  --missingDataAsZero \
  --binSize 100 \
  --numberOfProcessors 8 \
  -o ./data/Footprinting_diff_C1_C10_C2_C3_C6_3k_grouped_over100bins.gz

plotProfile -m ./data/Footprinting_diff_C1_C10_C2_C3_C6_3k_grouped_over100bins.gz \
    -o ./Figure/4E.png \
    --perGroup \
    --regionsLabel C1 C10 C2 C3 C6 \
    --averageType mean --dpi 100 \
    --plotType lines \
    --startLabel Enha --endLabel ncer \
    --colors "#F5CB41FF" "#D4210EFF" "#260B11FF" \
    --plotWidth 5

plotHeatmap -m ./data/Footprinting_diff_C1_C10_C2_C3_C6_3k_grouped_over100bins.gz \
    -o ./Figure/Supp_9.png \
    --perGroup \
    --averageType mean --dpi 100 \
    --startLabel Enha --endLabel ncer \
    --colorList "white,#90305A" \
    --zMin 0 --zMax 1

###################################

source <path/of/installation>/latest/bashbone/activate.sh -c true
#cd /directory

for bam in *.downsampled.sizeselected.blacklisted.bam; do
    base=$(basename "$bam" .downsampled.sizeselected.blacklisted.bam)
    bamCoverage \
        -b "$bam" \
        -o "${base}.bw" \
        --binSize 10 \
        --normalizeUsing RPGC \
        --effectiveGenomeSize 2913022398 \
        --ignoreDuplicates \
        -p max
done

bigwigAverage -b ENCFF560XYH.bw ENCFF279ULG.bw ENCFF779DMG.bw ENCFF310MWO.bw -o Young_ATAC.bw --binSize 10 -v -p max/2
bigwigAverage -b ENCFF152DQE.bw ENCFF246KPS.bw ENCFF532SLY.bw ENCFF035JBP.bw -o Old_ATAC.bw --binSize 10 -v -p max/2

computeMatrix reference-point \
  -S Young_ATAC.bw Old_ATAC.bw \
  -R ./data/enhancers/EnhClose_C1.bed ./data/enhancers/EnhClose_C10.bed ./data/enhancers/EnhOpen_C2.bed ./data/enhancers/EnhOpen_C3.bed ./data/enhancers/EnhOpen_C6.bed \
  -a 5000 -b 5000 \
  --samplesLabel "Young" "Old" \
  --missingDataAsZero \
  --binSize 10 \
  --numberOfProcessors max/2 \
  --referencePoint center \
  -o ./data/ATAC_C1_C10_C2_C3_C6_5kb.gz

plotProfile -m ./data/ATAC_C1_C10_C2_C3_C6_5kb.gz \
    -o ./Figure/Supp_16.png \
    --perGroup \
    --regionsLabel C1 C10 C2 C3 C6 \
    --averageType mean --dpi 100 \
    --plotType lines \
    --startLabel Enha --endLabel ncer \
    --colors "#D82632FF" "#3B000FFF" \
    --plotWidth 5