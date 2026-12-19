package f;

import android.R;
import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.drawable.ColorDrawable;
import android.util.TypedValue;
import android.view.ContextThemeWrapper;
import android.view.KeyCharacterMap;
import android.view.KeyEvent;
import android.view.View;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.DecelerateInterpolator;
import androidx.appcompat.widget.ActionBarContainer;
import androidx.appcompat.widget.ActionBarContextView;
import androidx.appcompat.widget.ActionBarOverlayLayout;
import androidx.appcompat.widget.Toolbar;
import androidx.appcompat.widget.f1;
import androidx.appcompat.widget.o4;
import androidx.appcompat.widget.s4;
import java.util.ArrayList;
import java.util.WeakHashMap;
import y0.g1;
import y0.i1;
import y0.j1;

/* JADX INFO: loaded from: classes.dex */
public final class c1 extends b implements androidx.appcompat.widget.g {

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final AccelerateInterpolator f9930y = new AccelerateInterpolator();

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final DecelerateInterpolator f9931z = new DecelerateInterpolator();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Context f9932a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Context f9933b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public ActionBarOverlayLayout f9934c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public ActionBarContainer f9935d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public f1 f9936e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public ActionBarContextView f9937f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final View f9938g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f9939h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public b1 f9940i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public b1 f9941j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public j.b f9942k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f9943l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ArrayList f9944m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f9945n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f9946o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f9947p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f9948q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f9949r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public j.m f9950s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f9951t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public boolean f9952u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final a1 f9953v;
    public final a1 w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final u0 f9954x;

    public c1(Activity activity, boolean z2) {
        new ArrayList();
        this.f9944m = new ArrayList();
        this.f9945n = 0;
        this.f9946o = true;
        this.f9949r = true;
        this.f9953v = new a1(this, 0);
        this.w = new a1(this, 1);
        this.f9954x = new u0(2, this);
        View decorView = activity.getWindow().getDecorView();
        z(decorView);
        if (z2) {
            return;
        }
        this.f9938g = decorView.findViewById(R.id.content);
    }

    public final void A() {
        ((s4) this.f9936e).getClass();
        this.f9935d.setTabContainer(null);
        this.f9936e.getClass();
        ((s4) this.f9936e).f1291a.setCollapsible(false);
        this.f9934c.setHasNonEmbeddedTabs(false);
    }

