if (!instance_exists(o48_Game))
    exit;

if (o48_Game.state != o48_Game.STATE_SCROLL && (xPos != o48_Game.pX || yPos != o48_Game.pY))
    exit;

scrFlicker(id, -1, 3, 3, x, y, displayXScale, 1, 0);
