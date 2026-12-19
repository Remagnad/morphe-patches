package com.honeyspace.ui.honeypots.tasklist.presentation.layoutmanager;

import android.content.Context;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.RectF;
import android.support.v4.media.e;
import android.view.View;
import android.view.animation.LinearInterpolator;
import android.view.animation.PathInterpolator;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.f2;
import androidx.recyclerview.widget.p2;
import androidx.recyclerview.widget.x1;
import androidx.recyclerview.widget.y1;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.common.util.RangeMapperUtils;
import gi.k;
import k9.c;
import kotlinx.coroutines.CoroutineScope;
import me.a;
import me.b;

/* JADX INFO: loaded from: classes2.dex */
public final class StackLayoutManager extends x1 implements LogTag {
    public static final PathInterpolator D = new PathInterpolator(0.25f, 0.75f, 0.25f, 0.75f);
    public int A;
    public boolean B;
    public int C;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final Context f7308v;
    public final RecentStyler w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final String f7309x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f7310y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final Point f7311z;

    public StackLayoutManager(Context context, RecentStyler recentStyler, CoroutineScope coroutineScope) {
        k.m(context, "context");
        k.m(recentStyler, "styler");
        k.m(coroutineScope, "scope");
        this.f7308v = context;
        this.w = recentStyler;
        this.f7309x = "StackLayoutManager";
        this.f7310y = Integer.MAX_VALUE;
        RectF taskViewCoordinate = recentStyler.getRecent().getValue().getTaskViewCoordinate();
        this.f7311z = new Point((int) taskViewCoordinate.width(), (int) taskViewCoordinate.height());
        this.A = (int) recentStyler.getRecent().getValue().getTaskViewCoordinate().left;
        this.C = -1;
        recentStyler.collectRecentStyleChange(recentStyler.getRecent(), coroutineScope, new a(this));
    }

    @Override // androidx.recyclerview.widget.x1
    public final void G0(RecyclerView recyclerView, p2 p2Var, int i6) {
        int iD;
        k.m(recyclerView, "recyclerView");
        k.m(p2Var, "state");
        if (i6 < 0 || i6 >= D()) {
            return;
        }
        LogTagBuildersKt.info(this, "smoothScrollToPosition: " + i6);
        boolean zK0 = K0();
        Point point = this.f7311z;
        if (zK0) {
            iD = point.x;
        } else {
            iD = (D() - 1) - i6;
            i6 = point.x;
        }
        recyclerView.smoothScrollBy((i6 * iD) - this.f7310y, 0, new LinearInterpolator(), 300);
    }

    public final int J0() {
        boolean zK0 = K0();
        Point point = this.f7311z;
        return zK0 ? (int) Math.floor(this.f7310y / point.x) : (D() - 1) - ((int) Math.ceil(this.f7310y / point.x));
    }

    public final boolean K0() {
        return e.i(this.f7308v) == 1;
    }

