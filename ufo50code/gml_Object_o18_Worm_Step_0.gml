if (activate)
{
    scrDrawTextBoxSplit(str1);
    
    with (oTextBox)
    {
        soundText = sfx_text_loop00a;
        height = scr18_GetTextHeight();
    }
    
    activate = false;
}
