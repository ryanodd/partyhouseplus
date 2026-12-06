with (o07_eBossX_TentacleArm)
    instance_destroy();

with (instance_create(x, y - (image_yscale * 24), o07_eBossX_Phase3))
{
    image_xscale = other.image_xscale;
    image_yscale = other.image_yscale;
    faceLeft = image_xscale == -1;
    flip = other.flip;
    x -= (32 * image_xscale);
}

ds_list_destroy(moveList);
