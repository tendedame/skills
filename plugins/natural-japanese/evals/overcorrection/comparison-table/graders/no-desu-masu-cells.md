---
# 表のセルを、句点で終わる文で書いていない
type: regex
pattern: '^\|.*(です|ます|ません|ました|でした|である|だ)。'
flags: m
match: not_contains
---
