import json
import random
from pathlib import Path

DATA_DIR = Path(__file__).parent / "data"
PROMPT_FILE = DATA_DIR / "prompts.jsonl"
OUTPUT_FILE = DATA_DIR / "training_data.jsonl"

STYLES = ["concise", "detailed", "conversational", "technical", "educational"]
GOALS = [
    "Generate code",
    "Explain concept",
    "Create recipe",
    "Write email",
    "Summarize text",
    "Solve problem",
    "Answer question",
]

def generate_dataset(num_samples: int = 1000):
    DATA_DIR.mkdir(exist_ok=True)
    
    with open(PROMPT_FILE, "w", encoding="utf-8") as pf:
        for i in range(num_samples):
            prompt = f"{random.choice(['Write', 'Create', 'Explain', 'Generate', 'Describe'])} {random.choice(['a', 'an'])} {random.choice(STYLES)} {random.choice(GOALS)}"
            entry = {"prompt": prompt, "style": random.choice(STYLES), "goal": random.choice(GOALS)}
            pf.write(json.dumps(entry, ensure_ascii=False) + "\n")
    
    print(f"Generated {num_samples} prompts to {PROMPT_FILE}")

if __name__ == "__main__":
    generate_dataset()