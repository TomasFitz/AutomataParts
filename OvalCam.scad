//Hexagon Rod

length = 175;
OR = 4; //The radius to an imaginary circle around the hexagon
tolerance = .2; //adds wiggle room so parts fit


//Cam features

largeCam = 40; //sets the outer radius of the cam
camWidth = 8; //defines how wide the cam is 



//Part Starts here

difference(){
linear_extrude(camWidth){
    
intersection(){ //creates an oval by taking two circles and only creating the overlap between them
translate([largeCam/1.5,0,0])
circle(largeCam*1.2, $fn = 128);
translate([-largeCam/1.5,0,0])
circle(largeCam*1.2, $fn = 128);
}
}
cylinder($fn=6, 176, OR+tolerance, OR+tolerance, center=true); //cuts out the hole for the drive shaft
}


difference(){
    translate([0,0,camWidth])//moves outer circle down by the width of the cam
    linear_extrude(1){ //makes the outer circle 1mm thick
    
    circle(largeCam*1.1, $fn = 128); //makes the outer circle slightly larger than the cam, so the rod can't slip over it
    }

    cylinder($fn=6, 176, OR+tolerance, OR+tolerance, center=true); //cuts out the hole for the drive shaft
}