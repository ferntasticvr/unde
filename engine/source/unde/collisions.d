module unde.collisions;
 import unde.nodes;
 import raylib;

bool overlaps(Collider a, Collider b) {
    auto aCircle = cast(CircleCollider) a, bCircle = cast(CircleCollider) b; // same jank as in node2d
    auto aRect = cast(RectCollider) a, bRect = cast(RectCollider) b;

    if (aCircle && bCircle) return CheckCollisionCircles(
        aCircle.globalPos, aCircle.radius * aCircle.globalScale.x,
        bCircle.globalPos, bCircle.radius * bCircle.globalScale.x
    );

    if (aRect && bRect) return CheckCollisionRecs(aRect.rect, bRect.rect);

    if (aCircle && bRect) return CheckCollisionCircleRec(
        bRect.unrotate(aCircle.globalPos), aCircle.radius * aCircle.globalScale.x,
        bRect.rect
    );

    if (aRect && bCircle) return CheckCollisionCircleRec(bCircle.pos, bCircle.radius, aRect.rect);
    return false;
}