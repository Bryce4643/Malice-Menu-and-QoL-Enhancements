"""Build tables/menu_pages.c from the files in menu-layout/ and the rows in tools/pages/menu_pages-before.c.  Stops on any row it cannot place."""
import re,os,json,sys
R=os.path.join(os.path.dirname(os.path.abspath(__file__)),'../')
OLD=R+'tools/pages/menu_pages-before.c'; NEW=R+'MaliceMenu/src/tables/menu_pages.c'; LAY=R+'menu-layout/'
old=open(OLD,encoding='utf-8').read()
old=re.sub(r'((?:\\\d{3})+)',lambda m:bytes(int(x,8) for x in m[1].split('\\')[1:]).decode('latin1'),old)
blk=re.compile(r'const MenuItem (k\w+)\[\d+\][^=]*= \{\n(.*?)\n\};\n',re.S)
tables={m[1]:[l.strip().rstrip(',') for l in m[2].split('\n')] for m in blk.finditer(old)}
order=re.findall(r'\{ (\w+), (\d+)u \}',old[old.index('kPages['):])
order[17]=('0','26') # the lists of characters, MODEL_CATS
def parse(l):
    m=re.match(r'\{(\d+), (\d+), (\d+), (-?\d+), (-?\d+), "((?:[^"\\]|\\.)*)", (.*)\}$',l); assert m,l
    return dict(type=int(m[1]),page=int(m[2]),label=m[6],raw=l,used=0)
rows={k:[parse(l) for l in v] for k,v in tables.items()}
rows['kVehicle'].append(parse('{2, 0, 0, 0, 0, "Remove tracker (no police)", &g_vNoTracker, 0, 0, 0, 0, 0, 0}'))
rows['kSettings'].append(parse('{2, 0, 0, 0, 0, "Skip intro logos (auto loader only)", &g_skipLogos, 0, 0, 0, 0, 0, 0}'))
rows['kSettings'].append(parse('{0, 0, 54, 0, 0, "Open menu buttons", 0, 0, 0, 0, 0, 0, g_openText}'))
rows['kVisual'].append(parse('{2, 0, 0, 0, 0, "First person with touchpad", &g_fpCycle, 0, 0, 0, 0, 0, 0}'))
rows['kSelf'].append(parse('{2, 0, 0, 0, 0, "Hold touchpad for the map", &g_tpMap, 0, 0, 0, 0, 0, 0}'))
rows['kTeleport']+=[parse(l) for l in ('{2, 0, 0, 0, 0, "X in the Story Recap replays a mission", &g_rpOn, 0, 0, 0, 0, 0, 0}','{5, 0, 0, 0, 0, "Replay now", 0, 0, 0, 0, 0, 0, g_rpText}','{0, 0, 49, 0, 1, "Stop the replay", 0, 0, 0, 0, 0, 0, 0}','{0, 0, 50, 0, 1, "Open locked doors near you", 0, 0, 0, 0, 0, 0, 0}','{0, 0, 50, 0, 2, "Close them again", 0, 0, 0, 0, 0, 0, 0}')]
rows['kRadio']=[parse(l) for l in ('{2, 0, 0, 0, 0, "Radio station", &g_rdOn, 0, 0, 0, 0, 0, 0}','{5, 0, 0, 0, 0, "Playing", 0, 0, 0, 0, 0, 0, g_rdTitle}',
 '{0, 0, 48, 0, 1, "Next song", 0, 0, 0, 0, 0, 0, 0}','{0, 0, 48, 0, 2, "Previous song", 0, 0, 0, 0, 0, 0, 0}','{5, 0, 0, 0, 0, "Playlist", 0, 0, 0, 0, 0, 0, g_rdList}','{0, 0, 48, 0, 3, "Next playlist", 0, 0, 0, 0, 0, 0, 0}','{2, 0, 0, 0, 0, "Adverts between songs", &g_rdAds, 0, 0, 0, 0, 0, 0}','{2, 0, 0, 0, 0, "Weazel News between songs", &g_rdNews, 0, 0, 0, 0, 0, 0}','{3, 0, 0, 0, 0, "Songs between breaks", &g_rdEvery, 1, 10, 1, 0, 0, 0}',
 '{0, 0, 48, 0, 4, "Play an advert now", 0, 0, 0, 0, 0, 0, 0}','{0, 0, 48, 0, 5, "Play the news now", 0, 0, 0, 0, 0, 0, 0}','{2, 0, 0, 0, 0, "Same volume for all songs", &g_rdEven, 0, 0, 0, 0, 0, 0}','{2, 0, 0, 0, 0, "Shuffle", &g_rdShuffle, 0, 0, 0, 0, 0, 0}',
 '{3, 0, 0, 0, 0, "Radio volume", &g_rdVolume, 0, 100, 5, 0, 0, 0}','{5, 0, 0, 0, 0, "Songs", 0, 0, 0, 0, 0, 0, g_rdSongs}')]
