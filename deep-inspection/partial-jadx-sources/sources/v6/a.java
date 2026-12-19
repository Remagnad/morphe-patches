package v6;

import android.graphics.Paint;
import android.graphics.Path;
import com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseAnimationConfig;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final int[] f24220i = new int[3];

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final float[] f24221j = {0.0f, 0.5f, 1.0f};

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final int[] f24222k = new int[4];

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final float[] f24223l = {0.0f, 0.0f, 0.5f, 1.0f};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Paint f24224a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Paint f24225b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Paint f24226c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f24227d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f24228e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f24229f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final Path f24230g = new Path();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Paint f24231h;

    public a() {
        Paint paint = new Paint();
        this.f24231h = paint;
        this.f24224a = new Paint();
        a(TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR);
        paint.setColor(0);
        Paint paint2 = new Paint(4);
        this.f24225b = paint2;
        paint2.setStyle(Paint.Style.FILL);
        this.f24226c = new Paint(paint2);
    }

    public final void a(int i6) {
        this.f24227d = r0.a.j(i6, 68);
        this.f24228e = r0.a.j(i6, 20);
        this.f24229f = r0.a.j(i6, 0);
        this.f24224a.setColor(this.f24227d);
    }
}
