#!/usr/bin/env python3
"""Fill {{SNIPPET:name}} in newton.template.md with the exact declaration from Infinitesimals.lean."""
import re, sys
src = open('Infinitesimals.lean').read().split('\n')
def grab(name):
    pat = re.compile(r'^(theorem|def) (?:[\w.]*\.)?' + re.escape(name) + r'\b')
    # also match "Infinitesimal.abs_lt_real" style by full name
    for i, l in enumerate(src):
        if pat.match(l):
            j = i
            while j > 0 and src[j-1].strip().startswith(('/--', '-/')) or (j > 0 and src[j-1].strip().endswith('-/') ):
                j -= 1
            # walk back over a doc comment block
            k = i
            if src[i-1].strip().endswith('-/'):
                k = i-1
                while not src[k].strip().startswith('/--'): k -= 1
            e = i + 1
            while e < len(src) and src[e].strip() != '': e += 1
            return '\n'.join(src[k:e])
    sys.exit('snippet not found: ' + name)
t = open('newton.template.md').read()
out = re.sub(r'\{\{SNIPPET:(\w+)\}\}', lambda m: grab(m.group(1)), t)
open('newton.md', 'w').write(out)
print('wrote newton.md')
