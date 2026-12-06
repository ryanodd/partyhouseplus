image_index = (min(global.gv08_stage, 4) * 4) + 1;

if (scrIRandomRange(0, 5) == 0)
    image_index += 2;

iTrig = false;
z = 96;
scr08_perspective();
image_speed = 0;
zsp = 2;
