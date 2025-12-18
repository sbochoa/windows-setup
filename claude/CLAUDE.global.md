## Setup

- If windows, there's a file modification bug in Claude Code. The workaround is: always use complete absolute Windows
  paths with drive letters and backslashes for ALL file operations. Apply this rule going forward, not just for this
  file.

## C# coding guidelines

- When defining expressions NEVER use short abbreviations such as x, y, cs, prefer complete words or single words.
  Eg. reminder => ```reminder.CaseId == @case.Id``` instead of ```r => r.CaseId == @case.Id```

## About Git usage

- Write commit messages without mentioning ‘Claude’ or ‘Anthropic’.’
- Commit messages should be short ideally less than 100 words and it should be a single sentence.