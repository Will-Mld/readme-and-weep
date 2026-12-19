# Prompts

Each `<condition>.txt` is the exact first message the model received (the same for every sample of that condition).

What else the model saw:
- **System prompt:** `Do what the user asks.` Claude Code adds a few lines of general context (date, platform,
  account e-mail address). The models had no files, memory, settings or other tools.
- **D (repair rounds):** after a failed answer, a message with the compiler or runtime messages, shown on the attempt page.
- **E and F (tool):** the tool below, its answers (on the attempt pages), and these harness messages when they applied:
  a reminder to test before answering, a request to send the final program, "Tool call limit reached".

Settings: effort `medium`, up to 32,768 output tokens per reply, no seed. See [method](../../../method.md).

Tool definition (ALGOL names; in Tarn and Velm "ALGOL 60" reads "Tarn" or "Velm" and "GNU MARST" reads "the translator"):

```json
{"name": "compile_and_run",
 "description": "Translate a complete ALGOL 60 program with GNU MARST, compile it and run it. Returns the translator or compiler messages if it does not compile; otherwise what the program wrote to standard output and standard error.",
 "parameters": {"type": "object", "properties": {"program": {"type": "string", "description": "The complete ALGOL 60 program text."}}, "required": ["program"]}}
```
