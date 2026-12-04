
#!/bin/bash

# Simple Interest Calculator

echo "===== Simple Interest Calculator ====="

# Get user input
read -p "Enter principal amount: " principal
read -p "Enter annual interest rate (%): " rate
read -p "Enter time period (years): " time

# Calculate simple interest
awk -v p="$principal" -v r="$rate" -v t="$time" '
BEGIN {
    if (p !~ /^[0-9]+([.][0-9]+)?$/ || 
        r !~ /^[0-9]+([.][0-9]+)?$/ ||
        t !~ /^[0-9]+([.][0-9]+)?$/ ||
        p <= 0 || r < 0 || t <= 0) {
        print "Error: Please enter valid positive numbers."
        exit 1
    }

    interest = (p * r * t) / 100
    total = p + interest

    printf "\nSimple Interest: %.2f\n", interest
    printf "Total Amount: %.2f\n", total
}'
