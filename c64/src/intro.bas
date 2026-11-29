# intro Screen Sub
introScreenSub:
    # clear keyboard buffer
    poke 198,0
    print "{clr}"
    poke bg,zr
    ln$="{rvon}                                        {rvof}"
    
    x = zr : y = n2 : gosub locateCursorSub : print "{red}"; ln$;
    y = n3 : gosub locateCursorSub : print "{orng}"; ln$;
    y = n4 : gosub locateCursorSub : print "{yel}"; ln$;
    y = n5 : gosub locateCursorSub : print "{grn}"; ln$;
    y = n6 : gosub locateCursorSub : print "{blu}"; ln$;
    x = 9 : y = n4 : gosub locateCursorSub : print "{rvon}{yel}the munching millipede{rvof}";
    x = 9 : y = 9 : gosub locateCursorSub : print "{wht}use wasd keys to move"
    x = 14 : y = 11 : gosub locateCursorSub : print "difficulty"; lv;
    x = 4 : y = 14 : gosub locateCursorSub : print "up and down to change difficulty";
    x = 16
    y = 16 : gosub locateCursorSub : print "w: up";
    y = 17 : gosub locateCursorSub : print "s: down";
    y = 18 : gosub locateCursorSub : print "a: left";
    y = 19 : gosub locateCursorSub : print "d: right";
    x = 10 : y = 22 : gosub locateCursorSub : print "press space to start";
    x = 4 : y = 24 : gosub locateCursorSub : print "{152}{64}2026 steviesaurus dev v##VER##";
    tn=0

    introLoopStart:
        get i$
        gosub playIntroMusicPartSub
        introActions:
        if i$ = "" then introLoopStart
        if i$ = "w" then setLevelUp
        if i$ = " " then introLoopDone
        if i$ = "s" then setLevelDown
        if i$ = "t" then tn = -1 : goto introLoopDone
        goto introLoopStart
        setLevelUp:
        if lv < 9 then lv = lv + 1
        goto showLevel
        setLevelDown:
        if lv > 0 then lv = lv - 1
        showLevel:
        x = 24 : y = 11 : gosub locateCursorSub : print "{wht}"; lv;
    goto introLoopStart

    introLoopDone:
    # stop music
    poke s + 4, 16
    if tn then gosub trainerSub
return
