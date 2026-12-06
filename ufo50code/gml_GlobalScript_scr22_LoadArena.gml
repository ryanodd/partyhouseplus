function scr22_LoadArena(arg0)
{
    switch (arg0)
    {
        case 0:
            set_view(0, 8);
            break;
        
        case 1:
            set_view(384, 8);
            break;
        
        case 2:
            set_view(768, 8);
            break;
        
        case 3:
            set_view(0, 456);
            break;
        
        case 4:
            set_view(384, 456);
            break;
        
        case 5:
            set_view(768, 456);
            break;
    }
}
