with (instance_create(x, y, o07_eBossX_Phase2))
{
    image_xscale = other.image_xscale;
    image_yscale = other.image_yscale;
    flip = other.flip;
    xstart = other.xstart;
}

ds_list_destroy(moveList);
