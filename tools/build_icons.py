"""Draw the main-menu icons and write them as outlines to MaliceMenu/src/tables/icons.c.
Coordinates are a 24 x 24 grid.  add = white, cut = see-through.  Needs Pillow, numpy and OpenCV.
With an argument, also writes a preview picture to that path."""
import math,os,sys
import cv2,numpy as np
from PIL import Image,ImageDraw
S=48; N=24*S
class Icon:
    def __init__(s): s.im=Image.new('L',(N,N),0); s.d=ImageDraw.Draw(s.im)
    def poly(s,p,c=255): s.d.polygon([(x*S,y*S) for x,y in p],fill=c); return s
    def disc(s,x,y,r,c=255,ry=None): ry=ry or r; s.d.ellipse([(x-r)*S,(y-ry)*S,(x+r)*S,(y+ry)*S],fill=c); return s
    def box(s,x0,y0,x1,y1,r=0,c=255): s.d.rounded_rectangle([x0*S,y0*S,x1*S,y1*S],r*S,fill=c); return s
    def line(s,p,w,c=255):
        s.d.line([(x*S,y*S) for x,y in p],fill=c,width=round(w*S),joint='curve')
        for x,y in (p[0],p[-1]): s.disc(x,y,w/2,c)
        return s
    def ring(s,x,y,r,w,c=255,a0=0,a1=360,ry=None):
        ry=ry or r; n=80; return s.line([(x+r*math.cos(math.radians(a0+(a1-a0)*i/n)),y+ry*math.sin(math.radians(a0+(a1-a0)*i/n))) for i in range(n+1)],w,c)
def star(cx,cy,R,k=.45,n=5): return [(cx+(R if i%2==0 else R*k)*math.sin(math.pi*i/n),cy-(R if i%2==0 else R*k)*math.cos(math.pi*i/n)) for i in range(2*n)]
def bez(*p,n=24):
    o=[]
    for i in range(n+1):
        t=i/n; q=list(p)
        while len(q)>1: q=[((1-t)*a[0]+t*b[0],(1-t)*a[1]+t*b[1]) for a,b in zip(q,q[1:])]
        o.append(q[0])
    return o
def favorites(): return Icon().poly([(5,2.5),(19,2.5),(19,21.5),(12,16.8),(5,21.5)]).poly(star(12,9,4.1),0)
def heart():
    h=bez((12,21),(3,14.5),(1,10.5),(2,7))+bez((2,7),(3.2,2.6),(9.8,2),(12,7))
    return Icon().poly(h+[(24-x,y) for x,y in reversed(h)])
def hanger():
    i=Icon().ring(12,5.6,2.3,1.7,a0=-170,a1=70); i.line([(12.7,7.8),(12,8.6),(12,10.4)],1.7)
    return i.line([(12,10.6),(2.6,17.4),(3,19.2),(21,19.2),(21.4,17.4),(12,10.6)],2)
def person_sit():
    i=Icon().disc(12,4.7,2.6)
    i.poly([(9.2,8.4),(14.8,8.4),(15.2,15.2),(8.8,15.2)]); i.line([(9.4,9.5),(6,13.6),(3.4,14.9)],2.1).line([(14.6,9.5),(18,13.6),(20.6,14.9)],2.1)
    return i.line([(4.4,19.2),(9,17.7),(15.4,20.2)],2.5).line([(19.6,19.2),(15,17.7),(8.6,20.2)],2.5)
def pistol():
    i=Icon().box(2.2,6,21.8,11.2,.5).poly([(3.6,10),(10,10),(7.8,19.2),(2,19.2)]).box(19.2,4.9,20.6,7)
    i.line([(9.2,14.8),(12.6,14.8),(13.8,13.6),(13.8,10.6)],1.4)
    return i.line([(11.2,11),(10.6,12.8)],1.1).box(11,7.7,19,8.6,0,0)
def wanted(): return Icon().poly(star(12,12.9,11.2,.42))
def car():
    i=Icon().poly([(6.2,4.5),(17.8,4.5),(20.4,11),(3.6,11)]).box(2.4,10,21.6,17.6,1.6).box(3.4,16,7,20.2,.8).box(17,16,20.6,20.2,.8)
    i.poly([(7.5,6.3),(16.5,6.3),(18.1,10.2),(5.9,10.2)],0).disc(6,13.6,1.35,0).disc(18,13.6,1.35,0)
    return i.box(9.2,13,14.8,14.3,.6,0).box(.8,8.2,3.2,9.9,.7).box(20.8,8.2,23.2,9.9,.7)
