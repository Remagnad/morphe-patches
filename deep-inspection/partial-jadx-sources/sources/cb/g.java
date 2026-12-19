package cb;

import android.graphics.Point;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public enum g {
    PHONE(new Point(3, 4), true, uh.a.P(new Point(3, 4), new Point(4, 4))),
    TABLET(new Point(5, 3), false, uh.a.O(new Point(5, 3))),
    FOLD_MAIN(new Point(4, 4), true, uh.a.P(new Point(3, 4), new Point(4, 4))),
    FOLD_COVER(new Point(4, 4), true, uh.a.P(new Point(3, 4), new Point(4, 4))),
    DEX(new Point(5, 3), false, uh.a.O(new Point(5, 3)));


    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Point f4410e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f4411h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final List f4412i;

    g(Point point, boolean z2, List list) {
        this.f4410e = point;
        this.f4411h = z2;
        this.f4412i = list;
    }
}
