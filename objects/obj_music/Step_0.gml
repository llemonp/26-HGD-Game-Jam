// Browsers block sound until the player clicks or presses a key,
// so start the music on the first click or key press
if (!started && (mouse_check_button_pressed(mb_left) || keyboard_check_pressed(vk_anykey))) {
    audio_play_sound(snd_music, 1, true);   // true = loop forever
    started = true;
}