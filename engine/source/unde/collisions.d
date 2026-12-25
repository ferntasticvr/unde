module unde.collisions;
 import unde.nodes;
 import raylib;
 import std.math : PI, sin, cos;

Vector2[4] rectCorners(RectCollider rect) {
    Vector2[4] corners;

    auto center = rect.globalPos;

    float halfW = rect.size.x * rect.globalScale.x / 2;
    float halfH = rect.size.y * rect.globalScale.y / 2;

    float radians = rect.globalRot * PI / 180;
    
    float[4] localX = [-halfW, halfW, halfW, -halfW];
    float[4] localY = [-halfH, -halfH, halfH, halfH];

    foreach (i; 0..4) {
        corners[i] = Vector2(
            center.x + localX[i] * cos(radians) - localY[i] * sin(radians),
            center.y + localX[i] * sin(radians) + localY[i] * cos(radians),
        );
    }

    return corners;
}

private bool gapInAxis(Vector2[4] a, Vector2[4] b, Vector2 axis) {
    // Projection setup
    float minA = a[0].x * axis.x + a[0].y * axis.y;
    float maxA = minA;

    float minB = b[0].x * axis.x + b[0].y * axis.y;
    float maxB = minB;

    // Projection
    foreach (point; a) {
        float projection = point.x * axis.x + point.y * axis.y;

        if (projection < minA) minA = projection;
        if (projection > maxA) maxA = projection;
    }

    foreach (point; b) {
        float projection = point.x * axis.x + point.y * axis.y;

        if (projection < minB) minB = projection;
        if (projection > maxB) maxB = projection;
    }

    // if one ends before the other starts then they're separated
    // think of it as such because this is annoying to think about:
    // minA ------ maxA
    //            minB --------- maxB
    // so just check if one ends before the other starts and if so then theres a gap:
    // minA --- maxA
    //                 minB --- maxB
    //          gap ^^^

    return maxA < minB || maxB < minA;
}

// SAT
// Thanks https://gamedev.stackexchange.com/a/43874
private bool rectRectCollision(RectCollider a, RectCollider b) {
    auto cornersA = rectCorners(a);
    auto cornersB = rectCorners(b);

    foreach (rect; [cornersA, cornersB]) {
        foreach (i; 0..2) {
            auto current = rect[i];
            auto next = rect[i+1];

            float edgeX = next.x - current.x;
            float edgeY = next.y - current.y;
        
            Vector2 axis = Vector2(-edgeY, edgeX);

            if (gapInAxis(cornersA, cornersB, axis)) return false;
        }
    }

    return true;
}

bool overlaps(Collider a, Collider b) {
    auto aCircle = cast(CircleCollider) a, bCircle = cast(CircleCollider) b; // same jank as in node2d
    auto aRect = cast(RectCollider) a, bRect = cast(RectCollider) b;

    if (aCircle && bCircle) return CheckCollisionCircles(
        aCircle.globalPos, aCircle.radius * aCircle.globalScale.x,
        bCircle.globalPos, bCircle.radius * bCircle.globalScale.x
    );

    if (aRect && bRect) return rectRectCollision(aRect, bRect);

    if (aCircle && bRect) return CheckCollisionCircleRec(
        bRect.unrotate(aCircle.globalPos), aCircle.radius * aCircle.globalScale.x,
        bRect.rect
    );

    if (aRect && bCircle) return overlaps(b, a);
    return false;
}