package c1;

import android.content.res.Resources;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.AnimationUtils;
import android.widget.ListView;
import java.util.WeakHashMap;
import y0.k0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class g implements View.OnTouchListener {

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static final int f3929x = ViewConfiguration.getTapTimeout();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final a f3930e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final AccelerateInterpolator f3931h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final View f3932i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public androidx.activity.e f3933j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final float[] f3934k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final float[] f3935l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f3936m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f3937n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final float[] f3938o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final float[] f3939p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final float[] f3940q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f3941r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f3942s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f3943t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public boolean f3944u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f3945v;
    public final ListView w;

    public g(ListView listView) {
        a aVar = new a();
        this.f3930e = aVar;
        this.f3931h = new AccelerateInterpolator();
        float[] fArr = {0.0f, 0.0f};
        this.f3934k = fArr;
        float[] fArr2 = {Float.MAX_VALUE, Float.MAX_VALUE};
        this.f3935l = fArr2;
        float[] fArr3 = {0.0f, 0.0f};
        this.f3938o = fArr3;
        float[] fArr4 = {0.0f, 0.0f};
        this.f3939p = fArr4;
        float[] fArr5 = {Float.MAX_VALUE, Float.MAX_VALUE};
        this.f3940q = fArr5;
        this.f3932i = listView;
        float f10 = Resources.getSystem().getDisplayMetrics().density;
        float f11 = ((int) ((1575.0f * f10) + 0.5f)) / 1000.0f;
        fArr5[0] = f11;
        fArr5[1] = f11;
        float f12 = ((int) ((f10 * 315.0f) + 0.5f)) / 1000.0f;
        fArr4[0] = f12;
        fArr4[1] = f12;
        this.f3936m = 1;
        fArr2[0] = Float.MAX_VALUE;
        fArr2[1] = Float.MAX_VALUE;
        fArr[0] = 0.2f;
        fArr[1] = 0.2f;
        fArr3[0] = 0.001f;
        fArr3[1] = 0.001f;
        this.f3937n = f3929x;
        aVar.f3920a = 500;
        aVar.f3921b = 500;
        this.w = listView;
    }

    public static float b(float f10, float f11, float f12) {
        if (f10 > f12) {
            return f12;
        }
        return f10 < f11 ? f11 : f10;
    }

    /* JADX WARN: Code duplicated, block: B:13:0x003c  */
    /* JADX WARN: Code duplicated, block: B:15:0x004b  */
    /* JADX WARN: Code duplicated, block: B:16:0x0051  */
    /* JADX WARN: Code duplicated, block: B:19:? A[RETURN, SYNTHETIC] */
    public final float a(float f10, float f11, int i6, float f12) {
        float fB;
        float interpolation;
        float fB2 = b(this.f3934k[i6] * f11, 0.0f, this.f3935l[i6]);
        float fC = c(f11 - f10, fB2) - c(f10, fB2);
        AccelerateInterpolator accelerateInterpolator = this.f3931h;
        if (fC >= 0.0f) {
            if (fC > 0.0f) {
                interpolation = accelerateInterpolator.getInterpolation(fC);
            } else {
                fB = 0.0f;
            }
            if (fB == 0.0f) {
                return 0.0f;
            }
            float f13 = this.f3938o[i6];
            float f14 = this.f3939p[i6];
            float f15 = this.f3940q[i6];
            float f16 = f13 * f12;
            return fB > 0.0f ? b(fB * f16, f14, f15) : -b((-fB) * f16, f14, f15);
        }
        interpolation = -accelerateInterpolator.getInterpolation(-fC);
        fB = b(interpolation, -1.0f, 1.0f);
        if (fB == 0.0f) {
            return 0.0f;
        }
        float f17 = this.f3938o[i6];
        float f18 = this.f3939p[i6];
        float f19 = this.f3940q[i6];
        float f110 = f17 * f12;
        if (fB > 0.0f) {
        }
    }

    public final float c(float f10, float f11) {
        if (f11 == 0.0f) {
            return 0.0f;
        }
        int i6 = this.f3936m;
        if (i6 != 0 && i6 != 1) {
            if (i6 == 2 && f10 < 0.0f) {
                return f10 / (-f11);
            }
            return 0.0f;
        }
        if (f10 >= f11) {
            return 0.0f;
        }
        if (f10 >= 0.0f) {
            return 1.0f - (f10 / f11);
        }
        return (this.f3944u && i6 == 1) ? 1.0f : 0.0f;
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0016  */
    public final boolean d(View view, MotionEvent motionEvent) {
        int i6;
        if (!this.f3945v) {
            return false;
        }
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked != 0) {
            if (actionMasked == 1) {
                e();
            } else if (actionMasked != 2) {
                if (actionMasked == 3) {
                    e();
                }
            }
            return false;
        }
        this.f3943t = true;
        this.f3941r = false;
        float x2 = motionEvent.getX();
        float width = view.getWidth();
        View view2 = this.f3932i;
        float fA = a(x2, width, 0, view2.getWidth());
        float fA2 = a(motionEvent.getY(), view.getHeight(), 1, view2.getHeight());
        a aVar = this.f3930e;
        aVar.f3922c = fA;
        aVar.f3923d = fA2;
        if (!this.f3944u && f()) {
            if (this.f3933j == null) {
                this.f3933j = new androidx.activity.e(8, this);
            }
            this.f3944u = true;
            this.f3942s = true;
            if (this.f3941r || (i6 = this.f3937n) <= 0) {
                this.f3933j.run();
            } else {
                androidx.activity.e eVar = this.f3933j;
                long j10 = i6;
                WeakHashMap weakHashMap = y0.f25901a;
                k0.n(view2, eVar, j10);
            }
            this.f3941r = true;
        }
        return false;
    }

    public final void e() {
        int i6 = 0;
        if (this.f3942s) {
            this.f3944u = false;
            return;
        }
        a aVar = this.f3930e;
        aVar.getClass();
        long jCurrentAnimationTimeMillis = AnimationUtils.currentAnimationTimeMillis();
        int i10 = (int) (jCurrentAnimationTimeMillis - aVar.f3924e);
        int i11 = aVar.f3921b;
        if (i10 > i11) {
            i6 = i11;
        } else if (i10 >= 0) {
            i6 = i10;
        }
        aVar.f3928i = i6;
        aVar.f3927h = aVar.a(jCurrentAnimationTimeMillis);
        aVar.f3926g = jCurrentAnimationTimeMillis;
    }

    /* JADX WARN: Code duplicated, block: B:19:0x004b  */
    public final boolean f() {
        boolean z2;
        a aVar = this.f3930e;
        float f10 = aVar.f3923d;
        int iAbs = (int) (f10 / Math.abs(f10));
        Math.abs(aVar.f3922c);
        if (iAbs == 0) {
            return false;
        }
        ListView listView = this.w;
        int count = listView.getCount();
        if (count == 0) {
            z2 = false;
        } else {
            int childCount = listView.getChildCount();
            int firstVisiblePosition = listView.getFirstVisiblePosition();
            int i6 = firstVisiblePosition + childCount;
            if (iAbs <= 0 ? iAbs >= 0 || (firstVisiblePosition <= 0 && listView.getChildAt(0).getTop() >= 0) : i6 >= count && listView.getChildAt(childCount - 1).getBottom() <= listView.getHeight()) {
                z2 = false;
            } else {
                z2 = true;
            }
        }
        return z2;
    }

    @Override // android.view.View.OnTouchListener
    public final /* bridge */ /* synthetic */ boolean onTouch(View view, MotionEvent motionEvent) {
        d(view, motionEvent);
        return false;
    }
}