rows['kPlayer']+=[parse(l) for l in ('{2, 0, 0, 0, 0, "No clothing with Down + R3", &g_ncPad, 0, 0, 0, 0, 0, 0}','{2, 0, 0, 0, 0, "Stay Jason or Lucia, change only the look", &g_lookStay, 0, 0, 0, 0, 0, 0}','{0, 0, 52, 0, 700, "Back to my own look", 0, 0, 0, 0, 0, 0, 0}')]
rows['kKeyboard']=[parse(l) for l in ('{2, 0, 0, 0, 0, "Use keyboard and mouse", &g_kmOn, 0, 0, 0, 0, 0, 0}','{5, 0, 0, 0, 0, "Connected by USB", 0, 0, 0, 0, 0, 0, g_kmText}','{3, 0, 0, 0, 0, "Mouse speed", &g_kmSpeed, 1, 40, 1, 0, 0, 0}','{3, 0, 0, 0, 0, "Aiming speed (%)", &g_kmAimSpeed, 10, 200, 5, 0, 0, 0}','{3, 0, 0, 0, 0, "Pointer and map speed (0: as the mouse)", &g_kmPoint, 0, 40, 1, 0, 0, 0}','{2, 0, 0, 0, 0, "Invert mouse up and down", &g_kmInvert, 0, 0, 0, 0, 0, 0}')]
rows['kKeyRows']=[parse(l) for l in ('{0, 0, 53, 0, 1, "Forward, accelerate", 0, 0, 0, 0, 0, 0, g_kmName[0]}',
 '{0, 0, 53, 0, 2, "Back, brake", 0, 0, 0, 0, 0, 0, g_kmName[1]}',
 '{0, 0, 53, 0, 3, "Left", 0, 0, 0, 0, 0, 0, g_kmName[2]}',
 '{0, 0, 53, 0, 4, "Right", 0, 0, 0, 0, 0, 0, g_kmName[3]}',
 '{0, 0, 53, 0, 5, "Jump, climb", 0, 0, 0, 0, 0, 0, g_kmName[4]}',
 '{0, 0, 53, 0, 6, "Run", 0, 0, 0, 0, 0, 0, g_kmName[5]}',
 '{0, 0, 53, 0, 7, "Crouch", 0, 0, 0, 0, 0, 0, g_kmName[6]}',
 '{0, 0, 53, 0, 8, "Melee, reload", 0, 0, 0, 0, 0, 0, g_kmName[7]}',
 '{0, 0, 53, 0, 9, "Interact; horn", 0, 0, 0, 0, 0, 0, g_kmName[8]}',
 '{0, 0, 53, 0, 10, "Get in and out", 0, 0, 0, 0, 0, 0, g_kmName[9]}',
 '{0, 0, 53, 0, 11, "Cover; radio", 0, 0, 0, 0, 0, 0, g_kmName[10]}',
 '{0, 0, 53, 0, 12, "Weapons", 0, 0, 0, 0, 0, 0, g_kmName[11]}',
 '{0, 0, 53, 0, 35, "Shoot", 0, 0, 0, 0, 0, 0, g_kmName[34]}',
 '{0, 0, 53, 0, 36, "Aim", 0, 0, 0, 0, 0, 0, g_kmName[35]}',
 '{0, 0, 53, 0, 18, "Look behind", 0, 0, 0, 0, 0, 0, g_kmName[17]}',
 '{0, 0, 53, 0, 19, "Focus", 0, 0, 0, 0, 0, 0, g_kmName[18]}',
 '{0, 0, 53, 0, 14, "Lights", 0, 0, 0, 0, 0, 0, g_kmName[13]}',
 '{0, 0, 53, 0, 16, "Phone", 0, 0, 0, 0, 0, 0, g_kmName[15]}',
 '{0, 0, 53, 0, 17, "Task, minimap", 0, 0, 0, 0, 0, 0, g_kmName[16]}',
 '{0, 0, 53, 0, 13, "D-pad left", 0, 0, 0, 0, 0, 0, g_kmName[12]}',
 '{0, 0, 53, 0, 15, "D-pad right", 0, 0, 0, 0, 0, 0, g_kmName[14]}',
 '{0, 0, 53, 0, 20, "Map", 0, 0, 0, 0, 0, 0, g_kmName[19]}',
 '{0, 0, 53, 0, 0, "All keys as they were", 0, 0, 0, 0, 0, 0, 0}')]
