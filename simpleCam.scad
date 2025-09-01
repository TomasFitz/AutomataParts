//Hexagon Rod

length = 175;
OD = 4;
largeCam = 25;
smallCam = 12.5;
camWidth = 5;
tolerance = .2;


//Part Starts here
//cylinder($fn=6, 176, OD, OD, center=true);

difference(){
    linear_extrude(5){
    hull(){
    circle(largeCam, $fn = 128);
    translate([0,largeCam*1.25,0])
    circle(smallCam, $fn = 128);}
    }
    cylinder($fn=6, 176, OD+tolerance, OD+tolerance, center=true);
}