import numpy as np
import os

try:
    import cv2
    FONT = cv2.FONT_HERSHEY_SIMPLEX
except AttributeError:
    print("⚠️  OpenCV font issue detected, using alternative...")
    import cv2
    FONT = 0  # Fallback font

# Create output folder
os.makedirs('assets/signs', exist_ok=True)

# Complete list of ALL words needed
all_words = [
    # Question words and pronouns
    'do', 'does', 'did', 'you', 'your', 'yours', 'i', 'my', 'me',
    'we', 'us', 'our', 'have', 'has', 'had', 'what', 'where', 'when',
    'how', 'why', 'who', 'which',
    
    # Common verbs
    'is', 'are', 'am', 'was', 'were', 'be', 'been',
    'feel', 'feeling', 'felt', 'take', 'taking', 'took',
    'need', 'needed', 'want', 'wanted', 'can', 'cannot',
    'will', 'should', 'must', 'go', 'going', 'come', 'coming',
    'get', 'getting', 'see', 'seeing', 'know', 'understand',
    
    # Body parts
    'chest', 'pain', 'head', 'stomach', 'abdomen', 'belly',
    'throat', 'neck', 'back', 'shoulder', 'arm', 'arms',
    'hand', 'hands', 'leg', 'legs', 'foot', 'feet',
    'heart', 'lung', 'lungs', 'kidney', 'kidneys', 'liver',
    'eye', 'eyes', 'ear', 'ears', 'nose', 'mouth',
    'tooth', 'teeth', 'face', 'skin', 'bone', 'bones', 'muscle',
    
    # Symptoms
    'hurt', 'hurting', 'ache', 'aching', 'sore',
    'fever', 'temperature', 'hot', 'headache',
    'cough', 'coughing', 'cold', 'flu', 'dizzy',
    'sick', 'illness', 'tired', 'weak', 'weakness',
    'nausea', 'vomit', 'vomiting', 'swelling', 'swollen',
    'bleeding', 'bleed', 'infection', 'infected',
    
    # Medical terms
    'medicine', 'medication', 'drug', 'drugs', 'prescription',
    'tablet', 'tablets', 'pill', 'pills', 'capsule', 'capsules',
    'dose', 'dosage', 'doctor', 'physician', 'nurse',
    'hospital', 'clinic', 'pharmacy', 'pharmacist',
    'test', 'tests', 'testing', 'examination', 'exam', 'checkup',
    'scan', 'scanning', 'xray', 'blood', 'injection', 'shot',
    'vaccine', 'vaccination', 'surgery', 'operation',
    'appointment', 'emergency', 'urgent', 'ambulance',
    
    # Instructions and actions
    'swallow', 'eat', 'eating', 'drink', 'drinking',
    'water', 'food', 'rest', 'resting', 'sleep', 'sleeping',
    'exercise', 'walk', 'walking', 'sit', 'sitting',
    'stand', 'standing', 'lie', 'lying',
    
    # Time references
    'morning', 'afternoon', 'evening', 'night',
    'day', 'daily', 'today', 'tonight', 'tomorrow', 'yesterday',
    'week', 'weekly', 'month', 'monthly', 'year',
    'hour', 'hours', 'minute', 'minutes', 'time',
    'now', 'later', 'soon', 'before', 'after',
    
    # Numbers
    'one', 'two', 'three', 'four', 'five',
    'six', 'seven', 'eight', 'nine', 'ten',
    'once', 'twice', 'first', 'second', 'third',
    
    # Common words
    'yes', 'no', 'ok', 'okay', 'alright',
    'please', 'thank', 'thanks', 'sorry', 'excuse', 'help',
    'good', 'fine', 'well', 'bad', 'better', 'worse', 'best', 'worst',
    'more', 'less', 'much', 'many', 'little', 'few',
    'all', 'some', 'any', 'none', 'every', 'each',
    
    # Prepositions and articles
    'for', 'with', 'without', 'from', 'to',
    'in', 'on', 'at', 'by', 'about',
    'the', 'a', 'an',
    
    # Conjunctions
    'and', 'or', 'but', 'if', 'then', 'because', 'so',
]

def create_sign_video(word, output_path):
    """Create a placeholder sign language video with text"""
    width, height = 480, 480
    fps = 30
    duration = 3
    
    try:
        fourcc = cv2.VideoWriter_fourcc(*'mp4v')
    except:
        fourcc = cv2.VideoWriter_fourcc('m', 'p', '4', 'v')
    
    out = cv2.VideoWriter(output_path, fourcc, fps, (width, height))
    
    if not out.isOpened():
        print(f"❌ Failed to create video writer for {word}")
        return False
    
    for frame_num in range(fps * duration):
        # Create gradient background
        frame = np.zeros((height, width, 3), dtype=np.uint8)
        for y in range(height):
            blue = int(100 + (y / height) * 50)
            red = int(50 + (y / height) * 100)
            frame[y, :] = [blue, 80, red]
        
        # Main word text
        text = word.upper()
        
        try:
            # Try with FONT_HERSHEY_SIMPLEX
            text_size = cv2.getTextSize(text, cv2.FONT_HERSHEY_SIMPLEX, 2.5, 4)[0]
            text_x = (width - text_size[0]) // 2
            text_y = (height + text_size[1]) // 2
            
            # Shadow
            cv2.putText(frame, text, (text_x + 4, text_y + 4), 
                       cv2.FONT_HERSHEY_SIMPLEX, 2.5, (0, 0, 0), 4)
            # Main text
            cv2.putText(frame, text, (text_x, text_y), 
                       cv2.FONT_HERSHEY_SIMPLEX, 2.5, (255, 255, 255), 4)
            
            # Subtitle
            subtitle = "ASL Sign"
            sub_size = cv2.getTextSize(subtitle, cv2.FONT_HERSHEY_SIMPLEX, 0.8, 2)[0]
            sub_x = (width - sub_size[0]) // 2
            sub_y = text_y + 70
            cv2.putText(frame, subtitle, (sub_x, sub_y), 
                       cv2.FONT_HERSHEY_SIMPLEX, 0.8, (220, 220, 220), 2)
        except Exception as e:
            # Fallback: just use basic font
            cv2.putText(frame, text, (100, 240), FONT, 2, (255, 255, 255), 3)
        
        out.write(frame)
    
    out.release()
    return True

# Create all videos
print("🎬 Creating sign language placeholder videos...")
print(f"📁 Output folder: assets/signs/")
print(f"📊 Total videos to create: {len(all_words)}\n")

success_count = 0
failed_words = []

for i, word in enumerate(all_words, 1):
    output_file = f'assets/signs/{word}.mp4'
    
    if create_sign_video(word, output_file):
        success_count += 1
        print(f"✅ [{i}/{len(all_words)}] Created: {word}.mp4")
    else:
        failed_words.append(word)
        print(f"❌ [{i}/{len(all_words)}] Failed: {word}.mp4")

print(f"\n🎉 SUCCESS! Created {success_count}/{len(all_words)} sign language videos")
print(f"📁 All videos saved in: assets/signs/")

if failed_words:
    print(f"\n⚠️  Failed to create {len(failed_words)} videos: {', '.join(failed_words)}")

print("\n📝 Example sentences that will work:")
print("   Doctor: 'Do you have chest pain?'")
print("   Videos: do.mp4 → you.mp4 → have.mp4 → chest.mp4 → pain.mp4")
print("\n   Doctor: 'Take medicine two times daily'")
print("   Videos: take.mp4 → medicine.mp4 → two.mp4 → day.mp4")
print("\n✅ Ready to run: flutter run")
