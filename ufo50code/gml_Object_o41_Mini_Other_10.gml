if (global.mmObj.on && inCrouch && !superSmall)
    sprite_collision_mask(mask, false, 2, 2, (43 - global.mmObj.carryHeight) + CROUCH_PIXELS, 13, 71, 1, 0);
else if (global.mmObj.on && !superSmall)
    sprite_collision_mask(mask, false, 2, 2, 43 - global.mmObj.carryHeight, 13, 71, 1, 0);
else if (inCrouch && !superSmall)
    sprite_collision_mask(mask, false, 2, 2, 43 + CROUCH_PIXELS, 13, 71, 1, 0);
else if (!superSmall)
    sprite_collision_mask(mask, false, 2, 2, 43, 13, 71, 1, 0);
else
    sprite_collision_mask(mask, false, 2, 2, 56, 13, 71, 1, 0);