def pin():
    a=[(12+7.4*math.cos(math.radians(t)),9.2+7.4*math.sin(math.radians(t))) for t in range(150,391,6)]
    return Icon().poly(a+[(12,22.8)]).disc(12,9.2,2.9,0)
def globe():
    i=Icon().disc(12,12,10); w=1.15
    i.ring(12,12,4.6,w,0,ry=10.4).line([(12,1),(12,23)],w,0).line([(1,12),(23,12)],w,0)
    i.line([(2,6.8),(22,6.8)],w,0).line([(2,17.2),(22,17.2)],w,0); return i.ring(12,12,9.6,1.5)
def cube():
    g=.62; i=Icon(); i.poly([(12,1.8),(20.6,6.6),(12,11.4),(3.4,6.6)]); i.poly([(2.6,8),(12-g,13.2),(12-g,22.4),(2.6,17.2)]); return i.poly([(21.4,8),(12+g,13.2),(12+g,22.4),(21.4,17.2)])
def people():
    i=Icon()
    def one(x,y,k,c,e=0): i.disc(x,y,3.7*k+e,c); i.d.pieslice([(x-6.6*k-e)*S,(y+4.9*k-e)*S,(x+6.6*k+e)*S,(y+20*k)*S],180,360,fill=c)
    one(16.6,7.6,.86,255); one(8.8,8.6,1,0,1.15); one(8.8,8.6,1,255); i.box(0,20.6,24,24,0,0); return i
def eye():
    u=bez((1,12),(6.2,4.2),(17.8,4.2),(23,12)); l=bez((23,12),(17.8,19.8),(6.2,19.8),(1,12)); return Icon().poly(u+l).disc(12,12,4.5,0).disc(12,12,2.6)
def money():
    i=Icon().box(1.4,5,22.6,19,1.4).disc(12,12,3.9,0).disc(12,12,2.5)
    for x,y in((1.4,5),(22.6,5),(1.4,19),(22.6,19)): i.ring(x,y,4.3,1.1,0)
    return i
def gear():
    i=Icon().disc(12,12,7.6)
    for k in range(8):
        a=math.radians(45*k); u=(math.cos(a),math.sin(a)); v=(-u[1],u[0])
        i.poly([(12+u[0]*r+v[0]*w,12+u[1]*r+v[1]*w) for r,w in((6,2.3),(10.6,1.6),(10.6,-1.6),(6,-2.3))])
    return i.disc(12,12,3.4,0)
def trophy():
    i=Icon().ring(6.4,7,3.3,1.6,a0=60,a1=290).ring(17.6,7,3.3,1.6,a0=-110,a1=120)
    i.poly([(6,2.4),(18,2.4)]+bez((18,2.4),(18.2,10),(16.4,13.4),(12,14.4))+bez((12,14.4),(7.6,13.4),(5.8,10),(6,2.4)))
    return i.box(10.9,13.6,13.1,18.4).box(7,18,17,21.6,.6)
def laptop(): return Icon().box(3.6,4,20.4,16,1.3).box(5.6,6,18.4,14,.3,0).poly([(1.2,17.4),(22.8,17.4),(21.6,20.4),(2.4,20.4)])
def radio(): # a boombox in front of a striped sunset
    i=Icon().disc(12,9.6,8.2)
    for y,w in((4.6,.5),(6.3,.75),(8.1,1)): i.box(0,y,24,y+w,0,0)
    i.box(0,9.4,24,24,0,0).box(1.2,10.4,22.8,21.8,1.6)
    for x in(6.5,17.5): i.disc(x,16.2,3.7,0).disc(x,16.2,2.3).disc(x,16.2,.8,0)
    return i.box(10.9,12.4,13.1,13.6,.3,0).box(10.9,15,13.1,16.2,.3,0).box(10.9,17.6,13.1,18.8,.3,0)
