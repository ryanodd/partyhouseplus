depth = camera_get_view_y(view_get_camera(0)) + 216 + 100;
image_index = 0;
image_speed = 0;
hasText = true;
hasSpecialBehavior = false;
isNPC = false;
depthMod = 0;
triggered = false;
isSolid = true;

for (var i = 0; i < 3; i++)
    saveState[i] = 0;

destroyTimer = 0;
bufferedSound = -1;
