package funkin.states.options;

import flixel.text.FlxText;
import flixel.util.FlxColor;
import flixel.FlxG;
import flixel.FlxSprite;

using StringTools;

class DeleteSubstate extends MusicBeatSubstate
{
	var delPhase:Int = 0;
	var timer:Float = 1;
	var text:FlxText;
	var cat:FlxSprite;
	var rotButton:FlxSprite;
	var darkbg:FlxSprite;

	public function new()
    {
        super();

        darkbg = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
        darkbg.scrollFactor.set(0, 0);
        darkbg.setGraphicSize(Std.int(darkbg.width * 3));
        darkbg.alpha = 0.2;
        add(darkbg);

        text = new FlxText(0, 0, 1000, 'Do you want to delete all your progress?\n\n\nPress Enter to continue', 32);
        text.setFormat(Paths.font("mariones.ttf"), 36, FlxColor.RED, "center", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
        text.screenCenter(XY);
        add(text);

        cat = new FlxSprite().loadGraphic(Paths.image('modstuff/deleteImgs/cat' + FlxG.random.int(0, 3)));
        cat.setGraphicSize(300, 300);
        cat.screenCenter(XY);
        cat.y += 150;
        cat.visible = false;
        add(cat);

        rotButton = new FlxSprite().loadGraphic(Paths.image('modstuff/deleteImgs/rotate'));
        rotButton.screenCenter(XY);
        rotButton.y += 150;
        rotButton.x += 400;
        rotButton.visible = false;
        add(rotButton);

    }

	override function update(elapsed:Float)
    {
        if(timer > 0)
        {
            timer -= elapsed;
        }
        else
        {
            timer = 0;
        }

        if (controls.BACK && delPhase != 4)
        {
            FlxG.sound.play(Paths.sound('cancelMenu'));
            FlxG.mouse.visible = false;
            close();
        }
        
        if(controls.ACCEPT && delPhase <= 3 && timer == 0 && cat.angle == 0)
        {
            switch(delPhase)
            {
                case 0:
                    timer = 1;
                    text.text = 'to make it clear, you will lose all your progress in the mod\n\nPress enter if you REALLY want to delete it';
                    text.screenCenter(XY);
                case 1:
                    FlxG.mouse.visible = true;
                    timer = 1;
                    text.text = 'Rotate the cat to the right direction and press enter if you are going to delete your progress';
                    text.y = 100;
                    cat.angle = 90 * FlxG.random.int(1, 3);
                    cat.visible = true;
                    rotButton.visible = true;
                case 2:
                    FlxG.mouse.visible = false;
                    timer = 1;
                    text.y = 0;
                    text.text = 'Press enter For real this time to delete your progress';
                    text.screenCenter(XY);
                    cat.visible = false;
                    rotButton.visible = false;
                case 3:
                    ClientPrefs.worlds = [0, 0, 0, 0, 0];
                    ClientPrefs.worldsALT = [0, 0, 0, 0, 0];
                    ClientPrefs.storySave = [for(i in 0... 10) false];
                    ClientPrefs.saveSettings();
                    text.text = 'All your data was succesfully deleted\n\nrestart the game to continue';
                    text.screenCenter(XY);
            }
            delPhase++;
            FlxG.sound.music.volume -= 0.3;
            darkbg.alpha += 0.2;
            FlxG.sound.play(Paths.sound('scrollMenu'));
        }

        if(FlxG.mouse.overlaps(rotButton))
        {
            rotButton.scale.set(1.2, 1.2);
            if(FlxG.mouse.justReleased)
            {
                FlxG.sound.play(Paths.sound('scrollMenu'));
                cat.angle += 90;
                if(cat.angle >= 360) cat.angle = 0;
            }
        }
        else
        {
            rotButton.scale.set(1, 1);
        }
    }
}