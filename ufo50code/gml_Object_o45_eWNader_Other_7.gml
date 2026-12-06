if (sprite_index == s45_eWNadeAppear)
    sprite_index = s45_eWNade;
else if (sprite_index == s45_eWNadeLeave)
    instance_destroy();
else if (sprite_index == s45_eWNadeThrow)
    sprite_index = s45_eWNade;
else if (sprite_index == s45_eWNadeDie)
    instance_destroy();
