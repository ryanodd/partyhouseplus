if (disableMovement)
    exit;

event_inherited();
floatTimer += 2;
deltaY = -dsin(floatTimer) * 1;

if (!scrOnScreenMargin(16, 64))
    vulnerable = false;
else
    vulnerable = true;
