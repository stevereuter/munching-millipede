playScoreSoundSub:
    gosub startSoundSub
    for f=10 to 60 step 10
        poke s+1,f
        poke s+4,17
    next
    poke s+4,16
return

playGameOverSoundSub:
    gosub startSoundSub
    poke s+4,33
    for f=25 to 0 step -1
        poke s+1,f
    next
    poke s+4,32
    poke s+24,0
return

playIntroMusicPartSub:
    # play not based on time passed
    h = h + 1
    if h < 5 then playIntroMusicPartEnd
    h = 0 : i = i + 1
    if i > 47 then i = 0
    gosub startSoundSub
    poke s+1,im(i)
    poke s+4,17
    playIntroMusicPartEnd:
return

startSoundSub:
    poke s+24,15
    poke s+5,0
    poke s+6,240
return

seedMusicArraySub:
    for i = 0 to 47
        read h
        im(i) = h
    next
return