    public final void B(boolean z2) {
        int i6 = 0;
        boolean z3 = this.f9948q || !this.f9947p;
        View view = this.f9938g;
        u0 u0Var = this.f9954x;
        if (!z3) {
            if (this.f9949r) {
                this.f9949r = false;
                j.m mVar = this.f9950s;
                if (mVar != null) {
                    mVar.a();
                }
                int i10 = this.f9945n;
                a1 a1Var = this.f9953v;
                if (i10 != 0 || (!this.f9951t && !z2)) {
                    a1Var.c();
                    return;
                }
                this.f9935d.setAlpha(1.0f);
                this.f9935d.setTransitioning(true);
                j.m mVar2 = new j.m();
                float f10 = -this.f9935d.getHeight();
                if (z2) {
                    int[] iArr = {0, 0};
                    this.f9935d.getLocationInWindow(iArr);
                    f10 -= iArr[1];
                }
                j1 j1VarA = y0.y0.a(this.f9935d);
                j1VarA.e(f10);
                View view2 = (View) j1VarA.f25867a.get();
                if (view2 != null) {
                    i1.a(view2.animate(), u0Var != null ? new g1(i6, u0Var, view2) : null);
                }
                boolean z9 = mVar2.f14702e;
                ArrayList arrayList = mVar2.f14698a;
                if (!z9) {
                    arrayList.add(j1VarA);
                }
                if (this.f9946o && view != null) {
                    j1 j1VarA2 = y0.y0.a(view);
                    j1VarA2.e(f10);
                    if (!mVar2.f14702e) {
                        arrayList.add(j1VarA2);
                    }
                }
                AccelerateInterpolator accelerateInterpolator = f9930y;
                boolean z10 = mVar2.f14702e;
                if (!z10) {
                    mVar2.f14700c = accelerateInterpolator;
                }
                if (!z10) {
                    mVar2.f14699b = 250L;
                }
                if (!z10) {
                    mVar2.f14701d = a1Var;
                }
                this.f9950s = mVar2;
                mVar2.b();
                return;
            }
            return;
        }
        if (this.f9949r) {
            return;
        }
        this.f9949r = true;
        j.m mVar3 = this.f9950s;
        if (mVar3 != null) {
            mVar3.a();
        }
        this.f9935d.setVisibility(0);
        int i11 = this.f9945n;
        a1 a1Var2 = this.w;
        if (i11 == 0 && (this.f9951t || z2)) {
            this.f9935d.setTranslationY(0.0f);
            float f11 = -this.f9935d.getHeight();
            if (z2) {
                int[] iArr2 = {0, 0};
                this.f9935d.getLocationInWindow(iArr2);
                f11 -= iArr2[1];
            }
            this.f9935d.setTranslationY(f11);
            j.m mVar4 = new j.m();
            j1 j1VarA3 = y0.y0.a(this.f9935d);
            j1VarA3.e(0.0f);
            View view3 = (View) j1VarA3.f25867a.get();
            if (view3 != null) {
                i1.a(view3.animate(), u0Var != null ? new g1(i6, u0Var, view3) : null);
            }
            boolean z11 = mVar4.f14702e;
            ArrayList arrayList2 = mVar4.f14698a;
            if (!z11) {
                arrayList2.add(j1VarA3);
            }
            if (this.f9946o && view != null) {
                view.setTranslationY(f11);
                j1 j1VarA4 = y0.y0.a(view);
                j1VarA4.e(0.0f);
                if (!mVar4.f14702e) {
                    arrayList2.add(j1VarA4);
                }
            }
            DecelerateInterpolator decelerateInterpolator = f9931z;
            boolean z12 = mVar4.f14702e;
            if (!z12) {
                mVar4.f14700c = decelerateInterpolator;
            }
            if (!z12) {
                mVar4.f14699b = 250L;
            }
            if (!z12) {
                mVar4.f14701d = a1Var2;
            }
            this.f9950s = mVar4;
            mVar4.b();
        } else {
            this.f9935d.setAlpha(1.0f);
            this.f9935d.setTranslationY(0.0f);
            if (this.f9946o && view != null) {
                view.setTranslationY(0.0f);
            }
            a1Var2.c();
        }
        ActionBarOverlayLayout actionBarOverlayLayout = this.f9934c;
        if (actionBarOverlayLayout != null) {
            WeakHashMap weakHashMap = y0.y0.f25901a;
            y0.o0.c(actionBarOverlayLayout);
        }
    }

    @Override // f.b
    public final boolean b() {
        f1 f1Var = this.f9936e;
        if (f1Var != null) {
            o4 o4Var = ((s4) f1Var).f1291a.S;
            if ((o4Var == null || o4Var.f1205h == null) ? false : true) {
                o4 o4Var2 = ((s4) f1Var).f1291a.S;
                k.n nVar = o4Var2 == null ? null : o4Var2.f1205h;
                if (nVar != null) {
                    nVar.collapseActionView();
                }
                return true;
            }
        }
        return false;
    }

    @Override // f.b
    public final void c(boolean z2) {
        if (z2 == this.f9943l) {
            return;
        }
        this.f9943l = z2;
        ArrayList arrayList = this.f9944m;
        if (arrayList.size() <= 0) {
            return;
        }
        android.support.v4.media.e.w(arrayList.get(0));
        throw null;
    }

    @Override // f.b
    public final int d() {
        return ((s4) this.f9936e).f1292b;
    }

    @Override // f.b
    public final Context e() {
        if (this.f9933b == null) {
            TypedValue typedValue = new TypedValue();
            this.f9932a.getTheme().resolveAttribute(com.sec.android.app.launcher.R.attr.actionBarWidgetTheme, typedValue, true);
            int i6 = typedValue.resourceId;
            if (i6 != 0) {
                this.f9933b = new ContextThemeWrapper(this.f9932a, i6);
            } else {
                this.f9933b = this.f9932a;
            }
        }
        return this.f9933b;
    }

    @Override // f.b
    public final void g() {
        A();
    }

    @Override // f.b
    public final boolean i(int i6, KeyEvent keyEvent) {
        k.l lVar;
        b1 b1Var = this.f9940i;
        if (b1Var == null || (lVar = b1Var.f9926j) == null) {
            return false;
        }
        lVar.setQwertyMode(KeyCharacterMap.load(keyEvent != null ? keyEvent.getDeviceId() : -1).getKeyboardType() != 1);
        return lVar.performShortcut(i6, keyEvent, 0);
    }

