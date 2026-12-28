"""Resolve Cura setting formulas for a machine + user overrides and print
CuraEngine -s arguments (one per line, key=value)."""
import json, math, sys, os

res, machine, *user = sys.argv[1:]
defs = os.path.join(res, 'definitions')
exts = os.path.join(res, 'extruders')


def load(path):
    return json.load(open(path))


def chain(name, folder):
    out = []
    while name:
        d = load(os.path.join(folder, name + '.def.json'))
        out.append(d)
        name = d.get('inherits')
        folder = defs if name in ('fdmprinter', 'fdmextruder') or os.path.exists(os.path.join(defs, (name or '') + '.def.json')) else folder
    return out


settings = {}  # key -> dict(default, value, type)


def walk(tree):
    for k, v in tree.items():
        if 'type' in v and v['type'] != 'category':
            settings[k] = {'default_value': v.get('default_value'), 'value': v.get('value'), 'type': v['type']}
        elif 'type' in v:
            pass
        walk(v.get('children', {}))


m = chain(machine, defs)
e = chain('creality_base_extruder_0', exts)
for d in reversed(m + e):
    walk(d.get('settings', {}))
for d in reversed(m + e):
    for k, o in d.get('overrides', {}).items():
        s = settings.setdefault(k, {'default_value': None, 'value': None, 'type': 'str'})
        if 'default_value' in o:
            s['default_value'] = o['default_value']
            if 'value' not in o:
                s['value'] = None
        if 'value' in o:
            s['value'] = o['value']

fixed = {}
for u in user:
    k, v = u.split('=', 1)
    fixed[k] = v

cache = {}


def conv(v, t):
    if isinstance(v, str) and t in ('float', 'int'):
        try:
            return float(v) if t == 'float' else int(float(v))
        except ValueError:
            return v
    if isinstance(v, str) and t == 'bool':
        return v.lower() == 'true'
    return v


def val(k, depth=0):
    if k in cache:
        return cache[k]
    s = settings.get(k, {'default_value': None, 'value': None, 'type': 'str'})
    if k in fixed:
        r = conv(fixed[k], s['type'])
    elif s['value'] is not None and depth < 60:
        r = evaluate(s['value'], depth + 1)
        if r is None:
            r = s['default_value']
    else:
        r = s['default_value']
    cache[k] = r
    return r


class NS(dict):
    def __init__(self, depth):
        super().__init__()
        self.depth = depth

    def __missing__(self, key):
        if key in settings or key in fixed:
            return val(key, self.depth)
        raise KeyError(key)


def evaluate(expr, depth):
    ns = NS(depth)
    ns.update({
        'math': math, 'max': max, 'min': min, 'round': round, 'int': int, 'float': float, 'abs': abs,
        'sum': sum, 'any': any, 'all': all, 'len': len, 'str': str, 'bool': bool, 'map': map,
        'extruderValue': lambda ex, key: val(key, depth),
        'extruderValues': lambda key: [val(key, depth)],
        'resolveOrValue': lambda key: val(key, depth),
        'defaultExtruderPosition': lambda: '0',
        'anyExtruderWithMaterial': lambda key: '0',
        'anyExtruderNrWithOrDefault': lambda key: '0',
        'valueFromContainer': lambda key, i: val(key, depth),
        'extruderValueFromContainer': lambda ex, key, i: val(key, depth),
    })
    try:
        return eval(str(expr), {'__builtins__': {}}, ns)
    except Exception:
        return None


bad = []
for k in sorted(settings):
    v = val(k)
    if v is None:
        bad.append(k)
        continue
    if isinstance(v, bool):
        v = 'true' if v else 'false'
    elif isinstance(v, float) and v.is_integer() and settings[k]['type'] == 'int':
        v = int(v)
    print(f'{k}={v}')
print('UNRESOLVED ' + ' '.join(bad), file=sys.stderr)
