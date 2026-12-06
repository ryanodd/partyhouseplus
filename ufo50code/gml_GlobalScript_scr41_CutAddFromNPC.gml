function scr41_CutAddFromNPC(arg0)
{
    if (!is_array(arg0))
    {
        scr41_CutAddAlt(global.mmNPC, arg0, global.mmNPC.dialogueColor, -4);
    }
    else
    {
        for (var i = 0; i < array_length(arg0); i++)
            scr41_CutAddAlt(global.mmNPC, arg0[i], global.mmNPC.dialogueColor, -4);
    }
}
