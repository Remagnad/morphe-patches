package r3;

import android.graphics.Matrix;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.util.Property;
import android.widget.ImageView;

/* JADX INFO: loaded from: classes.dex */
public final class b extends Property {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f21106a = 1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f21107b;

    public b() {
        super(Matrix.class, "imageMatrixProperty");
        this.f21107b = new Matrix();
    }

    @Override // android.util.Property
    public final Object get(Object obj) {
        int i6 = this.f21106a;
        Object obj2 = this.f21107b;
        switch (i6) {
            case 0:
                Rect rect = (Rect) obj2;
                ((Drawable) obj).copyBounds(rect);
                return new PointF(rect.left, rect.top);
            default:
                Matrix matrix = (Matrix) obj2;
                matrix.set(((ImageView) obj).getImageMatrix());
                return matrix;
        }
    }

    @Override // android.util.Property
    public final void set(Object obj, Object obj2) {
        switch (this.f21106a) {
            case 0:
                Drawable drawable = (Drawable) obj;
                PointF pointF = (PointF) obj2;
                Rect rect = (Rect) this.f21107b;
                drawable.copyBounds(rect);
                rect.offsetTo(Math.round(pointF.x), Math.round(pointF.y));
                drawable.setBounds(rect);
                break;
            default:
                ((ImageView) obj).setImageMatrix((Matrix) obj2);
                break;
        }
    }

    public b(int i6) {
        super(PointF.class, "boundsOrigin");
        this.f21107b = new Rect();
    }
}
