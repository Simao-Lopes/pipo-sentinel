// Pipó Sentinel v1.0 | mm | Select one print part below; assembly is preview only.
// PIPO SCOUT / Sentinel 1.0   |   local X across, Y up, Z forward, origin at shield rear
part="assembly"; // [assembly,bolt,bush,crest,gauge,pin,shield,spacer,tray,visor]
$fn=48;
can=16; pitch=26; board=[45,21,1.5]; gap=30; ear=3; pinD=5; holeD=7;
axisHeight=19.5; // above cylinder centres, measured vertically
setback=15; // from rear of shield to centre of pivot
sideClear=.25; cheek=8; inner=gap/2+ear+sideClear; cx=inner+cheek/2;
H=2.4; pad=4; seat=pad+board[2]+.25; back=seat+2.25; bx=26.5;
mount=4.5; pilot=2.6; crown=1.8;
module slab(h,pts,r=1.5){linear_extrude(h)offset(r=r)polygon(pts);}
module cyl(x,y,d,h=16,start=-1){translate([x,y,start])cylinder(d=d,h=h);}
module oval(a,b,d,h){hull()for(p=[a,b])cyl(p[0],p[1],d,h);}
module eyes(){for(s=[-1,1]){cyl(s*pitch/2,0,can+.9);cyl(s*bx,0,3.55);}}
module mounts(){for(s=[-1,1],k=[-1,1])cyl(s*cx,axisHeight+k*mount,3.55);}
module shell(h,r){slab(h,[[-38,4],[-34,-6],[-20,-12],[-7,-12],[0,-10],[7,-12],[20,-12],[34,-6],[38,4],[38,24],[28,34],[12,36],[6,34],[-6,34],[-12,36],[-28,34],[-38,24]],r);}
module shield(){difference(){union(){shell(H,2);
for(s=[-1,1])translate([s*pitch/2,0,H-.1]){cylinder(d=20.6,h=1.7);translate([0,0,1.6])cylinder(d1=20.6,d2=18.8,h=.9);}
for(s=[-1,1])scale([s,1,1]){
for(i=[0:2])translate([32.7+i*1.4,1+i*3,H-.1])rotate(32)linear_extrude(1.1)offset(.6)square([4,.35],center=true);
translate([0,0,H-.1])slab(1.1,[[8,31],[14,33],[27,31],[31,27],[26,28],[14,30]],.55);
}
for(i=[-1:1])translate([0,4*i,H-.1])slab(1.1,[[-1.9,1],[0,.1],[1.9,1],[1.9,.4],[0,-.6],[-1.9,.4]],.45);
}eyes();mounts();for(s=[-1,1])cyl(s*pitch/2,0,can+1.6,2,H+1.95);}}
module crest(){difference(){union(){slab(crown,[[-35,11],[-29,11],[-27,13],[-12,13],[-6,10],[6,10],[12,13],[27,13],[29,11],[35,11],[35,21],[31,25],[16,27],[7,25],[-7,25],[-16,27],[-31,25],[-35,21]],1.25);
translate([0,0,crown-.1])slab(1.2,[[-15,21],[-11,15],[-5,13],[5,13],[11,15],[15,21],[8,23],[-8,23]],.75);
}mounts();for(s=[-1,1],i=[0:2])oval([s*(27+i*2.7),15],[s*(25.4+i*2.7),20],1.45,7);
for(i=[0:2])translate([0,20.8-i*2.7,crown-.15])slab(2,[[-6+i,0],[0,-1.7],[6-i,0],[6-i,.4],[0,-1.3],[-6+i,.4]],.36);
}}
module frame(h,diam){difference(){union(){for(s=[-1,1])scale([s,1,1])slab(h,[[19.9,-10.65],[23,-10.65],[29,-4],[29,4],[23,10.65],[19.9,10.65]],.85);
translate([-22,-11.5,0])cube([44,2.1,h]);}
for(s=[-1,1])cyl(s*bx,0,diam);}}
module tray(){difference(){frame(back-pad,2.7);
// Chip windows through the two inside ledges. Keep top and bottom seating lands.
translate([-22.825,-6,-1])cube([45.65,14.5,back+2]);
translate([0,0,back-seat-.001])cube2(board[0]+.65,board[1]+.6,seat+1);}}
module cube2(w,h,z){translate([-w/2,-h/2,0])cube([w,h,z]);}
module spacer(){difference(){frame(pad,3.8);for(s=[-1,1])cyl(s*pitch/2,0,17.2);}}
// cheek print axes: depth, height, thickness. flip bolt cheek across height for opposite ear
module jaw(d){difference(){slab(cheek,[[1.5,-6.15],[setback+1,-6.15],[setback+4.4,-3],[setback+4.4,3],[setback+1,6.15],[1.5,6.15]],1.5);cyl(setback,0,d);
for(s=[-1,1])translate([-1,s*mount,cheek/2])rotate([0,90,0])linear_extrude(11)hull(){circle(d=pilot);polygon([[-1,-.8],[-1,.8],[-1.84,0]]);}}}
module bush(){difference(){cylinder(d=holeD-.4,h=ear-.25);cyl(0,0,3.5);}}
module gauge(){difference(){slab(2,[[0,0],[20,0],[20,8],[0,8]]);cyl(4,4,pinD+.55);cyl(15,4,holeD);}}
// visor in print pose: flat top down, keyed to existing badge holes at X +/-44
module visor(){difference(){union(){
slab(2.4,[[-49,-17],[-49,17],[-42,26],[-25,28],[25,28],[42,26],[49,17],[49,-17],[42,-26],[25,-28],[-25,-28],[-42,-26]],2);
for(s=[-1,1])scale([s,1,1]){
 hull()for(p=[[0,28],[25,28]])cyl(p[0],p[1],3.8,12,0);
 hull()for(p=[[25,28],[42,26]])cyl(p[0],p[1],3.8,12,0);
 hull()for(p=[[42,26],[49,17]])cyl(p[0],p[1],3.8,12,0);
 hull(){cyl(45,22.2,3.8,12,0);cyl(46.4,17,3.8,25,0);cyl(46.4,10,3.8,21,0);}
}}
for(s=[-1,1])cyl(s*44,-12,3.55);
}}
if(part=="visor")visor();
module kit(){color("#394754")shield();color("#ffbc18")translate([0,0,H])crest();color("#394754")translate([0,0,-back])tray();color("#667889")translate([0,0,-pad])spacer();for(s=[-1,1])translate([s*inner,axisHeight,0])rotate([0,90*s,0])scale([s,1,1])jaw(s==1?pinD+.55:3.5);translate([-gap/2,axisHeight,-setback])rotate([0,-90,0])bush();}
if(part=="assembly")kit();if(part=="shield")shield();if(part=="crest")crest();if(part=="tray")tray();if(part=="spacer")spacer();if(part=="pin")jaw(pinD+.55);if(part=="bolt")jaw(3.5);if(part=="bush")bush();if(part=="gauge")gauge();