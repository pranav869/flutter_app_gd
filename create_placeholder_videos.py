import cv2
import numpy as np

def create_placeholder_video(word, output_path):
    """Create simple placeholder video with text"""
    width, height = 480, 480
    fps = 30
    duration = 3  # 3 seconds
    
    fourcc = cv2.VideoWriter_fourcc(*'mp4v')
    out = cv2.VideoWriter(output_path, fourcc, fps, (width, height))
    
    for frame_num in range(fps * duration):
        # Create blue background
        frame = np.ones((height, width, 3), dtype=np.uint8) * 100
        
        # Add text
        font = cv2.FONT_HERSHEY_SIMPLEX
        text = word.upper()
        text_size = cv2.getTextSize(text, font, 2, 3)[0]
        text_x = (width - text_size[0]) // 2
        text_y = (height + text_size[1]) // 2
        
        cv2.putText(
    frame,
    text,
    (50, height // 2),
    font,
    2,                  # font scale
    (255, 255, 255),
    5,                  # thickness (this makes it bold)
    cv2.LINE_AA
)
        
        out.write(frame)
    
    out.release()
    print(f"✅ Created placeholder: {output_path}")

# Create placeholders for essential medical terms
essential_terms = [
    'medicine', 'pain', 'doctor', 'hospital', 'fever',
    'headache', 'chest', 'stomach', 'prescription', 'tablet',
    'test', 'injection', 'blood', 'take', 'rest',
    'morning', 'night', 'yes', 'no', 'good'
]

for term in essential_terms:
    create_placeholder_video(term, f'assets/signs/{term}.mp4')
