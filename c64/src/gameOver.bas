# game over
gosub playGameOverSoundSub

x=13:y=8
for i=0 to 7
    gosub locateCursorSub
    print e$(i);
    y=y+1
next

x = 17 - len(str$(sc)) / 2 : y = 13
gosub locateCursorSub : print "score:"; sc;
for i=41 to 959:m(i)=0:next

# reset for new game, creates natural pause on game over screen
gosub initBorderArraySidesSub
if sc>hs then hs=sc
goto startIntroScreen

end
