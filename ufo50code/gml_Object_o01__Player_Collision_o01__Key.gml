scrSfx(sfx_key00, 80);
instance_create(other.x, other.y, o01_KeyFX);
o01_Game.keys += 1;
o01_Game.keysFound++;

with (other)
    instance_destroy();
