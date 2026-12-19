package x6;

import android.accessibilityservice.AccessibilityServiceInfo;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Rect;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityManager;
import com.google.android.material.behavior.SwipeDismissBehavior;
import com.google.android.material.snackbar.SnackbarContentLayout;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.List;
import java.util.WeakHashMap;
import s2.a0;
import y0.k0;
import y0.n0;
import y0.q0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public abstract class m {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final String f25198s = "m";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ViewGroup f25199a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Context f25200b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final l f25201c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final n f25202d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f25203e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public i f25204f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f25206h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f25207i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f25208j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f25209k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f25210l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f25211m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public ArrayList f25212n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final AccessibilityManager f25213o;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final int[] f25197r = {R.attr.snackbarStyle};

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final Handler f25196q = new Handler(Looper.getMainLooper(), new f());

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final g f25205g = new g(this, 0);

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final h f25214p = new h(this);

    public m(Context context, ViewGroup viewGroup, SnackbarContentLayout snackbarContentLayout, SnackbarContentLayout snackbarContentLayout2) {
        if (snackbarContentLayout == null) {
            throw new IllegalArgumentException("Transient bottom bar must have non-null content");
        }
        if (snackbarContentLayout2 == null) {
            throw new IllegalArgumentException("Transient bottom bar must have non-null callback");
        }
        this.f25199a = viewGroup;
        this.f25202d = snackbarContentLayout2;
        this.f25200b = context;
        tm.a.k(context, tm.a.f23332q, "Theme.AppCompat");
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(context);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(f25197r);
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(0, -1);
        typedArrayObtainStyledAttributes.recycle();
        int i6 = 1;
        l lVar = (l) layoutInflaterFrom.inflate(resourceId != -1 ? R.layout.mtrl_layout_snackbar : R.layout.design_layout_snackbar, viewGroup, false);
        this.f25201c = lVar;
        lVar.setBaseTransientBottomBar(this);
        float actionTextColorAlpha = lVar.getActionTextColorAlpha();
        if (actionTextColorAlpha != 1.0f) {
            snackbarContentLayout.f5227h.setTextColor(k9.a.c0(actionTextColorAlpha, k9.a.C(R.attr.colorSurface, snackbarContentLayout), snackbarContentLayout.f5227h.getCurrentTextColor()));
        }
        lVar.addView(snackbarContentLayout);
        WeakHashMap weakHashMap = y0.f25901a;
        n0.f(lVar, 1);
        k0.s(lVar, 1);
        lVar.setFitsSystemWindows(true);
        q0.u(lVar, new r6.c(i6, this));
        y0.j(lVar, new a0(6, this));
        this.f25213o = (AccessibilityManager) context.getSystemService("accessibility");
    }

    public final void a(int i6) {
        r rVarB = r.b();
        h hVar = this.f25214p;
        synchronized (rVarB.f25223a) {
            if (rVarB.c(hVar)) {
                rVarB.a(rVarB.f25225c, i6);
            } else {
                q qVar = rVarB.f25226d;
                boolean z2 = false;
                if (qVar != null) {
                    if (hVar != null && qVar.f25219a.get() == hVar) {
                        z2 = true;
                    }
                }
                if (z2) {
                    rVarB.a(rVarB.f25226d, i6);
                }
            }
        }
    }

    public final View b() {
        i iVar = this.f25204f;
        if (iVar == null) {
            return null;
        }
        return (View) iVar.f25183h.get();
    }

    public final void c(int i6) {
        r rVarB = r.b();
        h hVar = this.f25214p;
        synchronized (rVarB.f25223a) {
            if (rVarB.c(hVar)) {
                rVarB.f25225c = null;
                if (rVarB.f25226d != null) {
                    rVarB.e();
                }
            }
        }
        ArrayList arrayList = this.f25212n;
        if (arrayList != null) {
            int size = arrayList.size();
            while (true) {
                size--;
                if (size < 0) {
                    break;
                } else {
                    ((j) this.f25212n.get(size)).onDismissed(this, i6);
                }
            }
        }
        ViewParent parent = this.f25201c.getParent();
        if (parent instanceof ViewGroup) {
            ((ViewGroup) parent).removeView(this.f25201c);
        }
    }

    public final void d() {
        r rVarB = r.b();
        h hVar = this.f25214p;
        synchronized (rVarB.f25223a) {
            if (rVarB.c(hVar)) {
                rVarB.d(rVarB.f25225c);
            }
        }
        ArrayList arrayList = this.f25212n;
        if (arrayList == null) {
            return;
        }
        int size = arrayList.size();
        while (true) {
            size--;
            if (size < 0) {
                return;
            } else {
                ((j) this.f25212n.get(size)).onShown(this);
            }
        }
    }

    public final void e() {
        List<AccessibilityServiceInfo> enabledAccessibilityServiceList;
        boolean z2 = true;
        AccessibilityManager accessibilityManager = this.f25213o;
        if (accessibilityManager != null && ((enabledAccessibilityServiceList = accessibilityManager.getEnabledAccessibilityServiceList(1)) == null || !enabledAccessibilityServiceList.isEmpty())) {
            z2 = false;
        }
        l lVar = this.f25201c;
        if (z2) {
            lVar.post(new g(this, 2));
            return;
        }
        if (lVar.getParent() != null) {
            lVar.setVisibility(0);
        }
        d();
    }

    public final void f() {
        l lVar = this.f25201c;
        ViewGroup.LayoutParams layoutParams = lVar.getLayoutParams();
        if (!(layoutParams instanceof ViewGroup.MarginLayoutParams) || lVar.f25194p == null) {
            Log.w(f25198s, "Unable to update margins because layout params are not MarginLayoutParams");
            return;
        }
        if (lVar.getParent() == null) {
            return;
        }
        int i6 = b() != null ? this.f25210l : this.f25206h;
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
        Rect rect = lVar.f25194p;
        marginLayoutParams.bottomMargin = rect.bottom + i6;
        marginLayoutParams.leftMargin = rect.left + this.f25207i;
        marginLayoutParams.rightMargin = rect.right + this.f25208j;
        marginLayoutParams.topMargin = rect.top;
        lVar.requestLayout();
        boolean z2 = false;
        if (this.f25209k > 0) {
            ViewGroup.LayoutParams layoutParams2 = lVar.getLayoutParams();
            if ((layoutParams2 instanceof k0.f) && (((k0.f) layoutParams2).f15998a instanceof SwipeDismissBehavior)) {
                z2 = true;
            }
        }
        if (z2) {
            g gVar = this.f25205g;
            lVar.removeCallbacks(gVar);
            lVar.post(gVar);
        }
    }
}
