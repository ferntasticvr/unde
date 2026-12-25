module unde.nodes.bodies;
 import raylib : Vector2;
 import unde.nodes.node2d;

class Body2D : Node2D {
    Vector2 velocity = Vector2(0,0);
    bool onFloor;
}

class StaticBody2D : Node2D {}