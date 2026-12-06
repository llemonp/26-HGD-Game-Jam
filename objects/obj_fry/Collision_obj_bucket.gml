// Stop collecting if bucket is full
if (other.fries_collected >= other.fries_required) {
    exit;
}

// Add collected fry
other.fries_collected += 1;

// Update bucket appearance
if (other.fries_collected >= other.fries_required) {
    other.sprite_index = other.bucket_level_3;
}
else if (other.fries_collected >= other.fries_required * 0.66) {
    other.sprite_index = other.bucket_level_2;
}
else if (other.fries_collected >= other.fries_required * 0.33) {
    other.sprite_index = other.bucket_level_1;
}

// Remove caught fry
instance_destroy();