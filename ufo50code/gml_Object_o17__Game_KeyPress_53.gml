exit;
WAVE1_DARK = !WAVE1_DARK;
WAVE2_DARK = !WAVE2_DARK;

with (o17_DrawShadows)
    instance_destroy();

instance_create(room_width + 16, 0, o17_DrawShadows);
