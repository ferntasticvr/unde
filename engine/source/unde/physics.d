module unde.physics;

import raylib : Rectangle, Vector2;
import unde.nodes;
import std.math : sqrt;
import std.algorithm : clamp, min, max;
import unde.collisions : rectCorners;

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

    float offX = center.x - clamp(center.x, s.x, s.x + s.width);
    float offY = center.y - clamp(center.y, s.y, s.y + s.height);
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

// SAT
private void project(Vector2[4] corners, Vector2 axis, out float minValue, out float maxValue) {
    minValue = corners[0].x * axis.x + corners[0].y * axis.y;
    maxValue = minValue;

    foreach(point; corners) {
        float value = point.x * axis.x + point.y * axis.y;

        if (value < minValue) minValue = value;
        if (value > maxValue) maxValue = value;
    }
}

private bool axisesOverlap(Vector2[4] a, Vector2[4] b, Vector2 axis, ref float minOverlap, ref Vector2 minAxis) {
    float minA, maxA, minB, maxB;

    project(a, axis, minA, maxA);
    project(b, axis, minB, maxB);

    if (maxA < minB || maxB < minA) return false;

    float overlap = min(maxA - minB, maxB - minA);

    if (overlap < minOverlap) {
        minOverlap = overlap;
        minAxis = axis;

        if (maxA - minB < maxB - minA) {
            minAxis.x = -minAxis.x;
            minAxis.y = -minAxis.y;
        }
    }

    return true;
}

void rectCollisionPhysics(Body2D b, RectCollider c, RectCollider s) {
    auto cornersA = rectCorners(c);
    auto cornersB = rectCorners(s);

    float minOverlap = float.max;
    Vector2 minAxis;

    // Do SAT
    foreach(rect; [cornersA, cornersB]) {
        foreach (i; 0..2) {
            auto current = rect[i];
            auto next = rect[i+1];

            float edgeX = next.x - current.x;
            float edgeY = next.y - current.y;
        
            Vector2 axis = Vector2(-edgeY, edgeX);

            float len = sqrt(axis.x * axis.x + axis.y * axis.y);
            axis.x /= len; axis.y /= len;

            if (!axisesOverlap(cornersA, cornersB, axis, minOverlap, minAxis)) return;
        }
    }

    float axisLen = sqrt(minAxis.x * minAxis.x + minAxis.y * minAxis.y);
    minAxis.x /= axisLen;
    minAxis.y /= axisLen;

    // Push
    b.pos.x += minAxis.x * minOverlap;
    b.pos.y += minAxis.y * minOverlap;

    float speedIntoWall = b.velocity.x * minAxis.x + b.velocity.y * minAxis.y;

    if (speedIntoWall < 0) { // we are heading *toward* the wall, so stop that part
        b.velocity.x -= speedIntoWall * minAxis.x;
        b.velocity.y -= speedIntoWall * minAxis.y;
    }

    if (minAxis.y < -0.5) b.onFloor = true;
}

void physicsStep(Node root, float delta, float gravity) {
    Body2D[] bodies;
    StaticBody2D[] statics;
    collect(root, bodies);
    collect(root, statics);

    foreach (body; bodies) {
        body.onFloor = false;

        body.velocity.y += gravity * delta;
        body.pos.x += body.velocity.x * delta;
        body.pos.y += body.velocity.y * delta;

        if (auto circle = circleColliderOf(body)) {
            foreach (staticBody; statics) {
                if (auto s = rectColliderOf(staticBody))
                    circleCollisionPhysics(body, circle, s.rect);
            }
            continue;
        }

        if (auto rect = rectColliderOf(body)) {
            foreach (staticBody; statics) {
                if (auto s = rectColliderOf(staticBody))
                    rectCollisionPhysics(body, rect, s);
            }
        }
    }
}