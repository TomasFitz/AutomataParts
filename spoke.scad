//Spoke

//A part which is run from the vertical drive shaft, to spin two other rods along a stationary cam

//Hexagon Rod

length = 30; //How long you want the rod to be
OR = 4; //The radius to an imaginary circle around the hexagon
tolerance = .2;//adds wiggle room so parts fit

//part features

spokeLength = 200;
spokeWidth = 10;
spokeHeight = 10;

difference(){
cube([spokeLength,spokeWidth,spokeHeight], center = true); //makes the main center spoke

cylinder($fn=6, length, OR+tolerance/2, OR+tolerance/2, center=true); // cuts out the drive shaft
    
translate([spokeLength/4,0,0])
    cylinder($fn=6, length, OR+2*tolerance, OR+1.5*tolerance, center=true); // cuts out the hole for the first driven rod, with extra wigggle room
translate([spokeLength/2.5,0,0])    
    cylinder($fn=6, length, OR+2*tolerance, OR+1.5*tolerance, center=true); // cuts out the hole for the second driven rod, with extra wiggle room    
}