    public final void L0(f2 f2Var) {
        float f10;
        String str;
        int iJ0 = J0();
        int iJ1 = J0() + 3;
        if (iJ1 > D() - 1) {
            iJ1 = D() - 1;
        }
        boolean zK0 = K0();
        Point point = this.f7311z;
        boolean z2 = true;
        if (zK0) {
            float f11 = this.f7310y;
            float f12 = point.x;
            f10 = (f11 % f12) / f12;
        } else {
            float f13 = this.f7310y;
            float f14 = point.x;
            f10 = 1 - ((f13 % f14) / f14);
        }
        if (f10 == 1.0f) {
            f10 = 0.0f;
        }
        int i6 = this.f7310y;
        int iD = D();
        int iA = A();
        StringBuilder sb2 = new StringBuilder("movePercent: ");
        sb2.append(f10);
        sb2.append(", scrollOffset: ");
        sb2.append(i6);
        sb2.append(", last: ");
        i4.e.u(sb2, iJ1, ", first: ", iJ0, ", itemCount: ");
        sb2.append(iD);
        String str2 = ", childCount: ";
        sb2.append(", childCount: ");
        sb2.append(iA);
        LogTagBuildersKt.info(this, sb2.toString());
        int i10 = iJ0 - 2;
        if (i10 <= iJ1) {
            int i11 = i10;
            while (true) {
                if (i11 < 0) {
                    iJ0 = iJ0;
                    i10 = i10;
                    str = str2;
                } else {
                    View viewD = f2Var.d(i11);
                    k.l(viewD, "recycler.getViewForPosition(i)");
                    d(viewD);
                    viewD.measure(View.MeasureSpec.makeMeasureSpec(point.x, 1073741824), View.MeasureSpec.makeMeasureSpec(point.y, 1073741824));
                    int i12 = i11 - iJ0;
                    boolean z3 = this.B;
                    RecentStyler recentStyler = this.w;
                    if (!z3) {
                        RectF sceneCoordinate = recentStyler.getRecent().getValue().getSceneCoordinate();
                        int sceneTopMargin = recentStyler.getRecent().getValue().getSceneTopMargin();
                        this.B = z2;
                        int i13 = this.f3516t;
                        float fWidth = sceneCoordinate.width();
                        float fHeight = sceneCoordinate.height();
                        int i14 = this.f7310y;
                        int i15 = this.A;
                        StringBuilder sb3 = new StringBuilder("doLayout() => rv width: ");
                        sb3.append(i13);
                        sb3.append(", childViewSize: ");
                        sb3.append(point);
                        sb3.append(", thumbnailSize: ");
                        e.z(sb3, fWidth, ", ", fHeight, ", sceneTopMargin: ");
                        i4.e.u(sb3, sceneTopMargin, ", scrollOffset: ", i14, ", startMargin: ");
                        sb3.append(i15);
                        LogTagBuildersKt.info(this, sb3.toString());
                    }
                    RangeMapperUtils rangeMapperUtils = RangeMapperUtils.INSTANCE;
                    viewD.setElevation(rangeMapperUtils.mapRange(rangeMapperUtils.getProgress((3 - i12) + f10, 0, 6), 0.0f, 1.0f, 0.0f, 1.0f, D));
                    int i16 = (int) recentStyler.getRecent().getValue().getTaskViewCoordinate().top;
                    int i17 = point.y + i16;
                    float fA = b.a(i12, f10, this.f3516t / 2.0f, K0());
                    float f15 = point.x / 2.0f;
                    int i18 = (int) (fA - f15);
                    int i19 = (int) (f15 + fA);
                    int iA2 = A();
                    StringBuilder sbS = e.s("doLayout() => pos: ", i12, ", layout: [", i18, ", ");
                    i4.e.u(sbS, i16, ", ", i19, ", ");
                    sbS.append(i17);
                    sbS.append("], view: ");
                    sbS.append(viewD);
                    str = str2;
                    sbS.append(str);
                    sbS.append(iA2);
                    LogTagBuildersKt.info(this, sbS.toString());
                    Rect rect = ((y1) viewD.getLayoutParams()).f3553h;
                    viewD.layout(i18 + rect.left, i16 + rect.top, i19 - rect.right, i17 - rect.bottom);
                    iJ1 = iJ1;
                }
                if (i11 == iJ1) {
                    break;
                }
                z2 = true;
                str2 = str;
                i10 = i10;
                iJ0 = iJ0;
                i11++;
            }
        } else {
            i10 = i10;
        }
        int i20 = i10 - 1;
        if (i20 >= 0) {
            View viewD2 = f2Var.d(i20);
            k.l(viewD2, "recycler.getViewForPosit…tVisibleOverPosition - 1)");
            s0(viewD2, f2Var);
        }
        int i21 = iJ1 + 1;
        if (i21 < D()) {
            View viewD3 = f2Var.d(i21);
            k.l(viewD3, "recycler.getViewForPosit…(lastVisiblePosition + 1)");
            s0(viewD3, f2Var);
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f7309x;
    }

    @Override // androidx.recyclerview.widget.x1
    public final boolean h() {
        return D() > 0;
    }

    @Override // androidx.recyclerview.widget.x1
    public final void j0(f2 f2Var, p2 p2Var) {
        int iD;
        k.m(f2Var, "recycler");
        k.m(p2Var, "state");
        LogTagBuildersKt.info(this, "onLayoutChildren() => itemCount: " + p2Var.b() + ", childCount: " + A());
        this.B = false;
        if (D() == 0) {
            q0(f2Var);
            return;
        }
        int i6 = this.C;
        Point point = this.f7311z;
        if (i6 != -1) {
            if (K0()) {
                iD = point.x;
            } else {
                iD = (D() - 1) - i6;
                i6 = point.x;
            }
            this.f7310y = i6 * iD;
            this.C = -1;
        }
        this.f7310y = c.k(this.f7310y, 0, (D() - 1) * point.x);
        t(f2Var);
        L0(f2Var);
    }

    @Override // androidx.recyclerview.widget.x1
    public final int o(p2 p2Var) {
        k.m(p2Var, "state");
        return this.f7310y;
    }

    @Override // androidx.recyclerview.widget.x1
    public final y1 v() {
        Point point = this.f7311z;
        return new y1(point.x, point.y);
    }

    @Override // androidx.recyclerview.widget.x1
    public final int v0(int i6, f2 f2Var, p2 p2Var) {
        k.m(f2Var, "recycler");
        k.m(p2Var, "state");
        int i10 = this.f7310y + i6;
        int iK = c.k(i10, 0, (D() - 1) * this.f7311z.x);
        this.f7310y = iK;
        int i11 = (iK + i6) - i10;
        if (i11 == 0) {
            return 0;
        }
        t(f2Var);
        L0(f2Var);
        return i11;
    }

    @Override // androidx.recyclerview.widget.x1
    public final void w0(int i6) {
        if (i6 < 0 || i6 >= D()) {
            return;
        }
        this.C = i6;
        int i10 = this.f7310y;
        int iD = D();
        StringBuilder sbS = e.s("scrollToPosition: ", i6, ", scrollOffset: ", i10, ", itemCount: ");
        sbS.append(iD);
        LogTagBuildersKt.info(this, sbS.toString());
        u0();
    }
}
