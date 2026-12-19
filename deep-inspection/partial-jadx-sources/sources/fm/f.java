package fm;

import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends Drawable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Paint f11265a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Path f11266b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final float f11267c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Bitmap f11268d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final RectF f11269e;

    public f(Bitmap bitmap, float f10) {
        Paint paint = new Paint(1);
        this.f11265a = paint;
        this.f11266b = new Path();
        this.f11269e = new RectF();
        this.f11268d = bitmap;
        Shader.TileMode tileMode = Shader.TileMode.CLAMP;
        paint.setShader(new BitmapShader(bitmap, tileMode, tileMode));
        this.f11267c = f10;
    }

    @Override // android.graphics.drawable.Drawable
    public final void draw(Canvas canvas) {
        float intrinsicWidth = getIntrinsicWidth();
        float f10 = this.f11267c;
        float fMax = Math.max((intrinsicWidth * f10) / canvas.getWidth(), (f10 * getIntrinsicHeight()) / canvas.getHeight());
        Path path = this.f11266b;
        path.rewind();
        path.addRoundRect(this.f11269e, fMax, fMax, Path.Direction.CW);
        canvas.drawPath(path, this.f11265a);
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicHeight() {
        return this.f11268d.getHeight();
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicWidth() {
        return this.f11268d.getWidth();
    }

    @Override // android.graphics.drawable.Drawable
    public final int getOpacity() {
        return -3;
    }

    @Override // android.graphics.drawable.Drawable
    public final void onBoundsChange(Rect rect) {
        super.onBoundsChange(rect);
        RectF rectF = this.f11269e;
        rectF.left = rect.left;
        rectF.top = rect.top;
        rectF.right = rect.right;
        rectF.bottom = rect.bottom;
    }

    @Override // android.graphics.drawable.Drawable
    public final void setAlpha(int i6) {
        this.f11265a.setAlpha(i6);
    }

    @Override // android.graphics.drawable.Drawable
    public final void setColorFilter(ColorFilter colorFilter) {
        this.f11265a.setColorFilter(colorFilter);
    }
}
