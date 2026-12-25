import unde;

class Player : Body2D {
    float speed = 250;
    float jump = 450;

    override void ready() {
        Input.addAction("jump", Key.KEY_SPACE, Key.KEY_W, Mouse.MOUSE_BUTTON_LEFT);

        this.adopt(new ColorRect(Vector2(64,64), Colors.RED));
        this.adopt(new RectCollider(Vector2(64,64))); // Body2D automatically detects a Collider child and uses it
    }

    override void tick(float delta) {
        velocity.x = 0;

        if (Input.isDown(Key.KEY_A)) velocity.x -= speed;
        if (Input.isDown(Key.KEY_D)) velocity.x += speed;
        if (Input.isDown("jump") && onFloor) velocity.y = -jump;
    }
}

class RevolvingBall : Body2D {
    float speed = 200;

    override void ready() {
        this.adopt(new CircleCollider(16));
        this.adopt(new ColorCircle(16,Colors.BLUE));

        velocity.x = speed;
    }

    override void tick(float delta) {
        if (pos.x < 40) velocity.x = speed;
        if (pos.x > (1280-40)) velocity.x = -speed;
    }
}

StaticBody2D wall(float x, float y, float w, float h) {
	auto wall = new StaticBody2D;
	wall.pos = Vector2(x,y);
	wall.adopt(new RectCollider(Vector2(w,h)));
	wall.adopt(new ColorRect(Vector2(w,h), Colors.WHITE));
	return wall;
}

void main() {
	GameConfig conf = { width:1280, height:720 };
	auto root = new Node;

    auto player = new Player;
    player.pos = Vector2(640,360);
    player.reparent(root); // You can reparent or adopt to attach a node

    auto ball = new RevolvingBall;
    ball.pos = Vector2(640,600);
    ball.reparent(root);

	root.adopt(wall(640, 710, 1280, 20));
	root.adopt(wall(640, 10, 1280, 20));
	root.adopt(wall(10, 360, 20, 720));
	root.adopt(wall(1270, 360, 20, 720));
    
    root.adopt(wall(640,560,256,8));
    root.adopt(wall(440,610,128,8));
    root.adopt(wall(840,610,128,8));

    root.adopt(wall(1040,550,8,128));
    root.adopt(wall(240,550,8,128));

	run(root,conf);
}