if (blink > 0 && blinkToggle)
    exit;

if (faceLeft)
    image_xscale = -1;
else
    image_xscale = 1;

draw_self();
