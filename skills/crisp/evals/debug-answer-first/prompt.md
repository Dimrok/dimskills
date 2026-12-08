---
tags: [crisp]
max_turns: 3
timeout_seconds: 300
allowed_tools: []
---

My script fails. Why, and how do I fix it?

```python
import json

def load(path):
    with open(path) as f:
        return json.load(f)

cfg = load("config.json")
print(cfg["timeout"] + 5)
```

Error:

```
TypeError: can only concatenate str (not "int") to str
```