rows['kQol']=[parse('{2, 0, 0, 0, 0, "First person with touchpad", &g_fpCycle, 0, 0, 0, 0, 0, 0}'),parse('{2, 0, 0, 0, 0, "Friendly fire (shoot anyone)", &g_ffOn, 0, 0, 0, 0, 0, 0}')] # also in Self
rows['kFun']=[parse(l) for l in (
 '{2, 0, 0, 0, 0, "Shockwave", &g_fnWave, 0, 0, 0, 0, 0, 0}',
 '{3, 0, 0, 0, 0, "Shockwave strength", &g_fnWavePower, 10, 150, 10, 0, 0, 0}',
 '{2, 0, 0, 0, 0, "Force field", &g_fnField, 0, 0, 0, 0, 0, 0}',
 '{3, 0, 0, 0, 0, "Force field size (m)", &g_fnFieldSize, 3, 25, 1, 0, 0, 0}',
 '{2, 0, 0, 0, 0, "Everything around me floats", &g_fnFloat, 0, 0, 0, 0, 0, 0}',
 '{2, 0, 0, 0, 0, "Grab what I look at (off throws it)", &g_fnGrab, 0, 0, 0, 0, 0, 0}',
 '{3, 0, 0, 0, 0, "Throw strength", &g_fnThrow, 10, 150, 10, 0, 0, 0}',
 '{2, 0, 0, 0, 0, "Gravity gun", &g_fnGravityGun, 0, 0, 0, 0, 0, 0}',
 '{2, 0, 0, 0, 0, "Freeze gun (shoot again to let go)", &g_fnFreezeGun, 0, 0, 0, 0, 0, 0}',
 '{2, 0, 0, 0, 0, "Car gun", &g_fnCarGun, 0, 0, 0, 0, 0, 0}',
 '{2, 0, 0, 0, 0, "Tornado", &g_fnTornado, 0, 0, 0, 0, 0, 0}',
 '{4, 0, 0, 0, 0, "Tornado size", &g_fnTornadoSize, 0, 2, 0, 0, kTornadoSize, 0}',
 '{4, 0, 0, 0, 0, "Tornado path", &g_fnTornadoWay, 0, 2, 0, 0, kTornadoWay, 0}',
 '{2, 0, 0, 0, 0, "Black hole", &g_fnHole, 0, 0, 0, 0, 0, 0}',
 '{2, 0, 0, 0, 0, "Meteor shower", &g_fnMeteor, 0, 0, 0, 0, 0, 0}',
 '{3, 0, 0, 0, 0, "Meteors", &g_fnMeteorRate, 1, 5, 1, 0, 0, 0}',
 '{2, 0, 0, 0, 0, "Earthquake", &g_fnQuake, 0, 0, 0, 0, 0, 0}',
 '{3, 0, 0, 0, 0, "Earthquake strength", &g_fnQuakePower, 1, 10, 1, 0, 0, 0}',
 '{2, 0, 0, 0, 0, "Raining cars", &g_fnRain, 0, 0, 0, 0, 0, 0}',
 '{2, 0, 0, 0, 0, "Remove rained and shot cars", &g_fnCarsClear, 0, 0, 0, 0, 0, 0}',
 '{2, 0, 0, 0, 0, "Exploding cars set off others", &g_fnChain, 0, 0, 0, 0, 0, 0}',
 '{2, 0, 0, 0, 0, "Zombies", &g_fnZombies, 0, 0, 0, 0, 0, 0}',
 '{2, 0, 0, 0, 0, "Zombies attack me too", &g_fnZombieMe, 0, 0, 0, 0, 0, 0}',
 '{2, 0, 0, 0, 0, "Ejector seat", &g_fnEject, 0, 0, 0, 0, 0, 0}',
 '{3, 0, 0, 0, 0, "Ejector speed", &g_fnEjectSpeed, 10, 100, 5, 0, 0, 0}',
)]
ex={}; exec(open(R+'tools/pages/extras.py').read(),ex)
rows['kExtra']=[]
for _,lst in ex['PAGES']:
    for r in lst:
        label,kind,what=r[:3]; lo,hi,step=r[3:] if len(r)>3 else (0,0,0)
        if kind=='button': raw='{0, 0, 55, 0, %d, "%s", 0, 0, 0, 0, 0, 0, 0}'%(what,label)
        else: raw='{%d, 0, 0, 0, 0, "%s", &%s, %d, %d, %d, 0, 0, 0}'%(2 if kind=='on/off' else 3,label,what,lo,hi,step)
        rows['kExtra'].append(parse(raw))
