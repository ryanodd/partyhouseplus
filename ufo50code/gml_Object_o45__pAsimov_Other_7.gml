if (sprite_index == s45_pAsimovPunch || sprite_index == s45_pAsimovHook || sprite_index == s45_pAsimovOwlPunch || sprite_index == s45_pAsimovKickStand)
    sprite_index = s45_pAsimovStand;
else if (sprite_index == s45_pAsimovPunchCrouch)
    sprite_index = s45_pAsimovCrouching;
else if (sprite_index == s45_pAsimovPunchJump)
    sprite_index = s45_pAsimovJump;
else if (sprite_index == s45_pAsimovCrouching)
    crouching = true;
else if (sprite_index == s45_pAsimovStanding)
    sprite_index = s45_pAsimovStand;
