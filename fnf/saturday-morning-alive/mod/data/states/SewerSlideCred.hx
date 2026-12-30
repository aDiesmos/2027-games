import flixel.addons.display.FlxBackdrop;
import flixel.util.FlxAxes;
import flixel.text.FlxText.FlxTextBorderStyle;

var menuData:Dynamic = CoolUtil.parseJson(Paths.json("config/credits"));

var curSelected:Int = 0;

var bg:FunkinSprite = new FunkinSprite().loadGraphic(Paths.image("menus/cred/credit_bg"));

var heads:FlxTypedGroup<FlxBackdrop> = new FlxTypedGroup();

var goobers:FunkinSprite = new FunkinSprite(0, -50).loadGraphic(Paths.image("menus/cred/people_credits"));
var goobersShadow:FunkinSprite = new FunkinSprite(0, 596).loadGraphic(Paths.image("menus/cred/people_credits"));

var arrow:FunkinSprite = new FunkinSprite(0, 216).loadGraphic(Paths.image("menus/cred/arrow_credit"));
var arrowLerp:Int;

var nameTxt:FunkinText = new FunkinText(0, 5, FlxG.width, "epic test", 75);
var roleTxt:FunkinText = new FunkinText(0, 100, FlxG.width, "epic test", 35);

function create() {
	FlxG.sound.playMusic(Paths.music("menuCredits"), 1.0, true);
	add(bg);

	add(heads);

	for (i in 1...6) {
		var head:FlxBackdrop = new FlxBackdrop(Paths.image("menus/cred/credit_head" + i), FlxAxes.X);
		head.velocity.x = (i % 2 == 0) ? -75 : 75;
		heads.add(head);
	}

	goobersShadow.scale.set(0.9, 0.9);
	goobersShadow.angle = 180;
	goobersShadow.flipX = true;
	goobersShadow.alpha = 0.5;
	add(goobersShadow);

	goobers.scale.set(0.9, 0.9);
	add(goobers);

	add(arrow);
	FlxTween.tween(arrow, {y: arrow.y + 15}, 1, {ease: FlxEase.sine, type: FlxTween.PINGPONG});

	nameTxt.alignment = "center";
	nameTxt.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK, 8);
	add(nameTxt);

	roleTxt.alignment = "center";
	roleTxt.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK, 4);
	add(roleTxt);

	changeSelection(0);
}

function update(elapsed:Float) {
	if (controls.BACK) 
		FlxG.switchState(new ModState("SewerSlideMain"));

	if (FlxG.keys.justPressed.LEFT || FlxG.keys.justPressed.RIGHT) {
		var move:Int = FlxG.keys.justPressed.LEFT ? -1 : 1;
		changeSelection(FlxMath.wrap(curSelected + move, 0,  8));
	}

	if (arrow.x == arrowLerp) return;

	arrow.x = CoolUtil.fpsLerp(arrow.x, arrowLerp, 0.5);
}

function changeSelection(change:Int) {
	if (change != curSelected) CoolUtil.playMenuSFX(0);
	curSelected = change;

	arrowLerp = menuData.credits[curSelected].pos;
	
	nameTxt.text = menuData.credits[curSelected].name;
	roleTxt.text = menuData.credits[curSelected].role;
}