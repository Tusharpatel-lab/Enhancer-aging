#!/usr/bin/env bash

source <path/of/installation>/latest/bashbone/activate.sh

#cd /Directory

# Filter bams for blacklisted regions
# using hg38-blacklist.bed from encode_v3 for chip
for bam in *.bam; do
    echo "Processing $bam"
    # blacklist
    alignment::postprocess -t 32 -j blacklist -x /hg38-blacklist.bed "$bam"
done

mkdir ./macs2

#Peak calling over the BAMs
macs2 callpeak -t *.blacklisted.bam -g hs --shift -100 --extsize 200 --nomodel --call-summits --nolambda --keep-dup all -p 0.01 --outdir macs2/

#extend the peak plus and minus 250 bases from summit
awk 'BEGIN{OFS="\t"}{
  summit = $2 + $10;
  start = summit - 250;
  end = summit + 250;
  if (start < 0) start = 0;
  print $1, start, end, $4, $5, $9
}' macs2/NA_peaks.narrowPeak > macs2/peaks_501bp.bed

#the most significant peaks within an overlap were kept
sort -k1,1 -k2,2n macs2/peaks_501bp.bed | bedtools cluster -i - > macs2/clustered.bed

awk 'BEGIN{OFS="\t"}
{
  key=$1":"$7   # chr + cluster id
  if (!(key in best) || $6 > best_score[key]) {
    best[key]=$0
    best_score[key]=$6
  }
}
END{
  for (k in best) print best[k]
}' macs2/clustered.bed > macs2/peaks_filtered.bed