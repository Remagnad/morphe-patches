package r5;

import com.google.android.flexbox.FlexboxLayoutManager;

/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f21208a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f21209b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f21210c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f21211d = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f21212e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f21213f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f21214g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ FlexboxLayoutManager f21215h;

    public f(FlexboxLayoutManager flexboxLayoutManager) {
        this.f21215h = flexboxLayoutManager;
    }

    public static void a(f fVar) {
        FlexboxLayoutManager flexboxLayoutManager = fVar.f21215h;
        if (flexboxLayoutManager.e1() || !flexboxLayoutManager.A) {
            fVar.f21210c = fVar.f21212e ? flexboxLayoutManager.I.h() : flexboxLayoutManager.I.j();
        } else {
            fVar.f21210c = fVar.f21212e ? flexboxLayoutManager.I.h() : flexboxLayoutManager.f3516t - flexboxLayoutManager.I.j();
        }
    }

    public static void b(f fVar) {
        fVar.f21208a = -1;
        fVar.f21209b = -1;
        fVar.f21210c = Integer.MIN_VALUE;
        fVar.f21213f = false;
        fVar.f21214g = false;
        FlexboxLayoutManager flexboxLayoutManager = fVar.f21215h;
        if (flexboxLayoutManager.e1()) {
            int i6 = flexboxLayoutManager.w;
            if (i6 == 0) {
                fVar.f21212e = flexboxLayoutManager.f4935v == 1;
                return;
            } else {
                fVar.f21212e = i6 == 2;
                return;
            }
        }
        int i10 = flexboxLayoutManager.w;
        if (i10 == 0) {
            fVar.f21212e = flexboxLayoutManager.f4935v == 3;
        } else {
            fVar.f21212e = i10 == 2;
        }
    }

    public final String toString() {
        return "AnchorInfo{mPosition=" + this.f21208a + ", mFlexLinePosition=" + this.f21209b + ", mCoordinate=" + this.f21210c + ", mPerpendicularCoordinate=" + this.f21211d + ", mLayoutFromEnd=" + this.f21212e + ", mValid=" + this.f21213f + ", mAssignedFromSavedState=" + this.f21214g + '}';
    }
}
