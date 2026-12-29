"""Verify the typeset paper and optionally render a Poppler contact sheet."""
import argparse
from pathlib import Path
import re
import subprocess as sp
import tempfile

import fitz

HERE = Path(__file__).resolve().parent
REV = 'bf42b174543b59e3bc4c0b161e42626de90ab432'
BASE = 'https://github.com/Clickybunty/Collatz/blob/'+REV+'/'
PDF = HERE/'collatz_forschung.pdf'


def check():
    if not __debug__:
        raise RuntimeError('Assertions required')
    source = '\n'.join((HERE/f).read_text(encoding='utf8')
                       for f in ('collatz_forschung.tex','references.bib'))
    refs = set(re.findall(r'\\src\{([^}]+)\}',source))
    files = set(sp.check_output(['git','ls-tree','-r','--full-tree','--name-only',REV],
                                cwd=HERE,encoding='utf8').splitlines())
    assert refs <= files, refs-files
    visited = set()
    rows = re.findall(r'^(\d+)\s*&', source, re.M)
    assert rows[-33:] == list(map(str,range(1,34)))
    with fitz.open(PDF) as doc:
        pages = []
        for page in doc:
            t = page.get_text()
            pages.append(t)
            assert len(t)>650 and '??' not in t and '\ufffd' not in t, page.number+1
            for box in page.get_text('blocks'):
                assert box[0] > 28 and box[1] > 15 and box[2] < page.rect.width-28 and box[3] < page.rect.height-15, (page.number+1,box)
            for link in page.get_links():
                url = link.get('uri','')
                if url.startswith(BASE):
                    visited.add(url[len(BASE):])
                if link['kind'] == fitz.LINK_GOTO:
                    assert 0 <= link['page'] < len(doc)
        assert refs == visited, (refs-visited,visited-refs)
        text = ' '.join(' '.join(pages).split())
        for part in ('190537', '301994', '269872', '691374249164', '13412',
                     'keinen vollständigen Beweis', 'Literatur und Quellenverzeichnis'):
            assert part in text, part
        print(len(doc), 'pages,',len(visited),'distinct repository links, 33 criteria OK')
        print('Text boundaries, internal links and key statements OK')
        assert len(doc) == 30 and '1007494094843' in text
    revision = 'f029a4af7edf90008c966d42599c8843617b730c'
    base = 'https://github.com/Clickybunty/Collatz/blob/'+revision+'/'
    files = set(sp.check_output(['git','ls-tree','-r','--full-tree','--name-only',revision],
                                cwd=HERE,encoding='utf8').splitlines())
    math = []
    for lang in ['DE','EN']:
        stem = 'Teiler_'+lang
        src = (HERE/(stem+'.tex')).read_text('utf8')
        # German names the modulus first, English names the inverse first.
        src = src.replace('inverse $267256387851$ modulo $2^{40}$',
                          'modulo $2^{40}$ inverse $267256387851$')
        math.append(re.findall(r'\d+',src))
        with fitz.open(HERE/(stem+'.pdf')) as doc:
            assert len(doc) == 2
            links = {a['uri'] for p in doc for a in p.get_links()}
            assert len(links) == 6 and all(u.startswith(base) and u[len(base):] in files for u in links)
            for p in doc:
                assert len(p.get_text()) > 1200 and '??' not in p.get_text()
                for x,y,r,b,*_ in p.get_text('blocks'):
                    assert 28 < x < r < p.rect.width-28 and 15 < y < b < p.rect.height-15
    assert math[0] == math[1]
    print('DE/EN numbers, page boxes and links OK')


def render(dest):
    from PIL import Image, ImageOps
    dest.mkdir(exist_ok=True, parents=True)
    with tempfile.TemporaryDirectory() as work:
        sp.run(['pdftoppm','-scale-to','860','-png',str(PDF),str(Path(work)/'page')],check=True)
        images = sorted(Path(work).glob('page-*.png'))
        for start in range(0,len(images),6):
            sheet = Image.new('RGB',(3*391,2*552),'#c4cbd0')
            for j, path in enumerate(images[start:start+6]):
                with Image.open(path) as im:
                    small = ImageOps.contain(im, (386,547), Image.Resampling.LANCZOS)
                    sheet.paste(small, (j%3*391+2,j//3*552+2))
            sheet.save(dest/('sheet-%02d.png' % (start+1)))
    print('Rendered',len(images),'pages')


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--render',type=Path)
    args = parser.parse_args()
    check()
    if args.render:
        render(args.render)
