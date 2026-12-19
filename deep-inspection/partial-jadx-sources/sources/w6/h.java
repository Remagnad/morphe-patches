package w6;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Matrix;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Region;
import android.graphics.drawable.Drawable;
import android.os.Looper;
import android.util.AttributeSet;
import android.util.Log;
import java.util.BitSet;

/* JADX INFO: loaded from: classes.dex */
public class h extends Drawable implements v {
    public static final Paint C;
    public final RectF A;
    public final boolean B;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public g f24705e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final t[] f24706h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final t[] f24707i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final BitSet f24708j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f24709k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Matrix f24710l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final Path f24711m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final Path f24712n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final RectF f24713o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final RectF f24714p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final Region f24715q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final Region f24716r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public k f24717s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final Paint f24718t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final Paint f24719u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final v6.a f24720v;
    public final f w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final m f24721x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public PorterDuffColorFilter f24722y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public PorterDuffColorFilter f24723z;

    static {
        Paint paint = new Paint(1);
        C = paint;
        paint.setColor(-1);
        paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_OUT));
    }

    public h() {
        this(new k());
    }

    public final void b(RectF rectF, Path path) {
        m mVar = this.f24721x;
        g gVar = this.f24705e;
        mVar.a(gVar.f24684a, gVar.f24693j, rectF, this.w, path);
        if (this.f24705e.f24692i != 1.0f) {
            Matrix matrix = this.f24710l;
            matrix.reset();
            float f10 = this.f24705e.f24692i;
            matrix.setScale(f10, f10, rectF.width() / 2.0f, rectF.height() / 2.0f);
            path.transform(matrix);
        }
        path.computeBounds(this.A, true);
    }

    public final PorterDuffColorFilter c(ColorStateList colorStateList, PorterDuff.Mode mode, Paint paint, boolean z2) {
        int color;
        int iD;
        if (colorStateList == null || mode == null) {
            if (!z2 || (iD = d((color = paint.getColor()))) == color) {
                return null;
            }
            return new PorterDuffColorFilter(iD, PorterDuff.Mode.SRC_IN);
        }
        int colorForState = colorStateList.getColorForState(getState(), 0);
        if (z2) {
            colorForState = d(colorForState);
        }
        return new PorterDuffColorFilter(colorForState, mode);
    }

    public final int d(int i6) {
        g gVar = this.f24705e;
        float f10 = gVar.f24697n + gVar.f24698o + gVar.f24696m;
        o6.a aVar = gVar.f24685b;
        return aVar != null ? aVar.a(f10, i6) : i6;
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        boolean z2;
        Paint paint = this.f24718t;
        paint.setColorFilter(this.f24722y);
        int alpha = paint.getAlpha();
        int i6 = this.f24705e.f24695l;
        paint.setAlpha(((i6 + (i6 >>> 7)) * alpha) >>> 8);
        Paint paint2 = this.f24719u;
        paint2.setColorFilter(this.f24723z);
        paint2.setStrokeWidth(this.f24705e.f24694k);
        int alpha2 = paint2.getAlpha();
        int i10 = this.f24705e.f24695l;
        paint2.setAlpha(((i10 + (i10 >>> 7)) * alpha2) >>> 8);
        boolean z3 = this.f24709k;
        Path path = this.f24711m;
        if (z3) {
            Paint.Style style = this.f24705e.f24704u;
            float f10 = -((style == Paint.Style.FILL_AND_STROKE || style == Paint.Style.STROKE) && (paint2.getStrokeWidth() > 0.0f ? 1 : (paint2.getStrokeWidth() == 0.0f ? 0 : -1)) > 0 ? paint2.getStrokeWidth() / 2.0f : 0.0f);
            k kVar = this.f24705e.f24684a;
            kVar.getClass();
            w8.d dVar = new w8.d(kVar);
            c bVar = kVar.f24730e;
            if (!(bVar instanceof i)) {
                bVar = new b(f10, bVar);
            }
            dVar.f24830e = bVar;
            c bVar2 = kVar.f24731f;
            if (!(bVar2 instanceof i)) {
                bVar2 = new b(f10, bVar2);
            }
            dVar.f24831f = bVar2;
            c bVar3 = kVar.f24733h;
            if (!(bVar3 instanceof i)) {
                bVar3 = new b(f10, bVar3);
            }
            dVar.f24833h = bVar3;
            c bVar4 = kVar.f24732g;
            if (!(bVar4 instanceof i)) {
                bVar4 = new b(f10, bVar4);
            }
            dVar.f24832g = bVar4;
            k kVar2 = new k(dVar);
            this.f24717s = kVar2;
            float f11 = this.f24705e.f24693j;
            RectF rectF = this.f24714p;
            rectF.set(h());
            Paint.Style style2 = this.f24705e.f24704u;
            float strokeWidth = (style2 == Paint.Style.FILL_AND_STROKE || style2 == Paint.Style.STROKE) && (paint2.getStrokeWidth() > 0.0f ? 1 : (paint2.getStrokeWidth() == 0.0f ? 0 : -1)) > 0 ? paint2.getStrokeWidth() / 2.0f : 0.0f;
            rectF.inset(strokeWidth, strokeWidth);
            this.f24721x.a(kVar2, f11, rectF, null, this.f24712n);
            b(h(), path);
            this.f24709k = false;
        }
        g gVar = this.f24705e;
        int i11 = gVar.f24699p;
        if (i11 == 1 || gVar.f24700q <= 0) {
            z2 = false;
        } else if (i11 != 2) {
            if (!gVar.f24684a.d(h())) {
                path.isConvex();
            }
            z2 = false;
        } else {
            z2 = true;
        }
        if (z2) {
            canvas.save();
            g gVar2 = this.f24705e;
            int iSin = (int) (Math.sin(Math.toRadians(gVar2.f24702s)) * ((double) gVar2.f24701r));
            g gVar3 = this.f24705e;
            canvas.translate(iSin, (int) (Math.cos(Math.toRadians(gVar3.f24702s)) * ((double) gVar3.f24701r)));
            if (this.B) {
                RectF rectF2 = this.A;
                int iWidth = (int) (rectF2.width() - getBounds().width());
                int iHeight = (int) (rectF2.height() - getBounds().height());
                if (iWidth < 0 || iHeight < 0) {
                    throw new IllegalStateException("Invalid shadow bounds. Check that the treatments result in a valid path.");
                }
                Bitmap bitmapCreateBitmap = Bitmap.createBitmap((this.f24705e.f24700q * 2) + ((int) rectF2.width()) + iWidth, (this.f24705e.f24700q * 2) + ((int) rectF2.height()) + iHeight, Bitmap.Config.ARGB_8888);
                Canvas canvas2 = new Canvas(bitmapCreateBitmap);
                float f12 = (getBounds().left - this.f24705e.f24700q) - iWidth;
                float f13 = (getBounds().top - this.f24705e.f24700q) - iHeight;
                canvas2.translate(-f12, -f13);
                e(canvas2);
                canvas.drawBitmap(bitmapCreateBitmap, f12, f13, (Paint) null);
                bitmapCreateBitmap.recycle();
                canvas.restore();
            } else {
                e(canvas);
                canvas.restore();
            }
        }
        g gVar4 = this.f24705e;
        Paint.Style style3 = gVar4.f24704u;
        if (style3 == Paint.Style.FILL_AND_STROKE || style3 == Paint.Style.FILL) {
            f(canvas, paint, path, gVar4.f24684a, h());
        }
        Paint.Style style4 = this.f24705e.f24704u;
        if ((style4 == Paint.Style.FILL_AND_STROKE || style4 == Paint.Style.STROKE) && paint2.getStrokeWidth() > 0.0f) {
            g(canvas);
        }
        paint.setAlpha(alpha);
        paint2.setAlpha(alpha2);
    }

    public final void e(Canvas canvas) {
        if (this.f24708j.cardinality() > 0) {
            Log.w("h", "Compatibility shadow requested but can't be drawn for all operations in this shape.");
        }
        int i6 = this.f24705e.f24701r;
        Path path = this.f24711m;
        v6.a aVar = this.f24720v;
        if (i6 != 0) {
            canvas.drawPath(path, aVar.f24224a);
        }
        for (int i10 = 0; i10 < 4; i10++) {
            t tVar = this.f24706h[i10];
            int i11 = this.f24705e.f24700q;
            Matrix matrix = t.f24767b;
            tVar.a(matrix, aVar, i11, canvas);
            this.f24707i[i10].a(matrix, aVar, this.f24705e.f24700q, canvas);
        }
        if (this.B) {
            g gVar = this.f24705e;
            int iSin = (int) (Math.sin(Math.toRadians(gVar.f24702s)) * ((double) gVar.f24701r));
            g gVar2 = this.f24705e;
            int iCos = (int) (Math.cos(Math.toRadians(gVar2.f24702s)) * ((double) gVar2.f24701r));
            canvas.translate(-iSin, -iCos);
            canvas.drawPath(path, C);
            canvas.translate(iSin, iCos);
        }
    }

    public final void f(Canvas canvas, Paint paint, Path path, k kVar, RectF rectF) {
        if (!kVar.d(rectF)) {
            canvas.drawPath(path, paint);
        } else {
            float fA = kVar.f24731f.a(rectF) * this.f24705e.f24693j;
            canvas.drawRoundRect(rectF, fA, fA, paint);
        }
    }

    public void g(Canvas canvas) {
        Paint paint = this.f24719u;
        Path path = this.f24712n;
        k kVar = this.f24717s;
        RectF rectF = this.f24714p;
        rectF.set(h());
        Paint.Style style = this.f24705e.f24704u;
        float strokeWidth = (style == Paint.Style.FILL_AND_STROKE || style == Paint.Style.STROKE) && (paint.getStrokeWidth() > 0.0f ? 1 : (paint.getStrokeWidth() == 0.0f ? 0 : -1)) > 0 ? paint.getStrokeWidth() / 2.0f : 0.0f;
        rectF.inset(strokeWidth, strokeWidth);
        f(canvas, paint, path, kVar, rectF);
    }

    @Override // android.graphics.drawable.Drawable
    public int getAlpha() {
        return this.f24705e.f24695l;
    }

    @Override // android.graphics.drawable.Drawable
    public final Drawable.ConstantState getConstantState() {
        return this.f24705e;
    }

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return -3;
    }

    @Override // android.graphics.drawable.Drawable
    public void getOutline(Outline outline) {
        g gVar = this.f24705e;
        if (gVar.f24699p == 2) {
            return;
        }
        if (gVar.f24684a.d(h())) {
            outline.setRoundRect(getBounds(), this.f24705e.f24684a.f24730e.a(h()) * this.f24705e.f24693j);
            return;
        }
        RectF rectFH = h();
        Path path = this.f24711m;
        b(rectFH, path);
        path.isConvex();
        try {
            outline.setConvexPath(path);
        } catch (IllegalArgumentException unused) {
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean getPadding(Rect rect) {
        Rect rect2 = this.f24705e.f24691h;
        if (rect2 == null) {
            return super.getPadding(rect);
        }
        rect.set(rect2);
        return true;
    }

    @Override // android.graphics.drawable.Drawable
    public final Region getTransparentRegion() {
        Rect bounds = getBounds();
        Region region = this.f24715q;
        region.set(bounds);
        RectF rectFH = h();
        Path path = this.f24711m;
        b(rectFH, path);
        Region region2 = this.f24716r;
        region2.setPath(path, region);
        region.op(region2, Region.Op.DIFFERENCE);
        return region;
    }

    public final RectF h() {
        RectF rectF = this.f24713o;
        rectF.set(getBounds());
        return rectF;
    }

    public final void i(Context context) {
        this.f24705e.f24685b = new o6.a(context);
        n();
    }

    @Override // android.graphics.drawable.Drawable
    public final void invalidateSelf() {
        this.f24709k = true;
        super.invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public boolean isStateful() {
        ColorStateList colorStateList;
        ColorStateList colorStateList2;
        ColorStateList colorStateList3;
        ColorStateList colorStateList4;
        return super.isStateful() || ((colorStateList = this.f24705e.f24689f) != null && colorStateList.isStateful()) || (((colorStateList2 = this.f24705e.f24688e) != null && colorStateList2.isStateful()) || (((colorStateList3 = this.f24705e.f24687d) != null && colorStateList3.isStateful()) || ((colorStateList4 = this.f24705e.f24686c) != null && colorStateList4.isStateful())));
    }

    public final void j(float f10) {
        g gVar = this.f24705e;
        if (gVar.f24697n != f10) {
            gVar.f24697n = f10;
            n();
        }
    }

    public final void k(ColorStateList colorStateList) {
        g gVar = this.f24705e;
        if (gVar.f24686c != colorStateList) {
            gVar.f24686c = colorStateList;
            onStateChange(getState());
        }
    }

    public final boolean l(int[] iArr) {
        boolean z2;
        Paint paint;
        int color;
        int colorForState;
        Paint paint2;
        int color2;
        int colorForState2;
        if (this.f24705e.f24686c == null || color2 == (colorForState2 = this.f24705e.f24686c.getColorForState(iArr, (color2 = (paint2 = this.f24718t).getColor())))) {
            z2 = false;
        } else {
            paint2.setColor(colorForState2);
            z2 = true;
        }
        if (this.f24705e.f24687d == null || color == (colorForState = this.f24705e.f24687d.getColorForState(iArr, (color = (paint = this.f24719u).getColor())))) {
            return z2;
        }
        paint.setColor(colorForState);
        return true;
    }

    public final boolean m() {
        PorterDuffColorFilter porterDuffColorFilter = this.f24722y;
        PorterDuffColorFilter porterDuffColorFilter2 = this.f24723z;
        g gVar = this.f24705e;
        this.f24722y = c(gVar.f24689f, gVar.f24690g, this.f24718t, true);
        g gVar2 = this.f24705e;
        this.f24723z = c(gVar2.f24688e, gVar2.f24690g, this.f24719u, false);
        g gVar3 = this.f24705e;
        if (gVar3.f24703t) {
            this.f24720v.a(gVar3.f24689f.getColorForState(getState(), 0));
        }
        return (x0.c.a(porterDuffColorFilter, this.f24722y) && x0.c.a(porterDuffColorFilter2, this.f24723z)) ? false : true;
    }

    @Override // android.graphics.drawable.Drawable
    public final Drawable mutate() {
        this.f24705e = new g(this.f24705e);
        return this;
    }

    public final void n() {
        g gVar = this.f24705e;
        float f10 = gVar.f24697n + gVar.f24698o;
        gVar.f24700q = (int) Math.ceil(0.75f * f10);
        this.f24705e.f24701r = (int) Math.ceil(f10 * 0.25f);
        m();
        super.invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public final void onBoundsChange(Rect rect) {
        this.f24709k = true;
        super.onBoundsChange(rect);
    }

    @Override // android.graphics.drawable.Drawable, r6.l
    public boolean onStateChange(int[] iArr) {
        boolean z2 = l(iArr) || m();
        if (z2) {
            invalidateSelf();
        }
        return z2;
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i6) {
        g gVar = this.f24705e;
        if (gVar.f24695l != i6) {
            gVar.f24695l = i6;
            super.invalidateSelf();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
        this.f24705e.getClass();
        super.invalidateSelf();
    }

    @Override // w6.v
    public final void setShapeAppearanceModel(k kVar) {
        this.f24705e.f24684a = kVar;
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public final void setTint(int i6) {
        setTintList(ColorStateList.valueOf(i6));
    }

    @Override // android.graphics.drawable.Drawable
    public void setTintList(ColorStateList colorStateList) {
        this.f24705e.f24689f = colorStateList;
        m();
        super.invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public void setTintMode(PorterDuff.Mode mode) {
        g gVar = this.f24705e;
        if (gVar.f24690g != mode) {
            gVar.f24690g = mode;
            m();
            super.invalidateSelf();
        }
    }

    public h(Context context, AttributeSet attributeSet, int i6, int i10) {
        this(k.b(context, attributeSet, i6, i10).a());
    }

    public h(k kVar) {
        this(new g(kVar));
    }

    public h(g gVar) {
        m mVar;
        this.f24706h = new t[4];
        this.f24707i = new t[4];
        this.f24708j = new BitSet(8);
        this.f24710l = new Matrix();
        this.f24711m = new Path();
        this.f24712n = new Path();
        this.f24713o = new RectF();
        this.f24714p = new RectF();
        this.f24715q = new Region();
        this.f24716r = new Region();
        Paint paint = new Paint(1);
        this.f24718t = paint;
        Paint paint2 = new Paint(1);
        this.f24719u = paint2;
        this.f24720v = new v6.a();
        if (Looper.getMainLooper().getThread() == Thread.currentThread()) {
            mVar = l.f24738a;
        } else {
            mVar = new m();
        }
        this.f24721x = mVar;
        this.A = new RectF();
        this.B = true;
        this.f24705e = gVar;
        paint2.setStyle(Paint.Style.STROKE);
        paint.setStyle(Paint.Style.FILL);
        m();
        l(getState());
        this.w = new f(0, this);
    }
}
