import yt_dlp
import json

# Medical ASL video sources
video_sources = {
    "medicine": "https://youtube.com/shorts/XXXXX",  # Replace with actual URLs
    "pain": "https://youtube.com/shorts/XXXXX",
    "doctor": "https://youtube.com/shorts/XXXXX",
    # Add more URLs from YouTube ASL channels
}

def download_sign_video(word, url):
    ydl_opts = {
        'format': 'best[height<=480]',
        'outtmpl': f'assets/signs/{word}.%(ext)s',
        'postprocessors': [{
            'key': 'FFmpegVideoConvertor',
            'preferedformat': 'mp4',
        }],
    }
    
    with yt_dlp.YoutubeDL(ydl_opts) as ydl:
        ydl.download([url])
        print(f"✅ Downloaded: {word}.mp4")

# Download all videos
for word, url in video_sources.items():
    try:
        download_sign_video(word, url)
    except Exception as e:
        print(f"❌ Failed to download {word}: {e}")
