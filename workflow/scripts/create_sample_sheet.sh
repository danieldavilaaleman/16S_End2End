{
  echo "sample,fq1,fq2"
  find data/raw -maxdepth 1 -type f -name "*_L001_R1_001.fastq.gz" \
  | sed 's|^data/raw/||' \
  | sed 's/_L001_R1_001.fastq.gz$//' \
  | sort \
  | awk '{printf "%s,data/raw/%s_L001_R1_001.fastq.gz,data/raw/%s_L001_R2_001.fastq.gz\n",$1,$1,$1}'
} > data/sample_sheet.csv
