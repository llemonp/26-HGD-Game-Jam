if (finished) {
	wait += 1;
	if (wait >= 90) room_goto(rm_kitchen);
	exit;
}

// Move the marker along the bar
marker += marker_speed * dir;

// Flip direction when it hits either end (0 or 100)
if (marker >= 100 || marker <= 0) dir *= -1;

// when the player presses E, drops the current layer
if (keyboard_check_pressed(ord("E"))) {

    // How far the marker is from the center of the bar (50)
    var off = abs(marker - 50);

    // Grade the drop using the current zone size
    var result;
    if (off <= zone) result = "perfect";          // inside the green zone
    else if (off <= zone + 10) result = "good";   // close to it
    else result = "sloppy";                       // way off

    // Add points for this drop: perfect = 2, good = 1, sloppy = 0
    if (result == "perfect") score_total += 2;
    else if (result == "good") score_total += 1;

    // Print the result in the Output window so you can test it
    show_debug_message(layers[current] + ": " + result);
	
	array_push(dropped, layers[current]); // remember which ingredient lands
	if (result == "perfect") array_push(offsets, 0);
	else array_push(offsets, marker - 50);

    // Move on to the next layer
    current += 1;

    // Make the next layer harder: faster marker, smaller green zone
    marker_speed += 0.65;
    zone = max(zone - 2.5, 3);   // never smaller than 3

    // After the last layer (the bun), rate the burger and go back to the kitchen
    if (current >= array_length(layers)) {
		
		// Update the count of burger made
		global.burger_count += 1;
		show_debug_message("Burgers: " + string(global.burger_count));

        // Turn the total points (0 to 8) into a rating
        if (score_total >= 7) global.burger_rating = "great";
        else if (score_total >= 4) global.burger_rating = "okay";
        else global.burger_rating = "sloppy";

        // A sloppy burger earns a strike
        if (global.burger_rating == "sloppy") global.strikes += 1;

        // Print the results so you can test them
        show_debug_message("Burger: " + global.burger_rating + " (" + string(score_total) + "/8), strikes: " + string(global.strikes));

        finished = true;
		global.burger_count += 1;   // the player now has a burger ready to serve
    }
}