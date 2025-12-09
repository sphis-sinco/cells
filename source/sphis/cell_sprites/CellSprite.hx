package sphis.cell_sprites;

import flixel.graphics.frames.FlxTileFrames;
import flixel.graphics.frames.FlxFramesCollection;
import flixel.FlxG;
import flixel.graphics.FlxGraphic;
import flixel.system.FlxAssets.FlxGraphicAsset;
import flixel.FlxSprite;

class CellSprite extends FlxSprite
{
	public static var CELL_MAX_WIDTH:Int = 8;
	public static var CELL_MAX_HEIGHT:Int = 8;

	public static var CELL_MIN_WIDTH:Int = 2;
	public static var CELL_MIN_HEIGHT:Int = 2;

	/**
	 * ANIMATED SPRITES UNSUPPORTED.
	 */
	override function loadGraphic(graphic:FlxGraphicAsset, animated:Bool = false, frameWidth:Int = 0, frameHeight:Int = 0, unique:Bool = false,
			?key:String):FlxSprite
	{
		var graphic_asset:FlxGraphic = FlxG.bitmap.add(graphic, unique, key);
		if (graphic_asset == null)
			return this;

		if ((graphic_asset.imageFrame > CELL_MAX_WIDTH || graphic_asset.imageFrame.width < CELL_MIN_WIDTH)
			|| (graphic_asset.imageFrame.height > CELL_MAX_HEIGHT || graphic_asset.imageFrame.height < CELL_MIN_HEIGHT))
			return super.loadGraphic(null);

		return super.loadGraphic(graphic);
	}
}