def sparkles(): return Icon().poly(star(9.6,13.6,9,.3,4)).poly(star(19,5.6,4.6,.3,4)).poly(star(19.6,19.6,3,.3,4))
def plug(): # a piece of a puzzle
    return Icon().box(3,8,17,22,1).disc(10,6.2,3.1).disc(18.8,15,3.1).disc(10,20.6,2.7,0).disc(4.2,15,2.7,0)
def tornado():
    i=Icon()
    for x0,x1,y in((1.5,22.5,2),(4,21,6.4),(6.5,17.5,10.8),(9.5,16.5,15.2),(11.5,15,19.6)): i.box(x0,y,x1,y+2.7,1.35)
    return i
def muscle(): # a long car from the side
    i=Icon().poly([(1,12.5),(6,11.2),(9.5,7.6),(15.5,7.6),(18.5,11),(23,12.4),(23,16.6),(1,16.6)]).poly([(10.2,9),(14.8,9),(16.4,11),(8.4,11)],0)
    for x in(6.4,17.6): i.disc(x,16.6,3.4,0).disc(x,16.6,2.5)
    return i
def truck_front():
    i=Icon().box(4,3.5,20,11.5,1.6).box(2.5,10,21.5,18,1.2).box(3.5,17,7.5,21,.7).box(16.5,17,20.5,21,.7)
    i.box(6,5.2,18,9.6,.6,0)
    for y in(12.4,14.8): i.box(8.4,y,15.6,y+1.2,.4,0)
    return i.disc(5.4,14,1.3,0).disc(18.6,14,1.3,0)
def offroad(): # a flag over mountains
    i=Icon().poly([(1,21.5),(8,11),(12,17),(15,13),(23,21.5)]).line([(8,11),(8,2.5)],1.5).box(8.4,2.4,17,8.6)
    for x,y in((10.4,2.4),(14.6,2.4),(8.4,5.5),(12.5,5.5)): i.box(x,y,x+2.1,y+3.1,0,0)
    return i
def van():
    i=Icon().box(3.5,3,20.5,18,3).box(4.5,16,8.5,21,.8).box(15.5,16,19.5,21,.8).box(5.8,5.5,18.2,11,1,0)
    return i.disc(7.2,14.4,1.4,0).disc(16.8,14.4,1.4,0).box(10,13.8,14,15.2,.5,0)
def motorbike():
    i=Icon().line([(3,5.6),(21,5.6)],1.8).disc(12,8.4,3.2).box(9,10,15,16,2).box(10.3,15,13.7,22.6,1.7)
    return i.line([(9.4,11.5),(6.6,18)],1.6).line([(14.6,11.5),(17.4,18)],1.6).disc(12,8.4,1.4,0)
def bicycle():
    i=Icon().ring(5.6,16.2,4.4,1.5).ring(18.4,16.2,4.4,1.5)
    i.line([(5.6,16.2),(9.4,9.6),(16,9.6),(12,16.2),(5.6,16.2)],1.4).line([(12,16.2),(8.6,7.6)],1.4).line([(7,7.4),(10.4,7.4)],1.5)
    return i.line([(18.4,16.2),(14.8,6.8),(17.4,6.4)],1.4)
def boat():
    i=Icon().poly([(2.4,12),(12,8.6),(21.6,12),(18.4,20),(5.6,20)]).box(6.4,5.4,17.6,11,.8).box(10.4,2.4,13.6,6)
    return i.box(8,6.8,11,9.2,.3,0).box(13,6.8,16,9.2,.3,0).line([(3,22),(7,21),(12,22),(17,21),(21,22)],1.4)
def helicopter():
    i=Icon().line([(2,3.6),(22,3.6)],1.6).line([(12,3.6),(12,8)],1.6).disc(12,13,5.6,ry=5.4).disc(12,12,2.8,0)
    i.line([(9,18),(7,21.4)],1.4).line([(15,18),(17,21.4)],1.4).line([(3.6,21.4),(9.4,21.4)],1.5)
    return i.line([(14.6,21.4),(20.4,21.4)],1.5)
def plane():
    i=Icon().box(10.4,1.6,13.6,21,1.6)
    i.poly([(12,8),(23,14.4),(23,16.6),(12,13.4),(1,16.6),(1,14.4)])
    return i.poly([(12,17),(17,20.6),(17,22.4),(12,21),(7,22.4),(7,20.6)])
