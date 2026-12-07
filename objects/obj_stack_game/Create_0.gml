layers = ["bun", "patty", "cheese", "lettuce", "bun"];   // drop order: bottom bun first, top bun last
current = 0;
marker = 0;
marker_speed = 1.2;   // starts slower so the first drop is easy
zone = 12;          // half the width of the green zone (12 means 38 to 62 out of 100)
dir = 1;
score_total = 0;   // adds up points from each drop (perfect 2, good 1, sloppy 0)
if (!variable_global_exists("strikes")) global.strikes = 0; // sets up a strike counter so it doesn't reset to 0 everytime you trigger the game.
dropped = [];   // a list of the ingredients that have landed so far
offsets = [];   // how far off-centre each one landed

finished = false;
wait = 0;
// Start the sizzling sound, looping, when the stacking game opens
grill_sound = audio_play_sound(snd_grill, 1, true);   // true = loop