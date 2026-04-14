HIST=~/Library/Application\ Support/Code/User/History
OUT=~/Desktop/aido-ui-recovered

mkdir -p "$OUT"

for dir in "$HIST"/*/; do
  entry="$dir/entries.json"
  if [[ -f "$entry" ]] && grep -q "aido-ui" "$entry"; then
    # Get original file path
    orig=$(python3 -c "
import json, sys
data = json.load(open('$entry'))
entries = data.get('entries', [])
if entries:
    print(data.get('resource', ''))
" 2>/dev/null)
    
    if [[ -n "$orig" ]]; then
      # Get the most recent history file
      latest=$(ls -t "$dir" | grep -v entries.json | head -1)
      if [[ -n "$latest" ]]; then
        # Recreate directory structure
        rel=$(echo "$orig" | sed 's|.*aido-ui/||')
        dest="$OUT/$(dirname "$rel")"
        mkdir -p "$dest"
        cp "$dir/$latest" "$OUT/$rel"
        echo "Recovered: $rel"
      fi
    fi
  fi
done

echo "Done. Check ~/Desktop/aido-ui-recovered"