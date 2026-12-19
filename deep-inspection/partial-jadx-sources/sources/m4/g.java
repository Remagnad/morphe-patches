package m4;

import android.content.res.Resources;
import android.graphics.Matrix;
import android.graphics.Path;
import android.graphics.PathMeasure;
import java.io.Closeable;

/* JADX INFO: loaded from: classes.dex */
public abstract class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final f f17430a = new f(0);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final f f17431b = new f(1);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final f f17432c = new f(2);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final f f17433d = new f(3);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final float f17434e = (float) (Math.sqrt(2.0d) / 2.0d);

    public static void a(Path path, float f10, float f11, float f12) {
        PathMeasure pathMeasure = (PathMeasure) f17430a.get();
        Path path2 = (Path) f17431b.get();
        Path path3 = (Path) f17432c.get();
        pathMeasure.setPath(path, false);
        float length = pathMeasure.getLength();
        if (f10 == 1.0f && f11 == 0.0f) {
            k9.a.w();
            return;
        }
        if (length < 1.0f || Math.abs((f11 - f10) - 1.0f) < 0.01d) {
            k9.a.w();
            return;
        }
        float f13 = f10 * length;
        float f14 = f11 * length;
        float f15 = f12 * length;
        float fMin = Math.min(f13, f14) + f15;
        float fMax = Math.max(f13, f14) + f15;
        if (fMin >= length && fMax >= length) {
            fMin = e.c(fMin, length);
            fMax = e.c(fMax, length);
        }
        if (fMin < 0.0f) {
            fMin = e.c(fMin, length);
        }
        if (fMax < 0.0f) {
            fMax = e.c(fMax, length);
        }
        if (fMin == fMax) {
            path.reset();
            k9.a.w();
            return;
        }
        if (fMin >= fMax) {
            fMin -= length;
        }
        path2.reset();
        pathMeasure.getSegment(fMin, fMax, path2, true);
        if (fMax > length) {
            path3.reset();
            pathMeasure.getSegment(0.0f, fMax % length, path3, true);
            path2.addPath(path3);
        } else if (fMin < 0.0f) {
            path3.reset();
            pathMeasure.getSegment(fMin + length, length, path3, true);
            path2.addPath(path3);
        }
        path.set(path2);
        k9.a.w();
    }

    public static void b(Closeable closeable) {
        if (closeable != null) {
            try {
                closeable.close();
            } catch (RuntimeException e3) {
                throw e3;
            } catch (Exception unused) {
            }
        }
    }

    public static float c() {
        return Resources.getSystem().getDisplayMetrics().density;
    }

    public static float d(Matrix matrix) {
        float[] fArr = (float[]) f17433d.get();
        fArr[0] = 0.0f;
        fArr[1] = 0.0f;
        float f10 = f17434e;
        fArr[2] = f10;
        fArr[3] = f10;
        matrix.mapPoints(fArr);
        return (float) Math.hypot(fArr[2] - fArr[0], fArr[3] - fArr[1]);
    }
}
