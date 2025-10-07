TARGET="${1:-.}"
COUNT=$(find "$TARGET" -name "*.log" -print0 \
| xargs -0 grep -i "error" 2>/dev/null \
| wc -l)
echo "Total ERROR matches in $TARGET: $COUNT"
