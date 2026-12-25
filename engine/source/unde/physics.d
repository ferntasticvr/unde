module unde.physics;

import raylib : Rectangle;
import unde.nodes;
import std.math : sqrt;
import std.algorithm : clamp;

private RectCollider rectColliderOf(Node node) {
    foreach (child; node.children)
        if (auto c = cast(RectCollider) child) return c;
    return null;
}

private CircleCollider circleColliderOf(Node node) {
    foreach (child; node.children)
        if (auto c = cast(CircleCollider) child) return c;
    return null;
}

private void collect(T)(Node node, ref T[] found) {
    if (auto t = cast(T) node) found ~= t;
    foreach (child; node.children) collect(child, found); // Recursion!!!!!!!!
}

void circleCollisionPhysics(Body2D b, CircleCollider c, Rectangle s) {
    auto center = c.globalPos;
    float radius = c.radius * c.globalScale.x;

    float offX = center.x - clamp(center.x, s.x, s.x * s.width);
    float offY = center.y - clamp(center.y, s.y, s.y * s.height);
    float dist = sqrt(offX * offX + offY * offY);

    if (dist >= radius) return;

    float normalX = offX / dist;
    float normalY = offY / dist;

    b.pos.x += normalX * (radius - dist);
    b.pos.y += normalY * (radius - dist);

    float speedIntoWall = b.velocity.x * normalX + b.velocity.y * normalY;
    if (speedIntoWall < 0) { // we are heading *toward* the wall, so stop that part
        b.velocity.x -= speedIntoWall * normalX;
        b.velocity.y -= speedIntoWall * normalY;
    }

    if (normalY < -0.5) b.onFloor = true;
}

void physicsStep(Node root, float delta, float gravity) {
    Body2D[] bodies;
    StaticBody2D[] statics;
    collect(root, bodies);
    collect(root, statics);

    foreach (body; bodies) {
        body.onFloor = false;

        if (auto circle = circleColliderOf(body)) {
            body.velocity.y += gravity * delta;
            body.pos.x += body.velocity.x * delta;
            body.pos.y += body.velocity.y * delta;

            foreach (staticBody; statics) {
                if (auto s = rectColliderOf(staticBody))
                    circleCollisionPhysics(body, circle, s.rect);
            }
            continue;
        }
    }
}