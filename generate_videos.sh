#!/bin/bash
# Generate daily videos for the 30-day Rust Cybersecurity plan
# Combines background image (Bg316.jpg) with day audio files using ffmpeg

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

BACKGROUND="Bg316.jpg"
OUTPUT_DIR="videos"
mkdir -p "$OUTPUT_DIR"

echo "Generating videos from background image and day audio files..."
echo "==============================================================="

# Find all Day *.m4a audio files and generate videos
count=0
for audio_file in "$SCRIPT_DIR"/Day\ *.m4a; do
    # Check if file exists (glob may return literal string if no matches)
    [ -e "$audio_file" ] || continue
    
    # Extract day number from filename (e.g., Day 0.m4a -> 0, Day 1.m4a -> 1)
    basename_audio="$(basename "$audio_file")"
    # Remove "Day " prefix and ".m4a" suffix to get the day number
    day_num="${basename_audio#Day }"
    day_num="${day_num%.m4a}"
    
    # Convert day number to a clean filename-safe string
    # Handle cases like "Day 0" -> "day-0", "Day 1" -> "day-1", etc.
    output_name="day-${day_num}"
    
    # Get the duration of the audio file
    duration=$(ffprobe -v quiet -show_entries format=duration -of csv=p=0 "$audio_file")
    
    echo "Processing Day ${day_num}: ${basename_audio} (duration: ${duration}s)"
    
    # Generate the video: loop the background image for the duration of the audio
    # Use the audio as the soundtrack
    output_file="${OUTPUT_DIR}/${output_name}.mp4"
    
    ffmpeg -y \
        -loop 1 \
        -i "$BACKGROUND" \
        -i "$audio_file" \
        -c:v libx264 \
        -t "$duration" \
        -c:a aac \
        -b:a 192k \
        -pix_fmt yuv420p \
        -vf "scale=1280:720" \
        "$output_file"
    
    echo "  -> Saved to: $output_file"
    ((count++))
done

echo ""
echo "==============================================================="
echo "Generated $count videos in $OUTPUT_DIR/ directory"
echo "==============================================================="