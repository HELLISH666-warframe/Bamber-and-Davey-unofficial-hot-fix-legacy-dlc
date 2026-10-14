introLength = 1;
function onCountdown(event) event.cancel();

function postCreate() {
	dad.alpha=boyfriend.alpha=0;
	boyfriend.x+=300;
	camera.flash(FlxG.camera, 16, null, true);
	camHUD.alpha=0;
	FlxG.camera.zoom=0.7;
	defaultCamZoom=0.7;
	boyfriend.y+=400;
	boyfriend.cameraOffset.y=60;
}

function update() {
	if(curStep<122)FlxG.camera.shake(0.001, 0.1);
}

var autoZoom=false;
function stepHit() {
	switch(curStep){
		case 120:FlxTween.tween(dad, {alpha:1}, 1, {ease: FlxEase.circInOut});
		case 188:FlxTween.tween(boyfriend, {x:boyfriend.x-300,alpha:1}, 0.5, {ease: FlxEase.circInOut});
		case 1280:autoZoom=true;
	}
}