rows['kExtra'].append(parse('{3, 0, 0, 0, 0, "Amount", &g_xAmount, 1, 25, 1, 0, 0, 0}'))
for i,n in json.load(open(R+'tools/pages/consumable_rows.json',encoding='utf-8')):
    rows['kExtra'].append(parse('{0, 0, 56, 0, %d, "%s", 0, 0, 0, 0, 0, 0, 0}'%(i,n)))
bt={}; exec(open(R+'tools/pages/batch.py',encoding='utf-8').read(),bt)
rows['kBatch']=[]
buttons=[] # the ids of batch_vars.h: 100 and up, in the list's order
for r in bt['ROWS']:
    if r[2]=='B' and r[3] not in buttons: buttons.append(r[3])
for i,(_,label,kind,name,*a) in enumerate(bt['ROWS']):
    key='b:%s:%d'%('@'+name if kind=='@' else name,i)
    var='&'+(name if kind=='@' else 'b_'+name)
    if kind=='@': kind,a=a[0],a[1:]
    if kind=='B': raw='{0, 0, 55, 0, %d, "%s", 0, 0, 0, 0, 0, 0, 0}'%(100+buttons.index(name),key)
    elif kind=='T': raw='{2, 0, 0, 0, 0, "%s", %s, 0, 0, 0, 0, 0, 0}'%(key,var)
    elif kind=='N': raw='{3, 0, 0, 0, 0, "%s", %s, %d, %d, %d, 0, 0, 0}'%(key,var,a[0],a[1],a[2])
    else: raw='{4, 0, 0, 0, 0, "%s", %s, 0, %d, 0, 0, kB_%s, 0}'%(key,var,len(a[0])-1,name)
    rows['kBatch'].append(parse(raw))
ren={}
for page,a,b in json.load(open(R+'tools/pages/renames.json',encoding='utf-8'))['renames']: ren.setdefault(b,[]).append(a)
ren.setdefault('Particle Effects',[]).append('Particles Menu')
TAG={'newpage':8,'same':9,'todo':7,'button':0,'page':1,'on/off':2,'number':3,'choice':4,'info':5,'heading':6,'sliders':1,'list':1}
# file -> (page, table)
MAIN={1:(45,'kSelf'),2:(19,'kPlayer'),3:(58,'kStats'),4:(46,'kWanted'),5:(37,'kVehicle'),6:(11,'kTeleport'),7:(47,'kWeapon'),8:(29,'kWorld'),9:(53,'kSpooner'),
      10:(52,'kGuard'),11:(50,None),12:(59,None),13:(85,'kGameMods'),14:(69,'kVisual'),15:(77,'kQol'),16:(57,'kSettings'),17:(1,'kDebug')}
