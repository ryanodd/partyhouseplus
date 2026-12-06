for (var i = 0; i < 3; i++)
{
    var hop = instance_create((x - 16) + (32 * i), y, o31_eHopper);
    hop.t = -i * 8;
}

instance_destroy();
