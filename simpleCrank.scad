//Hexagon Rod

OR = 4; //The radius to an imaginary circle around the hexagon
length = 175;
tolerance = .2; //adds wiggle room so parts fit


//crank features

largeCam = 20; //radius of the bigger circle of the crank
smallCam = 12.5; //radius of the smaller circle of the crank
crankWidth = 5; //defines how thick the crank is 


//Part Starts here


difference(){
    linear_extrude(crankWidth){ //extrudes the shape below by defined crankWidth
    hull(){ //draws a border around all the objects defined below
    circle(largeCam, $fn = 128); //draws a circle with diameter of largeCam
    translate([0,largeCam*1.25,0]) //moves over 1.25 times the length of largeCam
    circle(smallCam, $fn = 128);} //draws a circle at the new location with diameter of smallCam
    }
    cylinder($fn=6, 176, OR+tolerance, OR+tolerance, center=true); //cuts out hole for drive shaft
    translate([0,largeCam*1.25,0])
    cylinder($fn=6, 176, OR+tolerance, OR+tolerance, center=true); //cuts out hole for drive shaft
}