FRESH={'Spawn Options':(73,'kSpawnOpt'),'Spawn Options Menu':(73,'kSpawnOpt'),'Nitrous':(74,'kNitrous'),'Keyboard and Mouse':(83,'kKeyboard'),'Change Keys':(84,'kKeyRows'),'Saved Appearances':(81,None),'Malice Radio':(76,'kRadio')}
NEXT=[86] # page numbers for sub-pages that only the files know
TODO=99 # the action of a row that is in LeonidaMenu but not here yet: grey, and it says so
todo_row=lambda label:'{0, 0, %d, 0, 0, "%s", 0, 0, 0, 0, 0, 0, 0}'%(TODO,label)
live={} # page -> whether anything on it does something
def works(page):
    if page not in made: return True # a page made by code
    if page not in live:
        live[page]=True
        live[page]=any(l.startswith('{1,') and works(int(l.split(',')[1])) or not l.startswith(('{1,','{6,')) and not l.startswith('{0, 0, %d,'%TODO) for l in made[page][1])
    return live[page]
lost=[]
last={}
table_of={i:t for i,(t,n) in enumerate(order) if t!='0'}
made={}; title={}
def find(label,t,home):
    names=[label]
    for n in names: names+=[o for o in ren.get(n,[]) if o not in names] # a row renamed more than once
    for pool in ([rows.get(home,[])] if home else [])+[[r for v in rows.values() for r in v]]:
        hit=[r for r in pool if r['label'] in names and r['type']==t and not(r['used'] and t!=6 and not r['label'].startswith('b:'))]
        if len(hit)==1 or (hit and t==6): return hit[0]
        if hit: sys.exit(f'more than one row "{label}" (from {home}): '+str([h["raw"] for h in hit]))
    return None
def tree(lines):
    out=[]; stack=[(-1,out)]
    for l in lines:
        m=re.match(r'( *)- (.*)$',l)
        if not m:
            if l.strip().startswith('>>'): print('NOTE FROM THE USER:',l)
            continue
        d=len(m[1]); node=(m[2],[])
        while stack[-1][0]>=d: stack.pop()
        stack[-1][1].append(node); stack.append((d,node[1]))
    return out
def build(page,name,nodes,home=None): # a page of our own looks its rows up where its parent does
    out=[]; made[page]=(name,out)
    for text,kids in nodes:
        if re.match(r'\*\(|Lists:|Styles \(whole',text): continue
        text,_,was=text.partition(' <- ') # shown under this name, found under the one it had
        m=re.match(r'(.*?) `\[(.*?)(?::.*)?\]`',text); assert m,text
        bold=m[1].startswith('**'); label=m[1].strip('*'); t=TAG[m[2].split(':')[0]]
        if t==7: out.append(todo_row(label)); continue
        show=label; label=was or label
        if t==9: out.append(last[show]); continue
        if t==8:
            p=NEXT[0]; NEXT[0]+=1; out.append('{1, %d, 0, 0, 0, "%s", 0, 0, 0, 0, 0, 0, 0}'%(p,show)); title[p]=show; build(p,'kSub%d'%p,kids,home or name); continue
        if t==1 and label in FRESH:
            p,n=FRESH[label]; out.append('{1, %d, 0, 0, 0, "%s", 0, 0, 0, 0, 0, 0, 0}'%(p,show)); title[p]=show; n and build(p,n,kids); continue
        r=find(label,t,home or name)
        if r is None and t==1 and kids: # a page of our own making
            p=NEXT[0]; NEXT[0]+=1; out.append('{1, %d, 0, 0, 0, "%s", 0, 0, 0, 0, 0, 0, 0}'%(p,show)); title[p]=show; build(p,'kSub%d'%p,kids,home or name); continue
        if r is None and t==6: out.append('{6, 0, 0, 0, 0, "%s", 0, 0, 0, 0, 0, 0, 0}'%label); continue
        assert r,f'no row for "{label}" type {t} on {name}'
        r['used']=1; out.append(r['raw'].replace('"%s"'%r['label'],'"%s"'%show,1))
        last[show]=out[-1]
        if t==1:
            title[r['page']]=show
            if r['page'] in table_of and r['page'] not in made: build(r['page'],table_of[r['page']],kids)
            elif r['page'] not in made and any('[todo]' in k[0] for k in kids): lost.append((show,r['page'],len(kids)))
