
$fn=48;
W=90; D=90; H=42;
wall=2.4; floor=2.4;
slot_w=22; slot_h=4.2;
module base(){
  difference(){
    // Main shell
    cube([W,D,H]);
    // Internal cavity, open at top
    translate([wall,wall,floor])
      cube([W-2*wall,D-2*wall,H-floor+0.2]);
    // Adjustable 20 mm strap slots through opposing side walls
    translate([-0.1, (D-slot_w)/2, 8])
      cube([wall+0.2,slot_w,slot_h]);
    translate([W-wall-0.1, (D-slot_w)/2, 8])
      cube([wall+0.2,slot_w,slot_h]);
    // Lid screw clearance holes at four corners
    for (x=[7,W-7], y=[7,D-7])
      translate([x,y,H-0.1]) cylinder(h=wall+1,d=2.7);
    // Display cable relief in one internal edge
    translate([W/2-8,D-wall-0.1,floor])
      cube([16,wall+0.2,8]);
  }
  // Four internal corner bosses
  for (x=[7,W-7], y=[7,D-7])
    difference(){
      translate([x,y,floor]) cylinder(h=H-floor-1,d=7);
      translate([x,y,floor-0.1]) cylinder(h=H-floor+1,d=2.1);
    }
  // Two internal support rails for electronics board
  translate([12,18, floor]) cube([2.4,54,5]);
  translate([W-14.4,18, floor]) cube([2.4,54,5]);
}
module lid(){
  difference(){
    union(){
      cube([W,D,3]);
      // shallow locating rim on underside
      translate([wall+0.25,wall+0.25,-2])
        difference(){
          cube([W-2*(wall+0.25),D-2*(wall+0.25),2]);
          translate([wall,wall,-0.1])
            cube([W-2*(wall+0.25)-2*wall,D-2*(wall+0.25)-2*wall,2.2]);
        }
    }
    // Touchscreen window; sized as a conservative opening for 1.69-inch module
    translate([W/2-17,D/2-22,-0.1]) cube([34,44,3.2]);
    // Four screw holes
    for (x=[7,W-7], y=[7,D-7])
      translate([x,y,-2.1]) cylinder(h=5.2,d=2.7);
  }
}
module assembly(){
  base();
  // Lid is positioned in its assembled location above the 42 mm base.
  translate([0,0,H]) lid();
}
if (part=="base") base();
if (part=="lid") lid();
if (part=="assembly") assembly();
