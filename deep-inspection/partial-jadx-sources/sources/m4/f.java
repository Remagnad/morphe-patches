package m4;

import android.graphics.Path;
import android.graphics.PathMeasure;
import java.text.SimpleDateFormat;
import java.util.Locale;
import java.util.Random;

/* JADX INFO: loaded from: classes.dex */
public final class f extends ThreadLocal {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f17429a;

    @Override // java.lang.ThreadLocal
    public final Object initialValue() {
        int i6 = this.f17429a;
        switch (i6) {
            case 0:
                return new PathMeasure();
            case 1:
                switch (i6) {
                    case 1:
                        return new Path();
                    default:
                        return new Path();
                }
            case 2:
                switch (i6) {
                    case 1:
                        return new Path();
                    default:
                        return new Path();
                }
            case 3:
                return new float[4];
            case 4:
                return new Random();
            default:
                SimpleDateFormat simpleDateFormat = new SimpleDateFormat("EEE, dd MMM yyyy HH:mm:ss 'GMT'", Locale.US);
                simpleDateFormat.setLenient(false);
                simpleDateFormat.setTimeZone(on.c.f19558n);
                return simpleDateFormat;
        }
    }
}
