#!/bin/bash

echo "Simple Interest Calculator"

read -p "Enter Principal Amount: " principal
read -p "Enter Rate of Interest: " rate
read -p "Enter Time Period (years): " time

# Calculate Simple Interest
interest=$(awk -v p="$principal" -v r="$rate" -v t="$time" 'BEGIN {printf "%.2f", (p*r*t)/100}')

# Calculate Total Amount
total=$(awk -v p="$principal" -v i="$interest" 'BEGIN {printf "%.2f", p+i}')

echo "Simple Interest = $interest"
echo "Total Amount = $total"
