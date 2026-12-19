package p3;

import android.graphics.Paint;
import android.graphics.drawable.Drawable;
import com.samsung.android.sdk.cover.ScoverState;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Paint f19604a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Paint f19605b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public float f19606c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Drawable f19607d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f19608e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int[] f19609f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public float f19610g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public float f19611h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public float f19612i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f19613j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f19614k;

    public e() {
        Paint paint = new Paint();
        this.f19604a = paint;
        Paint paint2 = new Paint();
        this.f19605b = paint2;
        this.f19606c = 0.0f;
        this.f19608e = 0.0f;
        this.f19610g = 1.0f;
        this.f19613j = ScoverState.TYPE_NFC_SMART_COVER;
        paint.setStrokeCap(Paint.Cap.SQUARE);
        paint.setAntiAlias(true);
        paint.setStyle(Paint.Style.FILL);
        paint2.setStrokeCap(Paint.Cap.SQUARE);
        paint2.setAntiAlias(true);
        paint2.setStyle(Paint.Style.FILL);
    }
}