def ambulance():
    i=Icon().box(1.5,6,15,17,1).poly([(15,9),(19.6,9),(22.6,13),(22.6,17),(15,17)]).poly([(16.4,10.4),(19,10.4),(20.8,12.8),(16.4,12.8)],0)
    i.box(7,8,9.4,14.6,0,0).box(4.9,10.1,11.5,12.5,0,0)
    for x in(6.4,17.6): i.disc(x,17.6,3.3,0).disc(x,17.6,2.4)
    return i
def keyboard():
    i=Icon().box(1.5,5,22.5,19,1.6).box(3.2,6.8,20.8,17.2,.5,0)
    for y in(8.2,11.2):
        for x in(4.6,8.2,11.8,15.4,18): i.box(x,y,x+1.6,y+1.7,.3)
    return i.box(7,14.4,17,16,.3)
def toolbox():
    i=Icon().box(3,11,21,22,1.4).box(3,14.6,21,15.8,0,0).box(10.6,13.8,13.4,17,.4)
    i.line([(7.6,10),(7.6,3)],2).disc(7.6,3.6,2.2).disc(7.6,2.2,1,0)
    return i.line([(16.4,10),(16.4,4)],1.6).box(13.8,2.2,19,5.4,.6)
def garage():
    i=Icon().poly([(2,8.4),(12,2.4),(22,8.4),(22,22),(2,22)]).box(5,10.6,19,22,0,0)
    for y in(11.8,15,18.2): i.box(6,y,18,y+2,.3)
    return i
def spray():
    i=Icon().box(4,10,13,22,2).box(6,6.4,11,10.4,.6).box(7.4,3.6,9.6,6.6)
    i.poly([(13,3),(21.5,.8),(21.5,9.2),(13,7)])
    return i.box(5.6,13.4,11.4,18.4,.6,0)
def road():
    i=Icon().poly([(8,3),(10,3),(5.4,21),(2,21)]).poly([(14,3),(16,3),(22,21),(18.6,21)])
    for y0,y1 in((4,7),(10,14),(17,21)): i.box(11.1,y0,12.9,y1,.3)
    return i
def gear_car():
    i=gear().disc(12,12,6.6,0)
    i.poly([(9.4,8.6),(14.6,8.6),(15.8,11.6),(8.2,11.6)]).box(7,11,17,14.6,.8).box(7.8,14,9.8,16,.4).box(14.2,14,16.2,16,.4)
    return i.disc(9.2,12.8,.8,0).disc(14.8,12.8,.8,0)
def note(): return Icon().disc(8,18,4,ry=3.2).line([(11.4,18),(11.4,3.6)],1.8).poly([(11,2.6),(19.4,6),(19.4,10.4),(11,7.4)])
def key():
    i=Icon().disc(7.6,14.4,5.6).disc(6.4,15.6,1.9,0)
    return i.line([(11,11),(20.6,3.4)],2.6).line([(17.6,6),(20.4,9.4)],2.2).line([(14.8,8.4),(17,11)],2)
def plus(): return Icon().box(10.6,4,13.4,20,.5).box(4,10.6,20,13.4,.5)
def bolt(): return Icon().poly([(13.6,1.6),(4.6,13.6),(11,13.6),(9.6,22.4),(19.4,9.4),(12.8,9.4)])
def shield():
    return Icon().poly([(12,1.8),(20.8,5)]+bez((20.8,5),(20.6,13.4),(17.4,19),(12,22.4))+bez((12,22.4),(6.6,19),(3.4,13.4),(3.2,5)))
def clock(): return Icon().disc(12,12,10).disc(12,12,7.8,0).line([(12,7),(12,12),(16,14)],1.8)
def cloud(): return Icon().disc(8,14,5).disc(13.6,11,6).disc(18,14.6,4.4).box(8,14,18,19)
def drop(): return Icon().poly([(12,2)]+bez((12,2),(21,13),(21,16),(18.4,19))+bez((18.4,19),(15,23),(9,23),(5.6,19))+bez((5.6,19),(3,16),(3,13),(12,2)))
def food():
    i=Icon().line([(7,2.5),(7,21.5)],2.2).box(3.8,2.4,10.2,10,2).box(5.2,2.4,5.9,7,0,0).box(8.1,2.4,8.8,7,0,0)
    return i.disc(16.8,7.6,3.8,ry=5.4).line([(16.8,11),(16.8,21.5)],2.2)