    @Override // f.b
    public final void l(ColorDrawable colorDrawable) {
        this.f9935d.setPrimaryBackground(colorDrawable);
    }

    @Override // f.b
    public final void m(boolean z2) {
        if (this.f9939h) {
            return;
        }
        n(z2);
    }

    @Override // f.b
    public final void n(boolean z2) {
        p(z2 ? 4 : 0, 4);
    }

    @Override // f.b
    public final void o() {
        this.f9939h = true;
        ((s4) this.f9936e).c(12);
    }

    @Override // f.b
    public final void p(int i6, int i10) {
        f1 f1Var = this.f9936e;
        int i11 = ((s4) f1Var).f1292b;
        if ((i10 & 4) != 0) {
            this.f9939h = true;
        }
        ((s4) f1Var).c((i6 & i10) | ((~i10) & i11));
    }

    @Override // f.b
    public final void q() {
        p(0, 2);
    }

    @Override // f.b
    public final void r(boolean z2) {
        p(z2 ? 8 : 0, 8);
    }

    @Override // f.b
    public final void s(boolean z2) {
        j.m mVar;
        this.f9951t = z2;
        if (z2 || (mVar = this.f9950s) == null) {
            return;
        }
        mVar.a();
    }

    @Override // f.b
    public final void t(ColorDrawable colorDrawable) {
        this.f9935d.setStackedBackground(colorDrawable);
    }

    @Override // f.b
    public final void u(int i6) {
        v(this.f9932a.getString(i6));
    }

    @Override // f.b
    public final void v(String str) {
        s4 s4Var = (s4) this.f9936e;
        s4Var.f1297g = true;
        s4Var.f1298h = str;
        if ((s4Var.f1292b & 8) != 0) {
            Toolbar toolbar = s4Var.f1291a;
            toolbar.setTitle(str);
            if (s4Var.f1297g) {
                y0.y0.k(toolbar.getRootView(), str);
            }
        }
    }

    @Override // f.b
    public final void w(CharSequence charSequence) {
        s4 s4Var = (s4) this.f9936e;
        if (s4Var.f1297g) {
            return;
        }
        s4Var.f1298h = charSequence;
        if ((s4Var.f1292b & 8) != 0) {
            Toolbar toolbar = s4Var.f1291a;
            toolbar.setTitle(charSequence);
            if (s4Var.f1297g) {
                y0.y0.k(toolbar.getRootView(), charSequence);
            }
        }
    }

    @Override // f.b
    public final j.c x(b0 b0Var) {
        b1 b1Var = this.f9940i;
        if (b1Var != null) {
            b1Var.a();
        }
        this.f9934c.setHideOnContentScrollEnabled(false);
        this.f9937f.h();
        b1 b1Var2 = new b1(this, this.f9937f.getContext(), b0Var);
        k.l lVar = b1Var2.f9926j;
        lVar.w();
        try {
            boolean zC = b1Var2.f9927k.c(b1Var2, lVar);
            lVar.v();
            if (!zC) {
                return null;
            }
            this.f9940i = b1Var2;
            b1Var2.g();
            this.f9937f.f(b1Var2);
            y(true);
            return b1Var2;
        } catch (Throwable th2) {
            lVar.v();
            throw th2;
        }
    }

    public final void y(boolean z2) {
        j1 j1VarE;
        j1 j1VarE2;
        if (z2) {
            if (!this.f9948q) {
                this.f9948q = true;
                ActionBarOverlayLayout actionBarOverlayLayout = this.f9934c;
                if (actionBarOverlayLayout != null) {
                    actionBarOverlayLayout.setShowingForActionMode(true);
                }
                B(false);
            }
        } else if (this.f9948q) {
            this.f9948q = false;
            ActionBarOverlayLayout actionBarOverlayLayout2 = this.f9934c;
            if (actionBarOverlayLayout2 != null) {
                actionBarOverlayLayout2.setShowingForActionMode(false);
            }
            B(false);
        }
        ActionBarContainer actionBarContainer = this.f9935d;
        WeakHashMap weakHashMap = y0.y0.f25901a;
        if (!y0.n0.c(actionBarContainer)) {
            if (z2) {
                ((s4) this.f9936e).f1291a.setVisibility(4);
                this.f9937f.setVisibility(0);
                return;
            } else {
                ((s4) this.f9936e).f1291a.setVisibility(0);
                this.f9937f.setVisibility(8);
                return;
            }
        }
        if (z2) {
            s4 s4Var = (s4) this.f9936e;
            j1VarE = y0.y0.a(s4Var.f1291a);
            j1VarE.a(0.0f);
            j1VarE.c(100L);
            j1VarE.d(new j.l(s4Var, 4));
            j1VarE2 = this.f9937f.e(0, 200L);
        } else {
            s4 s4Var2 = (s4) this.f9936e;
            j1 j1VarA = y0.y0.a(s4Var2.f1291a);
            j1VarA.a(1.0f);
            j1VarA.c(200L);
            j1VarA.d(new j.l(s4Var2, 0));
            j1VarE = this.f9937f.e(8, 100L);
            j1VarE2 = j1VarA;
        }
        j.m mVar = new j.m();
        ArrayList arrayList = mVar.f14698a;
        arrayList.add(j1VarE);
        View view = (View) j1VarE.f25867a.get();
        long duration = view != null ? view.animate().getDuration() : 0L;
        View view2 = (View) j1VarE2.f25867a.get();
        if (view2 != null) {
            view2.animate().setStartDelay(duration);
        }
        arrayList.add(j1VarE2);
        mVar.b();
    }

