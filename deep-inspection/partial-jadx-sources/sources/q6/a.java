package q6;

import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import androidx.appcompat.widget.f3;
import w6.m;

/* JADX INFO: loaded from: classes.dex */
public final class a extends Drawable {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Paint f20625b;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public float f20631h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f20632i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f20633j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f20634k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f20635l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f20636m;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public w6.k f20638o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public ColorStateList f20639p;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final m f20624a = w6.l.f24738a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Path f20626c = new Path();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Rect f20627d = new Rect();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final RectF f20628e = new RectF();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final RectF f20629f = new RectF();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final f3 f20630g = new f3(this);

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f20637n = true;

    public a(w6.k kVar) {
        this.f20638o = kVar;
        Paint paint = new Paint(1);
        this.f20625b = paint;
        paint.setStyle(Paint.Style.STROKE);
    }

    @Override // android.graphics.drawable.Drawable
    public final void draw(Canvas canvas) {
        boolean z2 = this.f20637n;
        Paint paint = this.f20625b;
        Rect rect = this.f20627d;
        if (z2) {
            copyBounds(rect);
            float fHeight = this.f20631h / rect.height();
            paint.setShader(new LinearGradient(0.0f, rect.top, 0.0f, rect.bottom, new int[]{r0.a.h(this.f20632i, this.f20636m), r0.a.h(this.f20633j, this.f20636m), r0.a.h(r0.a.j(this.f20633j, 0), this.f20636m), r0.a.h(r0.a.j(this.f20635l, 0), this.f20636m), r0.a.h(this.f20635l, this.f20636m), r0.a.h(this.f20634k, this.f20636m)}, new float[]{0.0f, fHeight, 0.5f, 0.5f, 1.0f - fHeight, 1.0f}, Shader.TileMode.CLAMP));
            this.f20637n = false;
        }
        float strokeWidth = paint.getStrokeWidth() / 2.0f;
        copyBounds(rect);
        RectF rectF = this.f20628e;
        rectF.set(rect);
        w6.c cVar = this.f20638o.f24730e;
        RectF rectF2 = this.f20629f;
        rectF2.set(getBounds());
        float fMin = Math.min(cVar.a(rectF2), rectF.width() / 2.0f);
        w6.k kVar = this.f20638o;
        rectF2.set(getBounds());
        if (kVar.d(rectF2)) {
            rectF.inset(strokeWidth, strokeWidth);
            canvas.drawRoundRect(rectF, fMin, fMin, paint);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final Drawable.ConstantState getConstantState() {
        return this.f20630g;
    }

    @Override // android.graphics.drawable.Drawable
    public final int getOpacity() {
        return this.f20631h > 0.0f ? -3 : -2;
    }

    @Override // android.graphics.drawable.Drawable
    public final void getOutline(Outline outline) {
        w6.k kVar = this.f20638o;
        RectF rectF = this.f20629f;
        rectF.set(getBounds());
        if (kVar.d(rectF)) {
            w6.c cVar = this.f20638o.f24730e;
            rectF.set(getBounds());
            outline.setRoundRect(getBounds(), cVar.a(rectF));
            return;
        }
        Rect rect = this.f20627d;
        copyBounds(rect);
        RectF rectF2 = this.f20628e;
        rectF2.set(rect);
        w6.k kVar2 = this.f20638o;
        Path path = this.f20626c;
        this.f20624a.a(kVar2, 1.0f, rectF2, null, path);
        if (path.isConvex()) {
            outline.setConvexPath(path);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean getPadding(Rect rect) {
        w6.k kVar = this.f20638o;
        RectF rectF = this.f20629f;
        rectF.set(getBounds());
        if (!kVar.d(rectF)) {
            return true;
        }
        int iRound = Math.round(this.f20631h);
        rect.set(iRound, iRound, iRound, iRound);
        return true;
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean isStateful() {
        ColorStateList colorStateList = this.f20639p;
        return (colorStateList != null && colorStateList.isStateful()) || super.isStateful();
    }

    @Override // android.graphics.drawable.Drawable
    public final void onBoundsChange(Rect rect) {
        this.f20637n = true;
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean onStateChange(int[] iArr) {
        int colorForState;
        ColorStateList colorStateList = this.f20639p;
        if (colorStateList != null && (colorForState = colorStateList.getColorForState(iArr, this.f20636m)) != this.f20636m) {
            this.f20637n = true;
            this.f20636m = colorForState;
        }
        if (this.f20637n) {
            invalidateSelf();
        }
        return this.f20637n;
    }

    @Override // android.graphics.drawable.Drawable
    public final void setAlpha(int i6) {
        this.f20625b.setAlpha(i6);
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public final void setColorFilter(ColorFilter colorFilter) {
        this.f20625b.setColorFilter(colorFilter);
        invalidateSelf();
    }
}