def cup(): return Icon().poly([(5,6),(19,6),(16.8,22),(7.2,22)]).box(4,3.6,20,6).line([(13,3.6),(15.4,.8)],1.4).box(6.4,11,17.6,12.6,0,0)
def medkit():
    i=Icon().box(2,7,22,21,1.8).box(8,3,16,7,1).box(10,4.8,14,7,0,0)
    return i.box(10.8,9.6,13.2,18.4,0,0).box(7.6,12.8,16.4,15.2,0,0)
ALL=[favorites,heart,hanger,person_sit,pistol,wanted,car,radio,pin,globe,tornado,cube,people,eye,money,plug,sparkles,gear,trophy,laptop,
     muscle,truck_front,offroad,van,motorbike,bicycle,boat,helicopter,plane,ambulance,keyboard,toolbox,garage,spray,road,gear_car,
     note,key,plus,bolt,shield,clock,cloud,drop,food,cup,medkit]
R=os.path.join(os.path.dirname(os.path.abspath(__file__)),'../')
pts=[]; paths=[]; icons=[]; shapes=[]
for f in ALL:
    m=(np.array(f().im)>127).astype(np.uint8)*255; first=len(paths)
    cs,h=cv2.findContours(m,cv2.RETR_CCOMP,cv2.CHAIN_APPROX_NONE)
    xs=np.where(m.any(0))[0]; ys=np.where(m.any(1))[0]; cx,cy=(xs[0]+xs[-1])/2,(ys[0]+ys[-1])/2
    order=[]                                   # every outline followed by its own holes: one fill each
    for i,c in enumerate(cs):
        if h[0][i][3]<0: order.append([i]+[j for j in range(len(cs)) if h[0][j][3]==i])
    for group in order:
        for n,j in enumerate(group):
            if cv2.contourArea(cs[j])<S*S*.12: # a speck
                if n: continue
                break
            p=cv2.approxPolyDP(cs[j],S*.045,True)[:,0,:]
            paths.append((len(pts),len(p),n==0)); pts+=[(round((x-cx)/S*100),round((y-cy)/S*100)) for x,y in p]
    icons.append((first,len(paths)-first)); shapes.append(m)
s='/* Generated by tools/build_icons.py; do not edit. */\n#include "../malice.h"\n\n/* Hundredths of a 24 x 24 grid, from the middle of the icon. */\n'
s+='const int16_t kIconPoint[%d][2] = {\n'%len(pts)+''.join('    '+' '.join('{%d, %d},'%p for p in pts[i:i+10])+'\n' for i in range(0,len(pts),10))+'};\n\n'
s+='const IconPath kIconPath[%d] = {\n'%len(paths)+''.join('    {%d, %d, %d},\n'%p for p in paths)+'};\n\nconst MenuIcon kIcon[ICONS] = {\n'+''.join('    {%d, %d}, /* %s */\n'%(*i,f.__name__) for i,f in zip(icons,ALL))+'};\n'
'const MenuIcon kIcon[ICONS] = {\n'+''.join('    {%d, %d}, /* %s */\n'%(*i,f.__name__) for i,f in zip(icons,ALL))+'};\n'
open(R+'MaliceMenu/src/icon_ids.h','w',newline='\n').write('/* Generated by tools/build_icons.py; do not edit. */\n#define ICONS %d\nenum {\n'%len(ALL)+''.join('    IC_%s,\n'%f.__name__ for f in ALL)+'};\n')
open(R+'MaliceMenu/src/tables/icons.c','w',newline='\n').write(s); print(len(icons),'icons',len(paths),'paths',len(pts),'points')
if len(sys.argv)>1:
    P=Image.new('RGB',(9*170,((len(shapes)+8)//9)*170),(16,16,18))
    for k,m in enumerate(shapes):
        a=Image.fromarray(m); x,y=k%9*170,k//9*170; P.paste((255,)*3,(x+10,y+8),a.resize((110,110),Image.LANCZOS)); P.paste((255,)*3,(x+126,y+90),a.resize((38,38),Image.LANCZOS))
    P.save(sys.argv[1])