    public final void z(View view) {
        f1 wrapper;
        ActionBarOverlayLayout actionBarOverlayLayout = (ActionBarOverlayLayout) view.findViewById(com.sec.android.app.launcher.R.id.decor_content_parent);
        this.f9934c = actionBarOverlayLayout;
        if (actionBarOverlayLayout != null) {
            actionBarOverlayLayout.setActionBarVisibilityCallback(this);
        }
        KeyEvent.Callback callbackFindViewById = view.findViewById(com.sec.android.app.launcher.R.id.action_bar);
        if (callbackFindViewById instanceof f1) {
            wrapper = (f1) callbackFindViewById;
        } else {
            if (!(callbackFindViewById instanceof Toolbar)) {
                throw new IllegalStateException("Can't make a decor toolbar out of ".concat(callbackFindViewById != null ? callbackFindViewById.getClass().getSimpleName() : "null"));
            }
            wrapper = ((Toolbar) callbackFindViewById).getWrapper();
        }
        this.f9936e = wrapper;
        this.f9937f = (ActionBarContextView) view.findViewById(com.sec.android.app.launcher.R.id.action_context_bar);
        ActionBarContainer actionBarContainer = (ActionBarContainer) view.findViewById(com.sec.android.app.launcher.R.id.action_bar_container);
        this.f9935d = actionBarContainer;
        f1 f1Var = this.f9936e;
        if (f1Var == null || this.f9937f == null || actionBarContainer == null) {
            throw new IllegalStateException(c1.class.getSimpleName().concat(" can only be used with a compatible window decor layout"));
        }
        this.f9932a = ((s4) f1Var).a();
        f1 f1Var2 = this.f9936e;
        if ((((s4) f1Var2).f1292b & 4) != 0) {
            this.f9939h = true;
        }
        f1Var2.getClass();
        A();
        TypedArray typedArrayObtainStyledAttributes = this.f9932a.obtainStyledAttributes(null, d.a.f8205a, com.sec.android.app.launcher.R.attr.actionBarStyle, 0);
        if (typedArrayObtainStyledAttributes.getBoolean(14, false)) {
            ActionBarOverlayLayout actionBarOverlayLayout2 = this.f9934c;
            if (!actionBarOverlayLayout2.f762n) {
                throw new IllegalStateException("Action bar must be in overlay mode (Window.FEATURE_OVERLAY_ACTION_BAR) to enable hide on content scroll");
            }
            this.f9952u = true;
            actionBarOverlayLayout2.setHideOnContentScrollEnabled(true);
        }
        int dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(12, 0);
        if (dimensionPixelSize != 0) {
            ActionBarContainer actionBarContainer2 = this.f9935d;
            WeakHashMap weakHashMap = y0.y0.f25901a;
            y0.q0.s(actionBarContainer2, dimensionPixelSize);
        }
        typedArrayObtainStyledAttributes.recycle();
    }

    public c1(Dialog dialog) {
        new ArrayList();
        this.f9944m = new ArrayList();
        this.f9945n = 0;
        this.f9946o = true;
        this.f9949r = true;
        this.f9953v = new a1(this, 0);
        this.w = new a1(this, 1);
        this.f9954x = new u0(2, this);
        z(dialog.getWindow().getDecorView());
    }
}