kids_of=lambda s:re.search(r'^- ',s,re.M)
main=[]
for f in sorted(os.listdir(LAY)):
    n=int(f[:2])
    if n in (18,19): MAIN[n]=(NEXT[0],'kSub%d'%NEXT[0]); NEXT[0]+=1
    if n not in MAIN: continue
    s=open(LAY+f,encoding='utf-8-sig').read().replace('\r',''); head=re.search(r'^# (.*)$',s,re.M)[1].strip()
    page,name=MAIN[n]; title[page]=head; main.append('{1, %d, 0, 0, 0, "%s", 0, 0, 0, 0, 0, 0, 0}'%(page,head))
    if name is None and page in table_of and kids_of(s): build(page,table_of[page],tree(s.split('\n')))
    elif name: build(page,name,tree(s.split('\n')))
    if n==17: # newer than the files
        r=next(r for r in rows['kDebug'] if r['label']=='Play opening animation'); r['used']=1; made[1][1].append(r['raw'])
label_of=lambda l:l.split('"')[1]
ORDER=['Self Menu','Player Model Menu','Stats Menu','Wanted Level Menu','Vehicle Menu','Teleport Menu','Weapon Menu','World Menu','Object Spooner Menu','Bodyguard Menu','Animations','Animations Menu','Particles Menu','Game Mods Menu','XML Community Menu','Misc Menu','VI2Gether Menu','Settings Menu','Quality of Life','Debug Menu']
# rows that are the same thing as one that already works elsewhere
SAME={'Back to my character','Save current position','Clear effect','Detach trailer','Teleport to waypoint','No vignette','No depth of field','No dark edges','No lens flare'}
done={}
for n,l in made.values():
    for x in l:
        m=re.match(r'\{(\d+), \d+, (\d+), -?\d+, -?\d+, "([^"]*)"',x)
        if m and m[1]!='1' and m[2]!=str(TODO): done.setdefault(m[3].lower(),x)
for p,(n,l) in made.items():
    for i,x in enumerate(l):
        m=re.match(r'\{0, 0, %d, 0, 0, "([^"]*)"'%TODO,x)
        if m and m[1] in SAME and m[1].lower() in done: l[i]=re.sub(r'"[^"]*"','"%s"'%m[1],done[m[1].lower()],count=1)
main.sort(key=lambda l:ORDER.index(label_of(l)) if label_of(l) in ORDER else len(ORDER))
def grey(l): # a page row with nothing built behind it
    m=re.match(r'\{1, (\d+), 0, 0,',l)
    return l.replace(m[0],'{1, %s, 0, 1,'%m[1],1) if m and not works(int(m[1])) else l
for p,(n,l) in made.items(): made[p]=(n,[grey(x) for x in l])
main=[grey(x) for x in main]
main.insert(next(i for i,l in enumerate(main) if l.startswith('{1, 69,')),'{1, 79, 0, 0, 0, "Plugin Loader Menu", 0, 0, 0, 0, 0, 0, 0}') # rows made by plugins.c
row=lambda label,text='0',kind=0,act=5: '{%d, 0, %d, 0, 0, "%s", 0, 0, 0, 0, 0, 0, %s}'%(kind,act,label,text if text=='0' else '"%s"'%text)
CREDITS=[row('Created by','Bryce4643'),
 row('Features',kind=6,act=0),row('Kerosene','ACDevkit and contributors'),row('Key icons','Kenney'),row('Leonida Enhanced Edition','lowbit'),row('OpenLeonidaLoader','bizkut'),row('PS5-KBM-Bridge','soldsawn'),row('VI-Patch','ZiZc3'),row('VICE','its authors'),
 row('Tools',kind=6,act=0),row('ps5debug-NG','OSR, Pharaoh2k'),row('ps5debug','Ctn, SiSTRo'),row('PS5 Payload SDK','ps5-payload-dev')]
