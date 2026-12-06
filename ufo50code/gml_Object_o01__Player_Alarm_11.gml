blinkToggle = !blinkToggle;
blinkCount++;

if (blinkCount >= 8 && (blinkCount % 2) == 0)
    blinkSpeed = 10;
else
    blinkSpeed = blinkSpeedDefault;

alarm[11] = blinkSpeed;
