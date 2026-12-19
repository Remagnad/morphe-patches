package of;

import android.view.View;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.search.ui.honeypot.presentation.control.GestureControlView;
import com.honeyspace.ui.common.Scrollable;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostView;
import com.honeyspace.ui.honeypots.workspace.presentation.MinusOneEditPage;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayoutContainer;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class f1 extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f19056e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final f1 f19038h = new f1(0);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final f1 f19039i = new f1(1);

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final f1 f19040j = new f1(2);

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final f1 f19041k = new f1(3);

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final f1 f19042l = new f1(4);

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final f1 f19043m = new f1(5);

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final f1 f19044n = new f1(6);

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final f1 f19045o = new f1(7);

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final f1 f19046p = new f1(8);

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final f1 f19047q = new f1(9);

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final f1 f19048r = new f1(10);

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final f1 f19049s = new f1(11);

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final f1 f19050t = new f1(12);

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public static final f1 f19051u = new f1(13);

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final f1 f19052v = new f1(14);
    public static final f1 w = new f1(15);

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static final f1 f19053x = new f1(16);

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final f1 f19054y = new f1(18);

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final f1 f19055z = new f1(19);
    public static final f1 A = new f1(20);
    public static final f1 B = new f1(21);
    public static final f1 C = new f1(22);
    public static final f1 D = new f1(23);
    public static final f1 E = new f1(24);
    public static final f1 F = new f1(25);
    public static final f1 G = new f1(26);
    public static final f1 H = new f1(27);
    public static final f1 I = new f1(28);
    public static final f1 J = new f1(29);

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ f1(int i6) {
        super(1);
        this.f19056e = i6;
    }

    public final Boolean a(AppsEdgeItem appsEdgeItem) {
        switch (this.f19056e) {
            case 21:
                return Boolean.valueOf(appsEdgeItem.isDummy());
            default:
                return Boolean.valueOf(appsEdgeItem.isEmpty());
        }
    }

    public final Comparable b(lf.i0 i0Var) {
        switch (this.f19056e) {
            case 15:
                return Integer.valueOf(i0Var.e());
            default:
                return Integer.valueOf(i0Var.d());
        }
    }

    public final Boolean invoke(View view) {
        switch (this.f19056e) {
            case 7:
                gi.k.m(view, "it");
                return Boolean.valueOf(view.getVisibility() == 0);
            case 10:
                gi.k.m(view, "it");
                return Boolean.valueOf(view instanceof Scrollable);
            default:
                return Boolean.valueOf(view instanceof GestureControlView);
        }
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        mm.n nVar = mm.n.f17980a;
        Float fValueOf = Float.valueOf(0.0f);
        int i6 = this.f19056e;
        switch (i6) {
            case 0:
                return invoke(obj);
            case 1:
                return invoke(obj);
            case 2:
                return invoke(obj);
            case 3:
                return invoke(obj);
            case 4:
                return invoke(obj);
            case 5:
                return invoke(obj);
            case 6:
                return invoke(obj);
            case 7:
                return invoke((View) obj);
            case 8:
                return invoke(obj);
            case 9:
                return invoke(obj);
            case 10:
                return invoke((View) obj);
            case 11:
                return invoke(obj);
            case 12:
                return invoke(obj);
            case 13:
                gi.k.m((String) obj, "<anonymous parameter 0>");
                return nVar;
            case 14:
                HoneyState honeyState = (HoneyState) obj;
                switch (i6) {
                    case 14:
                        gi.k.m(honeyState, "it");
                        return fValueOf;
                    default:
                        gi.k.m(honeyState, "it");
                        return fValueOf;
                }
            case 15:
                return b((lf.i0) obj);
            case 16:
                return b((lf.i0) obj);
            case 17:
                return nVar;
            case 18:
                gi.k.m((lf.i0) obj, "it");
                return ",";
            case 19:
                gi.k.m((lf.i0) obj, "it");
                return nVar;
            case 20:
                HoneyState honeyState2 = (HoneyState) obj;
                switch (i6) {
                    case 14:
                        gi.k.m(honeyState2, "it");
                        return fValueOf;
                    default:
                        gi.k.m(honeyState2, "it");
                        return fValueOf;
                }
            case 21:
                return a((AppsEdgeItem) obj);
            case 22:
                return a((AppsEdgeItem) obj);
            case 23:
                gi.k.m((AppItem) obj, "it");
                return nVar;
            case 24:
                gi.k.m((AppsEdgeItem) obj, "it");
                return nVar;
            case 25:
                gi.k.m((List) obj, "<anonymous parameter 0>");
                return nVar;
            case 26:
                return invoke(obj);
            case 27:
                return invoke((View) obj);
            case 28:
                nm.r rVar = (nm.r) obj;
                gi.k.m(rVar, "it");
                return rVar.f18317b;
            default:
                return invoke(obj);
        }
    }

    @Override // um.c
    public final Boolean invoke(Object obj) {
        switch (this.f19056e) {
            case 0:
                return Boolean.valueOf(obj instanceof MinusOneEditPage);
            case 1:
                return Boolean.valueOf(obj instanceof WorkspaceCellLayout);
            case 2:
                return Boolean.valueOf(obj instanceof HoneyAppWidgetHostView);
            case 3:
                return Boolean.valueOf(obj instanceof WorkspaceCellLayoutContainer);
            case 4:
                return Boolean.valueOf(obj instanceof WorkspaceCellLayout);
            case 5:
                return Boolean.valueOf(obj instanceof HoneyAppWidgetHostView);
            case 6:
                return Boolean.valueOf(obj instanceof WorkspaceCellLayoutContainer);
            case 8:
                return Boolean.valueOf(obj instanceof WorkspaceCellLayout);
            case 9:
                return Boolean.valueOf(obj instanceof WorkspaceCellLayout);
            case 11:
                return Boolean.valueOf(obj instanceof WorkspaceCellLayout);
            case 12:
                return Boolean.valueOf(obj instanceof WorkspaceCellLayout);
            case 26:
                return Boolean.valueOf(obj instanceof WorkspaceFastRecyclerView);
            default:
                return Boolean.valueOf(obj == null);
        }
    }
}
