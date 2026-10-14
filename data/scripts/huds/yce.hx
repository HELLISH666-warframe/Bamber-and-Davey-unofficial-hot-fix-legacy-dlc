import flixel.text.FlxTextBorderStyle;
var yceSTxt; //To simulate the changes in score.

function create() {
	updateCurStyle('YCE');
}

function postCreate() {
	updateCurStyle('YCE');
	scoreTxt.visible = false;
	accuracyTxt.visible=false;
	missesTxt.visible=false;

	yceSTxt = new FlxText(0, healthBarBG.y + 30, FlxG.width, "", 20);
	yceSTxt.setFormat(Paths.font("vcr.ttf"), 16, FlxColor.WHITE, 'center', FlxTextBorderStyle.OUTLINE,FlxColor.BLACK);
	yceSTxt.antialiasing = true;

	yceSTxt.scale.x = 1;
	yceSTxt.scale.y = 1;
	yceSTxt.camera = camHUD;
	yceSTxt.screenCenter(FlxAxes.X);
	yceSTxt.visible = false;

	add(yceSTxt);
	doText();
}

function onSongStart() {
	for (elem in [yceSTxt/*, msScoreLabel, hitCounter, watermark*/]) {
		if (elem != null) {
			var oldAlpha = elem.alpha;
			elem.alpha = 0;
			FlxTween.tween(elem, {alpha: oldAlpha}, 0.75, {ease: FlxEase.quartInOut});
			elem.visible = true;
		}
	}
}

function doText() {
	yceSTxt.text='Score:'+songScore+' • Misses:'+misses+' • Accuracy:'+
	 (accuracy == -1 ? "0%" : Std.string(FlxMath.roundDecimal(accuracy * 100, 2)) + "%")+" (Complex) • Average:0ms • "+generateRating();
}

function generateRating() {
	if (accuracyPressedNotes != 0) {
		
		var advancedRating = "";
        if (accuracyPressedNotes > 0) {
            if (misses == 0)  {
                var t:String = "FC";
                for (r in ratingManager.ratingData) {
                    if (ratingManager.hitWindows[r.name] > 0) t = r.fcRating;
                }
                advancedRating = t;
            }
            else if (misses < 10) advancedRating = "SDCB"
            else if (accuracyPressedNotes > 0 ) advancedRating = "Clear";
        }
		return getRating() + (advancedRating == "" ? "" : " (" + advancedRating + ")");
    } else return "N/A";
}

var ratingTexts = [['Perfect',1],['S',0.9],['A',0.8],['B',0.7],['C',0.6],['D',0.5],['E',0.4]];

function getRating() {
	if (accuracy >= 1) return 'N/A';
	else
		for (i in 0...ratingTexts.length)
			if(ratingTexts[i][1] <= accuracy) return ratingTexts[i][0];
	if(accuracy<=0.5)return 'F';
}

function onPlayerHit(e) doText();
function onPlayerMiss(e) doText();