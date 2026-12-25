import std.stdio;
import raylib : Colors, Color; // TODO: Remove raylib references in game code
import unde;

// Testing / a template, so delete this and make your own
// but keep the root node and run() :D

/// temp for testing
class Box : Body2D {
	this(Vector2 pos, Vector2 size, Color color) {
		this.pos = pos;
        this.rot = 45;
		adopt(new RectCollider(size));
		adopt(new ColorRect(size, color));
	}

	override void tick(float delta) {
		velocity.x = 0;
		if (Input.isDown(Key.KEY_A)) velocity.x = -400;
		if (Input.isDown(Key.KEY_D)) velocity.x = 400;
		if (Input.isDown(Key.KEY_SPACE) && onFloor) velocity.y = -600;
	}
}

/// temp for testing
StaticBody2D wall(float x, float y, float w, float h) {
	auto wall = new StaticBody2D;
	wall.pos = Vector2(x,y);
	wall.adopt(new RectCollider(Vector2(w,h)));
	wall.adopt(new ColorRect(Vector2(w,h), Colors.GRAY));
	return wall;
}

void main() {
	GameConfig conf = { width:1280, height:720, windowTitle:"Unde Template" };

	auto root = new Node;
	root.adopt(new Box(Vector2(640,64), Vector2(64,64), Colors.BLUE));
	root.adopt(wall(640, 710, 1280, 20));
	root.adopt(wall(640, 10, 1280, 20));
	root.adopt(wall(10, 360, 20, 720));
	root.adopt(wall(1270, 360, 20, 720));

	run(root,conf);
}