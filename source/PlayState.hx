package;

import flixel.FlxG;
import sphis.cell_sprites.CellSprite;
import flixel.FlxState;

class PlayState extends FlxState
{
	var cell_one:CellSprite;
	var cell_two:CellSprite;

	override public function create()
	{
		super.create();

		cell_one = new CellSprite();
		cell_two = new CellSprite();

		cell_one.loadGraphic('assets/cell_' + (FlxG.random.bool() ? 'max' : 'min'));
		cell_two.loadGraphic('assets/cell_overflow');

		cell_one.screenCenter();
		cell_two.screenCenter();

		cell_one.x -= cell_one.width * 4;
		cell_two.x += cell_two.width * 4;

		add(cell_one);
		add(cell_two);
	}

	override public function update(elapsed:Float)
	{
		super.update(elapsed);
	}
}
