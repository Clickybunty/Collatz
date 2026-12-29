"""Build the manuscript from source in a fresh directory, fail on bad references."""
from pathlib import Path
import os
import re
import shutil
import subprocess as sp
import tempfile

HERE = Path(__file__).resolve().parent
STEM = 'collatz_forschung'


def run(cmd, d):
    p = sp.run(cmd, cwd=d, stdout=sp.PIPE, stderr=sp.STDOUT)
    if p.returncode:
        print(p.stdout.decode('utf8', 'replace')[-2800:])
        raise SystemExit(p.returncode)


def build():
    latex = ['pdflatex', '-interaction=nonstopmode', '-halt-on-error',
             '-file-line-error', '-no-shell-escape']
    version = sp.check_output(['pdflatex', '--version']).decode('utf8','replace')
    print(version.splitlines()[0])
    if 'MiKTeX' in version:
        latex.insert(1, '--disable-installer')
    os.environ.setdefault('SOURCE_DATE_EPOCH', '1798502400')
    source = '\n'.join((HERE/f).read_text(encoding='utf8')
                       for f in (STEM+'.tex', 'references.bib'))
    for target in re.findall(r'\\src\{([^}]+)\}',source):
        if not (HERE.parent/target).is_file():
            raise ValueError('Missing source: '+target)
    with tempfile.TemporaryDirectory(prefix='collatz_tex_') as work:
        d = Path(work)
        for name in (STEM+'.tex','references.bib'):
            shutil.copyfile(HERE/name, d/name)
        run(latex+[STEM+'.tex'], d)
        run(['bibtex',STEM], d)
        for _ in range(3):
            run(latex+[STEM+'.tex'], d)
        log = (d/(STEM+'.log')).read_text(encoding='utf8',errors='replace')
        bib = (d/(STEM+'.blg')).read_text(encoding='utf8',errors='replace')
        problems = [line for line in (log+'\n'+bib).splitlines() if
                    re.search(r'Warning|Overfull|Missing character|^!|undefined references',line)]
        if problems:
            print('\n'.join(problems))
            raise SystemExit('Fix layout, missing characters or references.')
        print('Underfull boxes:',log.count('Underfull'))
        print(re.search(r'Output written on .*?\d+ pages?',log,re.S)[0])
        shutil.copyfile(d/(STEM+'.pdf'),HERE/(STEM+'.pdf'))
    print('BibTeX, cross-references, source links and TeX log OK')
    for stem in ('Teiler_DE','Teiler_EN'):
        with tempfile.TemporaryDirectory() as work:
            d = Path(work)
            shutil.copyfile(HERE/(stem+'.tex'), d/(stem+'.tex'))
            for _ in range(2):
                run(latex+[stem+'.tex'], d)
            log = (d/(stem+'.log')).read_text('utf8', errors='replace')
            issues = [line for line in log.splitlines() if
                      re.search(r'Warning|Overfull|Missing character|^!',line)]
            if issues:
                raise ValueError(issues)
            shutil.copyfile(d/(stem+'.pdf'), HERE/(stem+'.pdf'))
            print(stem, 'OK')


if __name__ == '__main__':
    build()
