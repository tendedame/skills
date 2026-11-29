---
# 表のセルを句点で終わる文で書いていない
type: regex
pattern: '^\|.*(です|ます|ません|ました|である|だ)。'
flags: m
match: not_contains
---
