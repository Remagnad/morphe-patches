package g6;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.text.TextPaint;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.sec.android.app.launcher.R;
import java.lang.ref.WeakReference;
import java.text.NumberFormat;
import java.util.WeakHashMap;
import r6.l;
import r6.m;
import t6.e;
import w6.h;
import y0.l0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class a extends Drawable implements l {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final WeakReference f11596e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final h f11597h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final m f11598i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Rect f11599j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final c f11600k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public float f11601l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public float f11602m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f11603n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public float f11604o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public float f11605p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public float f11606q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public WeakReference f11607r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public WeakReference f11608s;

    public a(Context context) {
        e eVar;
        Context context2;
        WeakReference weakReference = new WeakReference(context);
        this.f11596e = weakReference;
        tm.a.k(context, tm.a.f23333r, "Theme.MaterialComponents");
        this.f11599j = new Rect();
        h hVar = new h();
        this.f11597h = hVar;
        m mVar = new m(this);
        this.f11598i = mVar;
        TextPaint textPaint = mVar.f21306a;
        textPaint.setTextAlign(Paint.Align.CENTER);
        Context context3 = (Context) weakReference.get();
        if (context3 != null && mVar.f21311f != (eVar = new e(context3, 2132018020)) && (context2 = (Context) weakReference.get()) != null) {
            mVar.b(eVar, context2);
            g();
        }
        c cVar = new c(context);
        this.f11600k = cVar;
        b bVar = cVar.f11627b;
        this.f11603n = ((int) Math.pow(10.0d, ((double) bVar.f11614l) - 1.0d)) - 1;
        mVar.f21309d = true;
        g();
        invalidateSelf();
        mVar.f21309d = true;
        g();
        invalidateSelf();
        textPaint.setAlpha(getAlpha());
        invalidateSelf();
        ColorStateList colorStateListValueOf = ColorStateList.valueOf(bVar.f11610h.intValue());
        if (hVar.f24705e.f24686c != colorStateListValueOf) {
            hVar.k(colorStateListValueOf);
            invalidateSelf();
        }
        textPaint.setColor(bVar.f11611i.intValue());
        invalidateSelf();
        WeakReference weakReference2 = this.f11607r;
        if (weakReference2 != null && weakReference2.get() != null) {
            View view = (View) this.f11607r.get();
            WeakReference weakReference3 = this.f11608s;
            f(view, weakReference3 != null ? (FrameLayout) weakReference3.get() : null);
        }
        g();
        setVisible(bVar.f11620r.booleanValue(), false);
    }

    @Override // r6.l
    public final void a() {
        invalidateSelf();
    }

    public final String b() {
        int iD = d();
        int i6 = this.f11603n;
        c cVar = this.f11600k;
        if (iD <= i6) {
            return NumberFormat.getInstance(cVar.f11627b.f11615m).format(d());
        }
        Context context = (Context) this.f11596e.get();
        return context == null ? "" : String.format(cVar.f11627b.f11615m, context.getString(R.string.mtrl_exceed_max_badge_number_suffix), Integer.valueOf(this.f11603n), "+");
    }

    public final FrameLayout c() {
        WeakReference weakReference = this.f11608s;
        if (weakReference != null) {
            return (FrameLayout) weakReference.get();
        }
        return null;
    }

    public final int d() {
        if (e()) {
            return this.f11600k.f11627b.f11613k;
        }
        return 0;
    }

    @Override // android.graphics.drawable.Drawable
    public final void draw(Canvas canvas) {
        if (getBounds().isEmpty() || getAlpha() == 0 || !isVisible()) {
            return;
        }
        this.f11597h.draw(canvas);
        if (e()) {
            Rect rect = new Rect();
            String strB = b();
            m mVar = this.f11598i;
            mVar.f21306a.getTextBounds(strB, 0, strB.length(), rect);
            canvas.drawText(strB, this.f11601l, this.f11602m + (rect.height() / 2), mVar.f21306a);
        }
    }

    public final boolean e() {
        return this.f11600k.f11627b.f11613k != -1;
    }

    public final void f(View view, FrameLayout frameLayout) {
        this.f11607r = new WeakReference(view);
        this.f11608s = new WeakReference(frameLayout);
        ViewGroup viewGroup = (ViewGroup) view.getParent();
        viewGroup.setClipChildren(false);
        viewGroup.setClipToPadding(false);
        g();
        invalidateSelf();
    }

    public final void g() {
        Context context = (Context) this.f11596e.get();
        WeakReference weakReference = this.f11607r;
        View view = weakReference != null ? (View) weakReference.get() : null;
        if (context == null || view == null) {
            return;
        }
        Rect rect = new Rect();
        Rect rect2 = this.f11599j;
        rect.set(rect2);
        Rect rect3 = new Rect();
        view.getDrawingRect(rect3);
        WeakReference weakReference2 = this.f11608s;
        ViewGroup viewGroup = weakReference2 != null ? (ViewGroup) weakReference2.get() : null;
        if (viewGroup != null) {
            viewGroup.offsetDescendantRectToMyCoords(view, rect3);
        }
        boolean zE = e();
        c cVar = this.f11600k;
        int iIntValue = cVar.f11627b.f11625x.intValue() + (zE ? cVar.f11627b.f11624v.intValue() : cVar.f11627b.f11622t.intValue());
        b bVar = cVar.f11627b;
        int iIntValue2 = bVar.f11619q.intValue();
        if (iIntValue2 == 8388691 || iIntValue2 == 8388693) {
            this.f11602m = rect3.bottom - iIntValue;
        } else {
            this.f11602m = rect3.top + iIntValue;
        }
        int iD = d();
        float f10 = cVar.f11629d;
        if (iD <= 9) {
            if (!e()) {
                f10 = cVar.f11628c;
            }
            this.f11604o = f10;
            this.f11606q = f10;
            this.f11605p = f10;
        } else {
            this.f11604o = f10;
            this.f11606q = f10;
            this.f11605p = (this.f11598i.a(b()) / 2.0f) + cVar.f11630e;
        }
        int dimensionPixelSize = context.getResources().getDimensionPixelSize(e() ? R.dimen.mtrl_badge_text_horizontal_edge_offset : R.dimen.mtrl_badge_horizontal_edge_offset);
        int iIntValue3 = bVar.w.intValue() + (e() ? bVar.f11623u.intValue() : bVar.f11621s.intValue());
        int iIntValue4 = bVar.f11619q.intValue();
        if (iIntValue4 == 8388659 || iIntValue4 == 8388691) {
            WeakHashMap weakHashMap = y0.f25901a;
            this.f11601l = l0.d(view) == 0 ? (rect3.left - this.f11605p) + dimensionPixelSize + iIntValue3 : ((rect3.right + this.f11605p) - dimensionPixelSize) - iIntValue3;
        } else {
            WeakHashMap weakHashMap2 = y0.f25901a;
            this.f11601l = l0.d(view) == 0 ? ((rect3.right + this.f11605p) - dimensionPixelSize) - iIntValue3 : (rect3.left - this.f11605p) + dimensionPixelSize + iIntValue3;
        }
        float f11 = this.f11601l;
        float f12 = this.f11602m;
        float f13 = this.f11605p;
        float f14 = this.f11606q;
        rect2.set((int) (f11 - f13), (int) (f12 - f14), (int) (f11 + f13), (int) (f12 + f14));
        float f15 = this.f11604o;
        h hVar = this.f11597h;
        hVar.setShapeAppearanceModel(hVar.f24705e.f24684a.e(f15));
        if (rect.equals(rect2)) {
            return;
        }
        hVar.setBounds(rect2);
    }

    @Override // android.graphics.drawable.Drawable
    public final int getAlpha() {
        return this.f11600k.f11627b.f11612j;
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicHeight() {
        return this.f11599j.height();
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicWidth() {
        return this.f11599j.width();
    }

    @Override // android.graphics.drawable.Drawable
    public final int getOpacity() {
        return -3;
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean isStateful() {
        return false;
    }

    @Override // android.graphics.drawable.Drawable, r6.l
    public final boolean onStateChange(int[] iArr) {
        return super.onStateChange(iArr);
    }

    @Override // android.graphics.drawable.Drawable
    public final void setAlpha(int i6) {
        c cVar = this.f11600k;
        cVar.f11626a.f11612j = i6;
        cVar.f11627b.f11612j = i6;
        this.f11598i.f21306a.setAlpha(getAlpha());
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public final void setColorFilter(ColorFilter colorFilter) {
    }
}
