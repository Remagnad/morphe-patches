package a4;

import android.animation.Animator;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Matrix;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Animatable;
import android.graphics.drawable.Drawable;
import android.view.Choreographer;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import com.samsung.android.sdk.cover.ScoverState;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class x extends Drawable implements Drawable.Callback, Animatable {
    public Bitmap A;
    public Canvas B;
    public Rect C;
    public RectF D;
    public b4.a E;
    public Rect F;
    public Rect G;
    public RectF H;
    public RectF I;
    public Matrix J;
    public Matrix K;
    public boolean L;
    public int M;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public j f133e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final m4.c f134h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f135i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f136j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f137k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ArrayList f138l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public e4.a f139m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public String f140n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public y1.a f141o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f142p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f143q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f144r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public i4.c f145s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f146t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public boolean f147u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f148v;
    public boolean w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public g0 f149x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f150y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final Matrix f151z;

    public x() {
        m4.c cVar = new m4.c();
        this.f134h = cVar;
        this.f135i = true;
        this.f136j = false;
        this.f137k = false;
        this.M = 1;
        this.f138l = new ArrayList();
        v vVar = new v(0, this);
        this.f143q = false;
        this.f144r = true;
        this.f146t = ScoverState.TYPE_NFC_SMART_COVER;
        this.f149x = g0.AUTOMATIC;
        this.f150y = false;
        this.f151z = new Matrix();
        this.L = false;
        cVar.addUpdateListener(vVar);
    }

    public static void f(RectF rectF, Rect rect) {
        rect.set((int) Math.floor(rectF.left), (int) Math.floor(rectF.top), (int) Math.ceil(rectF.right), (int) Math.ceil(rectF.bottom));
    }

    public final void a(final f4.e eVar, final Object obj, final fe.g gVar) {
        float f10;
        i4.c cVar = this.f145s;
        if (cVar == null) {
            this.f138l.add(new w() { // from class: a4.t
                @Override // a4.w
                public final void run() {
                    this.f124a.a(eVar, obj, gVar);
                }
            });
            return;
        }
        boolean zIsEmpty = true;
        if (eVar == f4.e.f10326c) {
            cVar.e(gVar, obj);
        } else {
            f4.f fVar = eVar.f10328b;
            if (fVar != null) {
                fVar.e(gVar, obj);
            } else {
                ArrayList arrayList = new ArrayList();
                this.f145s.d(eVar, 0, arrayList, new f4.e(new String[0]));
                for (int i6 = 0; i6 < arrayList.size(); i6++) {
                    ((f4.e) arrayList.get(i6)).f10328b.e(gVar, obj);
                }
                zIsEmpty = true ^ arrayList.isEmpty();
            }
        }
        if (zIsEmpty) {
            invalidateSelf();
            if (obj == a0.E) {
                m4.c cVar2 = this.f134h;
                j jVar = cVar2.f17425p;
                if (jVar == null) {
                    f10 = 0.0f;
                } else {
                    float f11 = cVar2.f17421l;
                    float f12 = jVar.f94k;
                    f10 = (f11 - f12) / (jVar.f95l - f12);
                }
                t(f10);
            }
        }
    }

    public final boolean b() {
        return this.f135i || this.f136j;
    }

    public final void c() {
        j jVar = this.f133e;
        if (jVar == null) {
            return;
        }
        android.support.v4.media.n nVar = k4.r.f16103a;
        Rect rect = jVar.f93j;
        i4.c cVar = new i4.c(this, new i4.f(Collections.emptyList(), jVar, "__container", -1L, 1, -1L, null, Collections.emptyList(), new g4.d(null, null, null, null, null, null, null, null, null), 0, 0, 0, 0.0f, 0.0f, rect.width(), rect.height(), null, null, Collections.emptyList(), 1, null, false, null, null), jVar.f92i, jVar);
        this.f145s = cVar;
        if (this.f148v) {
            cVar.r(true);
        }
        this.f145s.H = this.f144r;
    }

    public final void d() {
        m4.c cVar = this.f134h;
        if (cVar.f17426q) {
            cVar.cancel();
            if (!isVisible()) {
                this.M = 1;
            }
        }
        this.f133e = null;
        this.f145s = null;
        this.f139m = null;
        cVar.f17425p = null;
        cVar.f17423n = -2.1474836E9f;
        cVar.f17424o = 2.1474836E9f;
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public final void draw(Canvas canvas) {
        if (this.f137k) {
            try {
                if (this.f150y) {
                    j(canvas, this.f145s);
                } else {
                    g(canvas);
                }
            } catch (Throwable unused) {
                m4.b.f17415a.getClass();
            }
        } else if (this.f150y) {
            j(canvas, this.f145s);
        } else {
            g(canvas);
        }
        this.L = false;
        k9.a.w();
    }

    public final void e() {
        j jVar = this.f133e;
        if (jVar == null) {
            return;
        }
        g0 g0Var = this.f149x;
        boolean z2 = jVar.f97n;
        int i6 = jVar.f98o;
        int iOrdinal = g0Var.ordinal();
        boolean z3 = false;
        if (iOrdinal != 1 && (iOrdinal == 2 || i6 > 4)) {
            z3 = true;
        }
        this.f150y = z3;
    }

    public final void g(Canvas canvas) {
        i4.c cVar = this.f145s;
        j jVar = this.f133e;
        if (cVar == null || jVar == null) {
            return;
        }
        Matrix matrix = this.f151z;
        matrix.reset();
        Rect bounds = getBounds();
        if (!bounds.isEmpty()) {
            matrix.preScale(bounds.width() / jVar.f93j.width(), bounds.height() / jVar.f93j.height());
        }
        cVar.h(canvas, matrix, this.f146t);
    }

    @Override // android.graphics.drawable.Drawable
    public final int getAlpha() {
        return this.f146t;
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicHeight() {
        j jVar = this.f133e;
        if (jVar == null) {
            return -1;
        }
        return jVar.f93j.height();
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicWidth() {
        j jVar = this.f133e;
        if (jVar == null) {
            return -1;
        }
        return jVar.f93j.width();
    }

    @Override // android.graphics.drawable.Drawable
    public final int getOpacity() {
        return -3;
    }

    public final void h() {
        this.f138l.clear();
        this.f134h.k(true);
        if (isVisible()) {
            return;
        }
        this.M = 1;
    }

    public final void i() {
        if (this.f145s == null) {
            this.f138l.add(new r(this, 1));
            return;
        }
        e();
        boolean zB = b();
        m4.c cVar = this.f134h;
        if (zB || cVar.getRepeatCount() == 0) {
            if (isVisible()) {
                cVar.f17426q = true;
                boolean zF = cVar.f();
                Iterator it = cVar.f17417h.iterator();
                while (it.hasNext()) {
                    ((Animator.AnimatorListener) it.next()).onAnimationStart(cVar, zF);
                }
                cVar.o((int) (cVar.f() ? cVar.c() : cVar.d()));
                cVar.f17420k = 0L;
                cVar.f17422m = 0;
                if (cVar.f17426q) {
                    cVar.k(false);
                    Choreographer.getInstance().postFrameCallback(cVar);
                }
                this.M = 1;
            } else {
                this.M = 2;
            }
        }
        if (b()) {
            return;
        }
        l((int) (cVar.f17418i < 0.0f ? cVar.d() : cVar.c()));
        cVar.k(true);
        cVar.g(cVar.f());
        if (isVisible()) {
            return;
        }
        this.M = 1;
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public final void invalidateDrawable(Drawable drawable) {
        Drawable.Callback callback = getCallback();
        if (callback == null) {
            return;
        }
        callback.invalidateDrawable(this);
    }

    @Override // android.graphics.drawable.Drawable
    public final void invalidateSelf() {
        if (this.L) {
            return;
        }
        this.L = true;
        Drawable.Callback callback = getCallback();
        if (callback != null) {
            callback.invalidateDrawable(this);
        }
    }

    @Override // android.graphics.drawable.Animatable
    public final boolean isRunning() {
        m4.c cVar = this.f134h;
        if (cVar == null) {
            return false;
        }
        return cVar.f17426q;
    }

    /* JADX WARN: Code duplicated, block: B:20:0x00e8  */
    public final void j(Canvas canvas, i4.c cVar) {
        boolean z2;
        if (this.f133e == null || cVar == null) {
            return;
        }
        if (this.B == null) {
            this.B = new Canvas();
            this.I = new RectF();
            this.J = new Matrix();
            this.K = new Matrix();
            this.C = new Rect();
            this.D = new RectF();
            this.E = new b4.a();
            this.F = new Rect();
            this.G = new Rect();
            this.H = new RectF();
        }
        canvas.getMatrix(this.J);
        canvas.getClipBounds(this.C);
        Rect rect = this.C;
        this.D.set(rect.left, rect.top, rect.right, rect.bottom);
        this.J.mapRect(this.D);
        f(this.D, this.C);
        if (this.f144r) {
            this.I.set(0.0f, 0.0f, getIntrinsicWidth(), getIntrinsicHeight());
        } else {
            cVar.f(this.I, null, false);
        }
        this.J.mapRect(this.I);
        Rect bounds = getBounds();
        float fWidth = bounds.width() / getIntrinsicWidth();
        float fHeight = bounds.height() / getIntrinsicHeight();
        RectF rectF = this.I;
        rectF.set(rectF.left * fWidth, rectF.top * fHeight, rectF.right * fWidth, rectF.bottom * fHeight);
        Drawable.Callback callback = getCallback();
        if (callback instanceof View) {
            ViewParent parent = ((View) callback).getParent();
            if (parent instanceof ViewGroup) {
                z2 = !((ViewGroup) parent).getClipChildren();
            } else {
                z2 = false;
            }
        } else {
            z2 = false;
        }
        if (!z2) {
            RectF rectF2 = this.I;
            Rect rect2 = this.C;
            rectF2.intersect(rect2.left, rect2.top, rect2.right, rect2.bottom);
        }
        int iCeil = (int) Math.ceil(this.I.width());
        int iCeil2 = (int) Math.ceil(this.I.height());
        if (iCeil == 0 || iCeil2 == 0) {
            return;
        }
        Bitmap bitmap = this.A;
        if (bitmap == null || bitmap.getWidth() < iCeil || this.A.getHeight() < iCeil2) {
            Bitmap bitmapCreateBitmap = Bitmap.createBitmap(iCeil, iCeil2, Bitmap.Config.ARGB_8888);
            this.A = bitmapCreateBitmap;
            this.B.setBitmap(bitmapCreateBitmap);
            this.L = true;
        } else if (this.A.getWidth() > iCeil || this.A.getHeight() > iCeil2) {
            Bitmap bitmapCreateBitmap2 = Bitmap.createBitmap(this.A, 0, 0, iCeil, iCeil2);
            this.A = bitmapCreateBitmap2;
            this.B.setBitmap(bitmapCreateBitmap2);
            this.L = true;
        }
        if (this.L) {
            Matrix matrix = this.f151z;
            matrix.set(this.J);
            matrix.preScale(fWidth, fHeight);
            RectF rectF3 = this.I;
            matrix.postTranslate(-rectF3.left, -rectF3.top);
            this.A.eraseColor(0);
            cVar.h(this.B, matrix, this.f146t);
            this.J.invert(this.K);
            this.K.mapRect(this.H, this.I);
            f(this.H, this.G);
        }
        this.F.set(0, 0, iCeil, iCeil2);
        canvas.drawBitmap(this.A, this.F, this.G, this.E);
    }

    public final void k() {
        if (this.f145s == null) {
            this.f138l.add(new r(this, 0));
            return;
        }
        e();
        boolean zB = b();
        m4.c cVar = this.f134h;
        if (zB || cVar.getRepeatCount() == 0) {
            if (isVisible()) {
                cVar.f17426q = true;
                cVar.k(false);
                Choreographer.getInstance().postFrameCallback(cVar);
                cVar.f17420k = 0L;
                if (cVar.f() && cVar.f17421l == cVar.d()) {
                    cVar.f17421l = cVar.c();
                } else if (!cVar.f() && cVar.f17421l == cVar.c()) {
                    cVar.f17421l = cVar.d();
                }
                this.M = 1;
            } else {
                this.M = 3;
            }
        }
        if (b()) {
            return;
        }
        l((int) (cVar.f17418i < 0.0f ? cVar.d() : cVar.c()));
        cVar.k(true);
        cVar.g(cVar.f());
        if (isVisible()) {
            return;
        }
        this.M = 1;
    }

    public final void l(int i6) {
        if (this.f133e == null) {
            this.f138l.add(new q(this, i6, 2));
        } else {
            this.f134h.o(i6);
        }
    }

    public final void m(int i6) {
        if (this.f133e == null) {
            this.f138l.add(new q(this, i6, 1));
            return;
        }
        m4.c cVar = this.f134h;
        cVar.q(cVar.f17423n, i6 + 0.99f);
    }

    public final void n(String str) {
        j jVar = this.f133e;
        if (jVar == null) {
            this.f138l.add(new s(this, str, 0));
            return;
        }
        f4.h hVarC = jVar.c(str);
        if (hVarC == null) {
            throw new IllegalArgumentException(android.support.v4.media.e.r("Cannot find marker with name ", str, "."));
        }
        m((int) (hVarC.f10332b + hVarC.f10333c));
    }

    public final void o(float f10) {
        j jVar = this.f133e;
        if (jVar == null) {
            this.f138l.add(new p(this, f10, 2));
            return;
        }
        float f11 = jVar.f94k;
        float f12 = jVar.f95l;
        PointF pointF = m4.e.f17428a;
        float fC = com.honeyspace.ui.common.parser.a.c(f12, f11, f10, f11);
        m4.c cVar = this.f134h;
        cVar.q(cVar.f17423n, fC);
    }

    public final void p(String str) {
        j jVar = this.f133e;
        ArrayList arrayList = this.f138l;
        if (jVar == null) {
            arrayList.add(new s(this, str, 2));
            return;
        }
        f4.h hVarC = jVar.c(str);
        if (hVarC == null) {
            throw new IllegalArgumentException(android.support.v4.media.e.r("Cannot find marker with name ", str, "."));
        }
        int i6 = (int) hVarC.f10332b;
        int i10 = ((int) hVarC.f10333c) + i6;
        if (this.f133e == null) {
            arrayList.add(new u(this, i6, i10));
        } else {
            this.f134h.q(i6, i10 + 0.99f);
        }
    }

    public final void q(int i6) {
        if (this.f133e == null) {
            this.f138l.add(new q(this, i6, 0));
        } else {
            m4.c cVar = this.f134h;
            cVar.q(i6, (int) cVar.f17424o);
        }
    }

    public final void r(String str) {
        j jVar = this.f133e;
        if (jVar == null) {
            this.f138l.add(new s(this, str, 1));
            return;
        }
        f4.h hVarC = jVar.c(str);
        if (hVarC == null) {
            throw new IllegalArgumentException(android.support.v4.media.e.r("Cannot find marker with name ", str, "."));
        }
        q((int) hVarC.f10332b);
    }

    public final void s(float f10) {
        j jVar = this.f133e;
        if (jVar == null) {
            this.f138l.add(new p(this, f10, 1));
            return;
        }
        float f11 = jVar.f94k;
        float f12 = jVar.f95l;
        PointF pointF = m4.e.f17428a;
        q((int) com.honeyspace.ui.common.parser.a.c(f12, f11, f10, f11));
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public final void scheduleDrawable(Drawable drawable, Runnable runnable, long j10) {
        Drawable.Callback callback = getCallback();
        if (callback == null) {
            return;
        }
        callback.scheduleDrawable(this, runnable, j10);
    }

    @Override // android.graphics.drawable.Drawable
    public final void setAlpha(int i6) {
        this.f146t = i6;
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public final void setColorFilter(ColorFilter colorFilter) {
        m4.b.b("Use addColorFilter instead.");
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean setVisible(boolean z2, boolean z3) {
        boolean z9 = !isVisible();
        boolean visible = super.setVisible(z2, z3);
        if (z2) {
            int i6 = this.M;
            if (i6 == 2) {
                i();
            } else if (i6 == 3) {
                k();
            }
        } else if (this.f134h.f17426q) {
            h();
            this.M = 3;
        } else if (!z9) {
            this.M = 1;
        }
        return visible;
    }

    @Override // android.graphics.drawable.Animatable
    public final void start() {
        Drawable.Callback callback = getCallback();
        if ((callback instanceof View) && ((View) callback).isInEditMode()) {
            return;
        }
        i();
    }

    @Override // android.graphics.drawable.Animatable
    public final void stop() {
        this.f138l.clear();
        m4.c cVar = this.f134h;
        cVar.k(true);
        cVar.g(cVar.f());
        if (isVisible()) {
            return;
        }
        this.M = 1;
    }

    public final void t(float f10) {
        j jVar = this.f133e;
        if (jVar == null) {
            this.f138l.add(new p(this, f10, 0));
            return;
        }
        float f11 = jVar.f94k;
        float f12 = jVar.f95l;
        PointF pointF = m4.e.f17428a;
        this.f134h.o(com.honeyspace.ui.common.parser.a.c(f12, f11, f10, f11));
        k9.a.w();
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public final void unscheduleDrawable(Drawable drawable, Runnable runnable) {
        Drawable.Callback callback = getCallback();
        if (callback == null) {
            return;
        }
        callback.unscheduleDrawable(this, runnable);
    }
}
