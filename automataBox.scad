wallSize = 4; // Thickness of box wall
boxX = 150; // X dimension of box
boxY = 150; // Y dimension of box
boxZ = 100; // Z dimension of boz
boreD = 8; // radius of the drive shaft
bearingWidth = 12.5; // Width of bearing
bearingOD = 11; // Outer radius of bearing
bearingWall = 3; // thickness of bearing housing
actuator = 4+0.5; // thickness of holes for automata rods
rodHeight = 0; // relative position of rod (1 is high, 0 is centred, -1 low)

// Higher definition curves
$fs = 0.01;
//module to make rounded cubes
module roundedcube(size = [1, 1, 1], center = false, radius = 0.5, apply_to = "all") {
	// If single value, convert to [x, y, z] vector
	size = (size[0] == undef) ? [size, size, size] : size;

	translate_min = radius;
	translate_xmax = size[0] - radius;
	translate_ymax = size[1] - radius;
	translate_zmax = size[2] - radius;

	diameter = radius * 2;

	module build_point(type = "sphere", rotate = [0, 0, 0]) {
		if (type == "sphere") {
			sphere(r = radius);
		} else if (type == "cylinder") {
			rotate(a = rotate)
			cylinder(h = diameter, r = radius, center = true);
		}
	}

	obj_translate = (center == false) ?
		[0, 0, 0] : [
			-(size[0] / 2),
			-(size[1] / 2),
			-(size[2] / 2)
		];

	translate(v = obj_translate) {
		hull() {
			for (translate_x = [translate_min, translate_xmax]) {
				x_at = (translate_x == translate_min) ? "min" : "max";
				for (translate_y = [translate_min, translate_ymax]) {
					y_at = (translate_y == translate_min) ? "min" : "max";
					for (translate_z = [translate_min, translate_zmax]) {
						z_at = (translate_z == translate_min) ? "min" : "max";

						translate(v = [translate_x, translate_y, translate_z])
						if (
							(apply_to == "all") ||
							(apply_to == "xmin" && x_at == "min") || (apply_to == "xmax" && x_at == "max") ||
							(apply_to == "ymin" && y_at == "min") || (apply_to == "ymax" && y_at == "max") ||
							(apply_to == "zmin" && z_at == "min") || (apply_to == "zmax" && z_at == "max")
						) {
							build_point("sphere");
						} else {
							rotate = 
								(apply_to == "xmin" || apply_to == "xmax" || apply_to == "x") ? [0, 90, 0] : (
								(apply_to == "ymin" || apply_to == "ymax" || apply_to == "y") ? [90, 90, 0] :
								[0, 0, 0]
							);
							build_point("cylinder", rotate);
						}
					}
				}
			}
		}
	}
}



//Part starts here
difference(){
roundedcube(size = [boxX,boxY,boxZ], center = true, radius = 5, apply_to = "z"); //Outer box
translate([0,-(wallSize+1),2])
roundedcube(size = [boxX-wallSize,boxY-wallSize*4,boxZ+.5], center = true, radius = 5, apply_to = "z"); //subtract inner box down to 2mm
roundedcube(size = [boxX-wallSize*4,boxY/2,boxZ+.5], center = true, radius = 2, apply_to = "z"); //subtract inner box window


rotate([0,90,0])
translate([0,rodHeight*(boxY/2),0])    
cylinder(176, boreD, boreD, center=true); // Subtract bore rod



    
translate([boxX/3,boxY/2,0])
rotate([90,0,0])
cylinder(176, actuator, actuator, center=true); //Centred actuator hole at 1/3rd X distance

translate([0,boxY/2,0])
rotate([90,0,0])
cylinder(176, actuator, actuator, center=true); //Centred actuator hole

translate([-boxX/3,boxY/2,0])
rotate([90,0,0])
cylinder(176, actuator, actuator, center=true); //Centred actuator hole at 2/3rds X distance
}

difference(){
translate([0,rodHeight*(boxY/2),0]) 
rotate([0,90,0])  
cylinder(boxX+(2*bearingWidth), bearingOD+bearingWall, bearingOD+bearingWall, center=true);//Defines outer portion of bearing retention
    
translate([0,rodHeight*(boxY/2),0]) 
rotate([0,90,0]) 
cylinder($fs=0.01, 176, bearingOD+0.2, bearingOD+0.2, center=true); //Subtracts bearing OD

cube(size = [boxX-wallSize,boxY-wallSize,boxZ+2], center = true);

}



