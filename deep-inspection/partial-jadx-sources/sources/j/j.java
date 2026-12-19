package j;

import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.util.Log;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import k.t;

/* JADX INFO: loaded from: classes.dex */
public final class j {
    public CharSequence A;
    public CharSequence B;
    public final /* synthetic */ k E;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Menu f14663a;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f14670h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f14671i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f14672j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public CharSequence f14673k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public CharSequence f14674l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f14675m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public char f14676n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f14677o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public char f14678p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f14679q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f14680r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f14681s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f14682t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public boolean f14683u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f14684v;
    public int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public String f14685x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public String f14686y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public k.o f14687z;
    public ColorStateList C = null;
    public PorterDuff.Mode D = null;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f14664b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f14665c = 0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f14666d = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f14667e = 0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f14668f = true;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f14669g = true;

    public j(k kVar, Menu menu) {
        this.E = kVar;
        this.f14663a = menu;
    }

    public final Object a(String str, Class[] clsArr, Object[] objArr) {
        try {
            Constructor<?> constructor = Class.forName(str, false, this.E.f14692c.getClassLoader()).getConstructor(clsArr);
            constructor.setAccessible(true);
            return constructor.newInstance(objArr);
        } catch (Exception e3) {
            Log.w("SupportMenuInflater", "Cannot instantiate class: " + str, e3);
            return null;
        }
    }

    public final void b(MenuItem menuItem) {
        boolean z2 = false;
        menuItem.setChecked(this.f14681s).setVisible(this.f14682t).setEnabled(this.f14683u).setCheckable(this.f14680r >= 1).setTitleCondensed(this.f14674l).setIcon(this.f14675m);
        int i6 = this.f14684v;
        if (i6 >= 0) {
            menuItem.setShowAsAction(i6);
        }
        String str = this.f14686y;
        k kVar = this.E;
        if (str != null) {
            if (kVar.f14692c.isRestricted()) {
                throw new IllegalStateException("The android:onClick attribute cannot be used within a restricted context");
            }
            if (kVar.f14693d == null) {
                kVar.f14693d = k.a(kVar.f14692c);
            }
            menuItem.setOnMenuItemClickListener(new i(kVar.f14693d, this.f14686y));
        }
        if (this.f14680r >= 2) {
            if (menuItem instanceof k.n) {
                k.n nVar = (k.n) menuItem;
                nVar.f15968x = (nVar.f15968x & (-5)) | 4;
            } else if (menuItem instanceof t) {
                t tVar = (t) menuItem;
                try {
                    Method method = tVar.f15980e;
                    t0.b bVar = tVar.f15979d;
                    if (method == null) {
                        tVar.f15980e = bVar.getClass().getDeclaredMethod("setExclusiveCheckable", Boolean.TYPE);
                    }
                    tVar.f15980e.invoke(bVar, Boolean.TRUE);
                } catch (Exception e3) {
                    Log.w("MenuItemWrapper", "Error while calling setExclusiveCheckable", e3);
                }
            }
        }
        String str2 = this.f14685x;
        if (str2 != null) {
            menuItem.setActionView((View) a(str2, k.f14688e, kVar.f14690a));
            z2 = true;
        }
        int i10 = this.w;
        if (i10 > 0) {
            if (z2) {
                Log.w("SupportMenuInflater", "Ignoring attribute 'itemActionViewLayout'. Action view already specified.");
            } else {
                menuItem.setActionView(i10);
            }
        }
        k.o oVar = this.f14687z;
        if (oVar != null) {
            if (menuItem instanceof t0.b) {
                ((t0.b) menuItem).a(oVar);
            } else {
                Log.w("MenuItemCompat", "setActionProvider: item does not implement SupportMenuItem; ignoring");
            }
        }
        CharSequence charSequence = this.A;
        boolean z3 = menuItem instanceof t0.b;
        if (z3) {
            ((t0.b) menuItem).setContentDescription(charSequence);
        } else {
            y0.p.h(menuItem, charSequence);
        }
        CharSequence charSequence2 = this.B;
        if (z3) {
            ((t0.b) menuItem).setTooltipText(charSequence2);
        } else {
            y0.p.m(menuItem, charSequence2);
        }
        char c3 = this.f14676n;
        int i11 = this.f14677o;
        if (z3) {
            ((t0.b) menuItem).setAlphabeticShortcut(c3, i11);
        } else {
            y0.p.g(menuItem, c3, i11);
        }
        char c7 = this.f14678p;
        int i12 = this.f14679q;
        if (z3) {
            ((t0.b) menuItem).setNumericShortcut(c7, i12);
        } else {
            y0.p.k(menuItem, c7, i12);
        }
        PorterDuff.Mode mode = this.D;
        if (mode != null) {
            if (z3) {
                ((t0.b) menuItem).setIconTintMode(mode);
            } else {
                y0.p.j(menuItem, mode);
            }
        }
        ColorStateList colorStateList = this.C;
        if (colorStateList != null) {
            if (z3) {
                ((t0.b) menuItem).setIconTintList(colorStateList);
            } else {
                y0.p.i(menuItem, colorStateList);
            }
        }
    }
}
