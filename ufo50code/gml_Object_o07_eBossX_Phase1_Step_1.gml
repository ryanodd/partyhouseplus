if (flip)
    on_ground = vspd <= 0 && checkAbove();
else
    on_ground = vspd >= 0 && checkBelow();
