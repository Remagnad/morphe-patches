package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.View;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class s {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final View f1276a;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public j4 f1279d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public j4 f1280e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public j4 f1281f;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f1278c = -1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final v f1277b = v.a();

    public s(View view) {
        this.f1276a = view;
    }

    public final void a() {
        View view = this.f1276a;
        Drawable background = view.getBackground();
        if (background != null) {
            boolean z2 = false;
            if (this.f1279d != null) {
                if (this.f1281f == null) {
                    this.f1281f = new j4();
                }
                j4 j4Var = this.f1281f;
                j4Var.f1119c = null;
                j4Var.f1118b = false;
                j4Var.f1120d = null;
                j4Var.f1117a = false;
                WeakHashMap weakHashMap = y0.y0.f25901a;
                ColorStateList colorStateListG = y0.q0.g(view);
                if (colorStateListG != null) {
                    j4Var.f1118b = true;
                    j4Var.f1119c = colorStateListG;
                }
                PorterDuff.Mode modeH = y0.q0.h(view);
                if (modeH != null) {
                    j4Var.f1117a = true;
                    j4Var.f1120d = modeH;
                }
                if (j4Var.f1118b || j4Var.f1117a) {
                    v.d(background, j4Var, view.getDrawableState());
                    z2 = true;
                }
                if (z2) {
                    return;
                }
            }
            j4 j4Var2 = this.f1280e;
            if (j4Var2 != null) {
                v.d(background, j4Var2, view.getDrawableState());
                return;
            }
            j4 j4Var3 = this.f1279d;
            if (j4Var3 != null) {
                v.d(background, j4Var3, view.getDrawableState());
            }
        }
    }

    public final ColorStateList b() {
        j4 j4Var = this.f1280e;
        if (j4Var != null) {
            return (ColorStateList) j4Var.f1119c;
        }
        return null;
    }

    public final PorterDuff.Mode c() {
        j4 j4Var = this.f1280e;
        if (j4Var != null) {
            return (PorterDuff.Mode) j4Var.f1120d;
        }
        return null;
    }

    public final void d(AttributeSet attributeSet, int i6) {
        View view = this.f1276a;
        Context context = view.getContext();
        int[] iArr = d.a.C;
        x2 x2VarM = x2.m(context, attributeSet, iArr, i6);
        View view2 = this.f1276a;
        Context context2 = view2.getContext();
        TypedArray typedArray = x2VarM.f1357b;
        WeakHashMap weakHashMap = y0.y0.f25901a;
        y0.v0.c(view2, context2, iArr, attributeSet, typedArray, i6, 0);
        try {
            if (x2VarM.l(0)) {
                this.f1278c = x2VarM.i(0, -1);
                v vVar = this.f1277b;
                Context context3 = view.getContext();
                int i10 = this.f1278c;
                synchronized (vVar) {
                    vVar.f1320a.f(context3, i10);
                }
            }
            if (x2VarM.l(1)) {
                y0.q0.q(view, x2VarM.b(1));
            }
            if (x2VarM.l(2)) {
                y0.q0.r(view, h1.b(x2VarM.h(2, -1), null));
            }
            x2VarM.n();
        } catch (Throwable th2) {
            x2VarM.n();
            throw th2;
        }
    }

    public final void e() {
        this.f1278c = -1;
        g(null);
        a();
    }

    public final void f(int i6) {
        this.f1278c = i6;
        v vVar = this.f1277b;
        if (vVar != null) {
            Context context = this.f1276a.getContext();
            synchronized (vVar) {
                vVar.f1320a.f(context, i6);
            }
        }
        g(null);
        a();
    }

    public final void g(ColorStateList colorStateList) {
        if (colorStateList != null) {
            if (this.f1279d == null) {
                this.f1279d = new j4();
            }
            j4 j4Var = this.f1279d;
            j4Var.f1119c = colorStateList;
            j4Var.f1118b = true;
        } else {
            this.f1279d = null;
        }
        a();
    }

    public final void h(ColorStateList colorStateList) {
        if (this.f1280e == null) {
            this.f1280e = new j4();
        }
        j4 j4Var = this.f1280e;
        j4Var.f1119c = colorStateList;
        j4Var.f1118b = true;
        a();
    }

    public final void i(PorterDuff.Mode mode) {
        if (this.f1280e == null) {
            this.f1280e = new j4();
        }
        j4 j4Var = this.f1280e;
        j4Var.f1120d = mode;
        j4Var.f1117a = true;
        a();
    }
}
