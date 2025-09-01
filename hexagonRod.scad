//Hexagon Rod

length = 250; //How long you want the rod to be
OR = 4; //The radius to an imaginary circle around the hexagon


//Part Starts here

difference(){  //This subtracts OBJECTS after the first, from the first
rotate([30,0,0]){ //This spins the hexagon to sit flat on a face for easier printing
rotate([0,90,0]){ //This lays the hexagon on its side for easier printing
cylinder($fn=6, length, OR, OR, center=true); //FIRST OBJECT: This creates a hexagon of length and radius specified above
    
}
}
//This section adds an '8' to the hexagon for easier identification of sizes
translate([0,-1.7,3.3])
linear_extrude(.2)
    text("8", size = 3.5);//SECOND OBJECT: puts an 8 on the rod. (Values not parametric - this is bad but quick and works).

}