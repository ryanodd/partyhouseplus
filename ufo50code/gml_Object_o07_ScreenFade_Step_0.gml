time = min(time + 1, timeMax);
var a = round((time / timeMax) * alphaSteps) / alphaSteps;

with (o07_zDoor)
    image_blend = merge_color(c_white, c_black, a);

with (o07_DoorPadBot)
    image_blend = merge_color(c_white, c_black, a);
