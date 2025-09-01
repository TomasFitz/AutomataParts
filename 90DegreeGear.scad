//90 degree gear

//Hexagon Rod - the main interface piece

OR = 4;//radius to the circle around the hex rod
plate = 20; //radius of the overall gear
collar = 6; //radius of the collar that interfaces between the gear and the rod
tooth = 2; //radius of the individual teeth of the gear
toothHeight = 20; // length of the individual teeth of the gear
tolerance = .2; //allowance (wiggle room) added so parts fit together


//Part Starts here
//cylinder($fn=6, 176, OD, OD, center=true);


difference(){
    
    
union(){ // This makes the body of the gear by combining two circles, the plate and the collar
    linear_extrude(2){
        circle(plate, $fn = 128); //$fn = 128 used here to make the circle smooth
    }
    linear_extrude(5){
        circle(collar, $fn = 128);
    }
    
    
    
}

//This creates a hexagonal hole for the drive shaft to fit into the gear

translate([0,0,0])
    cylinder($fn=6, 120, OR+tolerance, OR+tolerance, center=true);


//This writes the number 8 on the plate of the gear

translate([plate/2,-1.7,1.81])
linear_extrude(.2)
    text("8", size = 3.5);
}




//This adds the individual gear teeth
for(i = [0 : 60 : 360]) // Tells the program to make a list of variables for every 60 degrees between 0 and 360
    rotate([0,0,i]){ //This makes the teeth, rotated at the angles defined by i 
    linear_extrude(toothHeight){ //This extrudes the shape defined below the length of the toothHeight
        translate([plate-tooth,0,0]) //This puts the tooth on the outer edge of the plate
        circle(tooth, $fn = 128); //This makes the circle smooth
   }
   }
