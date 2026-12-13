# Prompts

Each `<condition>.txt` is the exact first message the model received (the same for every sample of that
condition; if samples had differed, the file would list each one).

What else the model saw:
- **D (repair rounds):** after a failed answer, a message with the compiler/runtime messages, shown in each
  attempt page.
- **E/F and F-Tarn (tool):** the tool definition below, the tool's answers (in the attempt pages), and these
  harness messages when they applied: a reminder to test before answering, "Tool call limit reached",
  "Time is up" / "The conversation is getting too long", "You ran out of output space".
- No system prompt was used. Settings: `think: true`, seed per sample, `num_ctx` and `num_predict` as in
  [method](../../../method.md).

Tool definition (ALGOL names; in Tarn "ALGOL 60" reads "Tarn" and "GNU MARST" reads "the translator"):

```json
{"type": "function", "function": {"name": "compile_and_run",
  "description": "Translate a complete ALGOL 60 program with GNU MARST, compile it and run it. Returns the translator or compiler messages if it does not compile; otherwise what the program wrote to standard output and standard error.",
  "parameters": {"type": "object", "properties": {"program": {"type": "string", "description": "The complete ALGOL 60 program text."}}, "required": ["program"]}}}
```
