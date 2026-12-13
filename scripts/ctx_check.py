"""Check the Ollama server's default context: send a ~32k-token prompt WITHOUT num_ctx
and see whether a code word at the very start survives."""
import json, subprocess, sys, urllib.request
URL = "http://localhost:11434/api/generate"
def gen(p):
    r = urllib.request.Request(URL, data=json.dumps(p).encode(), headers={"Content-Type": "application/json"})
    with urllib.request.urlopen(r, timeout=900) as f:
        return json.load(f)
def ps():
    return subprocess.run(["ollama", "ps"], capture_output=True, text=True).stdout.strip()
model = sys.argv[1] if len(sys.argv) > 1 else "gemma4:e4b"
filler = " ".join(f"Line {i}: the weather report says nothing important today." for i in range(2200))
prompt = ("Remember this: the secret code word is QUOKKA-4471.\n" + filler +
          "\n\nWhat is the secret code word given at the very beginning? Reply with the code word only.")
gen({"model": model, "keep_alive": 0, "prompt": ""})            # make sure it loads fresh
d = gen({"model": model, "prompt": prompt, "stream": False, "think": False, "options": {"num_predict": 30}})
print(f"model={model}  num_ctx NOT set in request")
print(f"prompt_eval_count={d.get('prompt_eval_count')}  answer={d.get('response', '').strip()[:40]!r}")
print(ps())
gen({"model": model, "keep_alive": 0, "prompt": ""})            # unload
