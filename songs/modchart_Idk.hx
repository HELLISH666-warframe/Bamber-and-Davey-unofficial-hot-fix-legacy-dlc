public static var bop = false;

function postCreate() {
	for(i in 0...strumLines.length){
		if(!strumLines.members[i].visible)return;
		for(l in 0...strumLines.members[i].members.length)
	strumLines.members[i].members[l].extraCopyFields=['alpha','scale.x','scale.y'];
	}
    //Fucks_up_sustians_:(
}

function beatHit(curBeat:Int) {
    if(curBeat == -4) bop = false;
    camZoomingInterval = bop ? 1 : 4;
    if(bop){
        for(a in [iconP1, iconP2]){
			a.angle = curBeat % 2 == 0 ? 25 : -25;
			FlxTween.cancelTweensOf(a,['angle']);
			FlxTween.tween(a, {angle: 0}, 0.5, {ease: FlxEase.circOut});
        }
        if(PlayState.difficulty.toLowerCase() == "hard" && FlxG.save.data.options.modcharts!='Never')
            for(b in strumLines)
                for(c in b){
                    c.angle = curBeat % 2 == 0 ? (c.strumID % 2 == 0 ? 5 : -5) : (c.strumID % 2 == 0 ? -5 : 5);
                    FlxTween.cancelTweensOf(c,['angle']);
                    FlxTween.tween(c, {angle: 0}, 0.5, {ease: FlxEase.circOut});
                }
    }
}

function onPostNoteCreation(e) {
	//trace(e.noteSprite);
    /*e.note.gapFix = 10;
	e.note.forceIsOnScreen = true;
	e.note.clipRect = -57485784758934758934758934789;*/
    if (e.note.isSustainNote){
    //trace(e.note.sustainParent);
    e.note.gapFix = 900;
    e.note.updateHitbox();
    }
    e.note.clipRect = 0;
    e.note.forceIsOnScreen = true;
}