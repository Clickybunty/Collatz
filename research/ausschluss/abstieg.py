"""Exact descent for possible minima. No dependencies or files written."""
import argparse


def trace(r, width, stop=False):
    x, p = r, 1
    for _ in range(width):
        if x & 1:
            x, p = (3*x + 1)//2, 3*p
        else:
            x //= 2
        if stop and x < r:
            return None
    return x, p


def certify(bits):
    width, jump = 22, 12
    mod, limit = 1 << width, 1 << bits
    table = [trace(i, jump) for i in range(1 << jump)]
    count = skipped = checked = 0
    for r in range(3, mod, 4):
        pair = trace(r, width, True)
        if pair is None:
            skipped += limit // mod
            continue
        count += 1
        base, mult = pair
        for n in range(r, limit, mod):
            if n % 3 == 0:
                skipped += 1
                continue
            checked += 1
            x = base + (n >> width)*mult
            steps = width
            while x >= n:
                if steps >= 2048:
                    raise RuntimeError(f'unresolved: {n} at {steps}')
                y, p = table[x & 4095]
                x = y + p*(x >> jump)
                steps += jump
    if skipped + checked != limit // 4:
        raise RuntimeError('coverage')
    print(f'H={limit} classes={count} skipped={skipped} checked={checked} OK')


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('bits', type=int, choices=[22, 30, 33])
    certify(parser.parse_args().bits)
