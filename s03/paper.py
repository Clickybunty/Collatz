from pathlib import Path
import tempfile,subprocess as sp,shutil,pymupdf as pdf
from PIL import Image
assert __debug__
with tempfile.TemporaryDirectory() as t:
 pages=[]
 for lang in ('DE','EN'):
    p=sp.run(['pdflatex','-interaction=nonstopmode','-halt-on-error','-output-directory='+t,'s03/'+lang+'.tex'],stdout=sp.PIPE,stderr=sp.STDOUT)
    log=p.stdout.decode('utf8','replace')
    print(log[-320:]);assert p.returncode==0
    print([x for x in log.splitlines() if 'Overfull' in x])
    f=Path(t)/(lang+'.pdf')
    with pdf.open(f) as doc:
        print(lang,len(doc))
        for page in doc:
            pix=page.get_pixmap(matrix=pdf.Matrix(.58,.58))
            pages.append(Image.frombytes('RGB',(pix.width,pix.height),pix.samples))
    shutil.copyfile(f,'s03/'+lang+'.pdf')
 w,h=pages[0].size
 out=Image.new('RGB',(2*w,((len(pages)+1)//2)*h),'white')
 for i,img in enumerate(pages):out.paste(img,((i%2)*w,(i//2)*h))
 out.save('s03/layout.png')


