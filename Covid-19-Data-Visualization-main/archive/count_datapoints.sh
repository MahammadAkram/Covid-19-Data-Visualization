files=(
    "Global_data.csv"
    "q2_monthly.csv"
    "q3_montly.csv"
    "q2_2.csv"
    "q2_covid.csv"
    "covid.csv"
    "q2_delhi_aqi.csv"
    "q2_hyderabad_aqi.csv"
    "q2_mumbai_aqi.csv"
    "q2_chennai_aqi.csv"
    "q2_bangalore_aqi.csv"
)
total=0

for file in "${files[@]}"; do
    rows=$(($(wc -l < "$file") - 1)) # Exclude header
    cols=$(head -1 "$file" | awk -F',' '{print NF}')
    total=$((total + rows * cols))
done

echo "Total data points: $total"