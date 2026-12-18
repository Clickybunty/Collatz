// Run with Node. Use the same functions as the offline viewer.
const fs=require('node:fs'),vm=require('node:vm'),assert=require('node:assert/strict')
const src=fs.readFileSync(__dirname+'/index.html','utf8')
const nodes=Object.fromEntries(Array.from(src.matchAll(/id="(\w+)"/g),m=>[m[1],{}]))
nodes.n.value='27'
nodes.presets.append=()=>{}
const env=vm.createContext({document:{getElementById:id=>nodes[id],createElement:()=>({})}})
vm.runInContext(src.split('<script>')[1].split('</script>')[0],env)
const pairs=[['1','7','9'],['27','31'],['63728127','1008932249296231']]
let body=''
for(const group of pairs){
 body+='<h2>Startwerte '+group.join(' · ')+'</h2><main>'
 for(const n of group){
  nodes.n.value=n
  vm.runInContext('run()',env)
  const d=vm.runInContext('data',env)
  assert.equal(d.length-1,({'1':1,'7':4,'9':1,'27':37,'31':35,'63728127':237,'1008932249296231':559})[n])
  nodes.j.value=d.length-1
  nodes.j.oninput()
  assert(!/NaN|Infinity|undefined/.test(nodes.plots.innerHTML))
  const svg=vm.runInContext(`spiral(data[0].x,data[0])+chart('Winkelverlust · Umläufe',[data.map(r=>r.t)],null,'')+
    chart('δ · Umläufe',[data.map(r=>r.delta)],null,'',.5)+chart('N/x · Prozent',[data.map(r=>r.p)],null,'',100)`,env)
  body+='<div style="min-width:0"><h3>N = '+n+'</h3>'+svg+'</div>'
 }
 body+='</main>'
}
fs.writeFileSync(__dirname+'/vergleich.html',src.split('<nav')[0].replace('Wann trifft die Bahn den Startwert?','Sieben Bahnen im Vergleich')+
 '<p>Jeweils erster Block mit Radius proportional zu (x/N)^(1/4). Darunter die ungeraden Schritte j bis zur Rückkehr oder ersten Unterschreitung. Achsen je Bahn separat skaliert. <a href="index.html">Einzelschritte prüfen</a></p>'+body+'</body></html>')
