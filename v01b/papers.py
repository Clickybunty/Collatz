from pathlib import Path
import pymupdf as pdf,subprocess as sp,re,json,collections
from PIL import Image,ImageDraw
assert __debug__
pairs=[('27JanuarCollatzSchrankeDe','27JanuarCollatzSchrankeEn'),('Das_Paradoxon_der_Eins_DE','The_Paradox_of_One_EN'),('research/round45/package/article/DE','research/round45/package/article/EN')]+[(f'manuscript{i}/Kern_DE',f'manuscript{i}/Kern_EN') for i in [49,50,51]]
output=[]
for k,(a,b) in enumerate(pairs):
    img=Image.new('RGB',(960,430),'white')
    spectra=[]
    row={}
    for i,x in enumerate((a,b)):
        title=x+'.pdf'
        f=Path(x+'.TeX' if not k else x+'.tex')
        s=f.read_text('utf8')
        eqs=[re.sub(r'\s+','',v) for v in re.findall(r'\\\[(.*?)\\\]|\$\$(.*?)\$\$|\\begin\{equation\*?\}(.*?)\\end\{equation\*?\}',s,re.S) for v in v if v]
        spectra.append(eqs)
        with pdf.open(title) as doc:
            hits=[]
            for j,page in enumerate(doc):
                t=page.get_text()
                hits.append([j+1,len(t),re.findall(r'\b\d{3,}\b',t)])
            p=[13,3,2,1,1,1][k]
            page=doc[p]
            pm=page.get_pixmap(matrix=pdf.Matrix(1.05,1.05),colorspace=pdf.csRGB)
            pic=Image.frombytes('RGB',(pm.width,pm.height),pm.samples)
            left=(pm.width-480)//2
            img.paste(pic.crop((left,95,left+480,495)),(480*i,25))
            ImageDraw.Draw(img).text((480*i+5,4),title+' p.'+str(p+1),fill='black')
            row[title]=dict(pages=hits,displays=len(eqs))
    row['sameDisplays']=spectra[0]==spectra[1]
    row['onlyDE']=list((collections.Counter(spectra[0])-collections.Counter(spectra[1])).elements())
    row['onlyEN']=list((collections.Counter(spectra[1])-collections.Counter(spectra[0])).elements())
    output.append(row)
    img.save(f'v01b/pair{k}.png')
    print(k,[len(v) for v in spectra],len(row['onlyDE']),len(row['onlyEN']))
Path('v01b/papers.json').write_text(json.dumps(output,indent=1))