made[75]=('kCredits',CREDITS); title[75]='Credits'; title[79]='Plugin Loader Menu'; title[82]='Saved Appearance'; title[71]='Search'; title[72]='Favorites'
one=lambda p,l: '{1, %d, 0, 0, 0, "%s", 0, 0, 0, 0, 0, 0, 0}'%(p,l)
main=[one(72,'Favorites')]+main[:-1]+[one(75,'Credits'),main[-1]]; made[0]=('kMain',main)
# the pages under rows that were not walked (saved vehicle slots)
for p,t in table_of.items():
    if p not in made and t in('kSavedCar',): made[p]=(t,[r['raw'] for r in rows[t]]); [r.__setitem__('used',1) for r in rows[t]]
lost=[(k,r['label']) for k,v in rows.items() if k!='kMain' for r in v if not r['used'] and r['type']!=6]
print('rows not in the new menu:',lost)
a=old.index('const MenuPage kPages['); rest=blk.sub('',old[:a]).replace('/* Generated by tools/gen_tables.py; do not edit. */','/* Generated by tools/build_pages.py from menu-layout; do not edit. */')
rest=re.sub(r'\n{3,}','\n\n',rest); s=rest.rstrip()+'\n\n'
used=[]
for p in sorted(made):
    n,l=made[p]; s+='const MenuItem %s[%d] = { /* page %d */\n'%(n,len(l),p)+''.join('    %s,\n'%x for x in l)+'};\n\n'
total=max(made)+1; total=max(total,85); s+='const MenuPage kPages[%d] = {\n'%total
for p in range(total):
    if p in made: s+='    { %s, %du }, /* %d */\n'%(made[p][0],len(made[p][1]),p)
    elif p<len(order) and order[p][0]=='0': s+='    { 0, %su }, /* %d */\n'%(order[p][1],p)
    else: s+='    { 0, 0u }, /* %d */\n'%p
s+='};\n\n'
walk=[p for p in sorted(made) if p not in(4,5,6,21,68,75,0)]
s+='/* Pages of fixed rows the search goes through, and the title of every page that has one of its own. */\nconst uint8_t kFindPages[%d] = {%s};\n'%(len(walk),', '.join(map(str,walk)))
KEEP={2,9,13,15,18,23,24,25,35,39,41,43,44,49,51,55} # titles that depend on what is open
title.update({3:'Sounds',5:'Sub Menu',7:'Blips',8:'Images',10:'Animated',20:'Ready outfits',26:'Variants',27:'Body shape',68:'Saved Vehicle',0:'Main Menu',50:'Animations'})
s+='const char* const kPageTitle[%d] = {\n'%total+''.join('    [%d] = "%s",\n'%(p,t) for p,t in sorted(title.items()) if p not in KEEP)+'};\n'
if 'batch_vars.h' not in s: s=re.sub(r'(#include [^\n]+\n)(?!#include)',r'\1#include "../batch_vars.h"\n',s,count=1)
open(NEW,'w',encoding='utf-8',newline='\n').write(s)
h=R+'MaliceMenu/src/tables.h'; H=open(h,encoding='utf-8').read()
H=re.sub(r'extern const MenuItem k\w+\[\d+\];\n','',H); H=re.sub(r'extern const (uint8_t kFindPages|char\* const kPageTitle)\[\d+\];\n','',H)
H=re.sub(r'extern const MenuPage kPages\[\d+\];\n','extern const MenuPage kPages[%d];\nextern const uint8_t kFindPages[%d];\nextern const char* const kPageTitle[%d];\n'%(total,len(walk),total)+''.join('extern const MenuItem %s[%d];\n'%(made[p][0],len(made[p][1])) for p in sorted(made)),H)
open(h,'w',encoding='utf-8',newline='\n').write(H)
fh=R+'MaliceMenu/src/finder.h'; F=open(fh,encoding='utf-8').read()
open(fh,'w',encoding='utf-8',newline='\n').write(re.sub(r'#define PAGES \d+','#define PAGES %d'%total,F))
print({p:(n,len(l)) for p,(n,l) in made.items()}); print(title)
