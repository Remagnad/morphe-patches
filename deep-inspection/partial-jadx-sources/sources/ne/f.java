package ne;

import android.content.Context;
import android.content.res.Resources;
import android.util.Log;
import android.util.TypedValue;
import android.view.ViewConfiguration;
import android.view.animation.AnimationUtils;
import androidx.dynamicanimation.animation.q;
import androidx.dynamicanimation.animation.r;
import com.android.systemui.shared.launcher.SemPerfManagerCompat;
import com.sec.android.app.launcher.R;
import java.lang.reflect.Array;
import xd.z;

/* JADX INFO: loaded from: classes2.dex */
public final class f {
    public static final float[] A;
    public static final float B;
    public static final float[][] C;
    public static final float[][] D;
    public static final float[] E;
    public static final float[] F;
    public static final boolean G;
    public static final boolean H;
    public static final e I;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final float f18186z = (float) (Math.log(0.78d) / Math.log(0.9d));

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f18187a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f18188b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f18189c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f18190d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f18191e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public float f18192f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f18193g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f18194h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f18195i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f18196j;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f18198l;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final float f18201o;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final int f18205s;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final Context f18207u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public q f18208v;
    public boolean w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public boolean f18209x;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final float f18199m = ViewConfiguration.getScrollFriction();

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f18200n = 0;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f18202p = 0;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public long f18203q = 0;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public long f18204r = 0;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f18206t = false;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public Runnable f18210y = null;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f18197k = true;

    static {
        float f10;
        float f11;
        float f12;
        float f13;
        float f14;
        float f15;
        float f16;
        float f17;
        float f18;
        float f19;
        float f20;
        int i6 = 2;
        float[] fArr = {0.35f, 0.26f};
        A = fArr;
        B = fArr[1];
        Class cls = Float.TYPE;
        float[][] fArr2 = (float[][]) Array.newInstance((Class<?>) cls, 2, 101);
        C = fArr2;
        float[][] fArr3 = (float[][]) Array.newInstance((Class<?>) cls, 2, 101);
        D = fArr3;
        E = fArr2[1];
        F = fArr3[1];
        G = true;
        H = true;
        int i10 = 0;
        I = new e(0);
        int i11 = 0;
        while (i11 < i6) {
            float f21 = A[i11];
            float f22 = 0.5f;
            float f23 = f21 * 0.5f;
            float f24 = 1.0f - ((1.0f - f21) * 1.0f);
            float f25 = 0.0f;
            int i12 = i10;
            float f26 = 0.0f;
            while (i12 < 100) {
                float f27 = i12 / 100.0f;
                float f28 = 1.0f;
                while (true) {
                    f10 = 2.0f;
                    f11 = ((f28 - f25) / 2.0f) + f25;
                    f12 = 3.0f;
                    f13 = 1.0f - f11;
                    f14 = f11 * 3.0f * f13;
                    f15 = f11 * f11 * f11;
                    float f29 = (((f11 * f24) + (f13 * f23)) * f14) + f15;
                    f16 = f24;
                    if (Math.abs(f29 - f27) < 1.0E-5d) {
                        break;
                    }
                    if (f29 > f27) {
                        f28 = f11;
                    } else {
                        f25 = f11;
                    }
                    f24 = f16;
                    f22 = 0.5f;
                }
                C[i11][i12] = (((f13 * f22) + f11) * f14) + f15;
                float f30 = 1.0f;
                while (true) {
                    f17 = ((f30 - f26) / f10) + f26;
                    f18 = 1.0f - f17;
                    f19 = f17 * f12 * f18;
                    f20 = f17 * f17 * f17;
                    float f31 = (((f18 * f22) + f17) * f19) + f20;
                    if (Math.abs(f31 - f27) < 1.0E-5d) {
                        break;
                    }
                    if (f31 > f27) {
                        f30 = f17;
                    } else {
                        f26 = f17;
                    }
                    f22 = 0.5f;
                    f10 = 2.0f;
                    f12 = 3.0f;
                }
                D[i11][i12] = (((f17 * f16) + (f18 * f23)) * f19) + f20;
                i12++;
                f24 = f16;
                f22 = 0.5f;
            }
            float[] fArr4 = C[i11];
            D[i11][100] = 1.0f;
            fArr4[100] = 1.0f;
            i11++;
            i6 = 2;
            i10 = 0;
        }
    }

    public f(Context context) {
        this.f18201o = context.getResources().getDisplayMetrics().density * 160.0f * 386.0878f * 0.84f;
        if (G) {
            this.f18205s = ViewConfiguration.get(context).getScaledMaximumFlingVelocity();
        }
        this.f18207u = context;
    }

    public final void a(int i6, int i10, int i11) {
        float fAbs = Math.abs((i11 - i6) / (i10 - i6));
        int i12 = (int) (fAbs * 100.0f);
        if (i12 < 100) {
            float f10 = i12 / 100.0f;
            int i13 = i12 + 1;
            float[] fArr = F;
            float f11 = fArr[i12];
            this.f18194h = (int) (this.f18194h * com.honeyspace.ui.common.parser.a.c(fArr[i13], f11, (fAbs - f10) / ((i13 / 100.0f) - f10), f11));
        }
    }

    public final boolean b() {
        int i6 = this.f18200n;
        if (i6 == 0) {
            int i10 = this.f18194h;
            if (i10 >= this.f18195i) {
                return false;
            }
            int i11 = this.f18189c;
            this.f18187a = i11;
            this.f18188b = i11;
            int i12 = (int) this.f18191e;
            this.f18190d = i12;
            this.f18192f = i12 > 0 ? -2000.0f : 2000.0f;
            this.f18193g += (long) i10;
            f();
        } else {
            if (i6 == 1) {
                return false;
            }
            if (i6 == 2) {
                this.f18193g += (long) this.f18194h;
                g(this.f18189c, this.f18187a);
            }
        }
        h();
        return true;
    }

    public final void c() {
        q qVar = this.f18208v;
        if (qVar != null && qVar.f1930f) {
            qVar.c();
        }
        if (this.f18206t) {
            SemPerfManagerCompat.onSmoothScrollEvent(false);
            this.f18206t = false;
        }
        this.f18188b = this.f18189c;
        this.f18197k = true;
    }

    public final void d(int i6, int i10, int i11, int i12, int i13, Runnable runnable) {
        double dE;
        double dExp;
        int i14 = i11;
        int i15 = i12;
        this.f18198l = i13;
        this.f18197k = false;
        this.f18190d = i10;
        float f10 = i10;
        this.f18191e = f10;
        this.f18195i = 0;
        this.f18194h = 0;
        this.f18193g = AnimationUtils.currentAnimationTimeMillis() - 0;
        this.f18187a = i6;
        this.f18188b = i6;
        if (i6 > i15 || i6 < i14) {
            if (i6 > i14 && i6 < i15) {
                Log.e("OverScroller", "startAfterEdge called from a valid position");
                this.f18197k = true;
                return;
            }
            boolean z2 = i6 > i15;
            int i16 = z2 ? i15 : i14;
            int i17 = i6 - i16;
            if (!(i17 * i10 >= 0)) {
                if (e(i10) <= Math.abs(i17)) {
                    g(i6, i16);
                    return;
                }
                if (!z2) {
                    i14 = i6;
                }
                if (z2) {
                    i15 = i6;
                }
                d(i6, i10, i14, i15, this.f18198l, new z(2));
                return;
            }
            if (i10 != 0) {
                i17 = i10;
            }
            float f11 = i17 > 0 ? -2000.0f : 2000.0f;
            this.f18192f = f11;
            float fSqrt = (float) Math.sqrt((((double) ((((f10 * f10) / 2.0f) / Math.abs(f11)) + Math.abs(i16 - i6))) * 2.0d) / ((double) Math.abs(this.f18192f)));
            this.f18193g -= (long) ((int) ((fSqrt - ((-i10) / f11)) * 1000.0f));
            this.f18187a = i16;
            this.f18188b = i16;
            this.f18190d = (int) ((-this.f18192f) * fSqrt);
            f();
            return;
        }
        this.f18200n = 0;
        if (i10 != 0) {
            double dLog = Math.log((B * Math.abs(i10)) / (this.f18199m * this.f18201o));
            double d3 = ((double) f18186z) - 1.0d;
            boolean z3 = G;
            if (z3) {
                int iAbs = (int) ((Math.abs(i10) / this.f18205s) * 100.0f);
                if (iAbs > 100) {
                    iAbs = 100;
                }
                dExp = Math.exp(dLog / d3) * ((double) com.honeyspace.ui.common.parser.a.c(1.0f, E[iAbs], 2.7f, 1.45f)) * 1000.0d;
            } else {
                dExp = Math.exp(dLog / d3) * 1000.0d;
            }
            int i18 = (int) dExp;
            this.f18195i = i18;
            this.f18194h = i18;
            dE = e(i10);
            if (z3 && !this.f18206t && (i10 >= 800 || i10 <= -800)) {
                SemPerfManagerCompat.onSmoothScrollEvent(true);
                this.f18206t = true;
            }
        } else {
            dE = 0.0d;
        }
        int iSignum = (int) (dE * 0.6000000238418579d * ((double) Math.signum(f10)));
        this.f18196j = iSignum;
        int i19 = i6 + iSignum;
        this.f18189c = i19;
        if (i19 < i14) {
            a(this.f18187a, i19, i14);
            this.f18189c = i14;
        }
        int i20 = this.f18189c;
        if (i20 > i15) {
            a(this.f18187a, i20, i15);
            this.f18189c = i15;
        }
        if (H) {
            this.f18202p = 0;
        }
        if (this.w) {
            q qVar = this.f18208v;
            if (qVar != null && qVar.f1930f) {
                qVar.c();
            }
            this.f18200n = 3;
            this.f18208v = new q(this, I);
            TypedValue typedValue = new TypedValue();
            TypedValue typedValue2 = new TypedValue();
            Resources resources = this.f18207u.getResources();
            resources.getValue(R.dimen.horizontal_recents_spring_stiffness, typedValue, true);
            resources.getValue(R.dimen.horizontal_recents_spring_damping_ratio, typedValue2, true);
            r rVar = new r(this.f18189c);
            rVar.b(typedValue.getFloat());
            if (this.f18209x) {
                rVar.a(1.0f);
            } else {
                rVar.a(typedValue2.getFloat());
            }
            q qVar2 = this.f18208v;
            qVar2.f1943s = rVar;
            qVar2.f1925a = f10;
            qVar2.a(new d(0, this));
            this.f18208v.i();
            this.f18210y = runnable;
        }
    }

    public final double e(int i6) {
        double dC;
        double dExp;
        float fAbs = B * Math.abs(i6);
        float f10 = this.f18199m;
        float f11 = this.f18201o;
        double dLog = Math.log(fAbs / (f10 * f11));
        double d3 = f18186z;
        double d5 = d3 - 1.0d;
        if (G) {
            int iAbs = (int) ((Math.abs(i6) / this.f18205s) * 100.0f);
            if (iAbs > 100) {
                iAbs = 100;
            }
            dC = ((double) com.honeyspace.ui.common.parser.a.c(1.0f, E[iAbs], 3.0f, 1.25f)) * ((double) f10) * ((double) f11);
            dExp = Math.exp((d3 / d5) * dLog);
        } else {
            dC = f10 * f11;
            dExp = Math.exp((d3 / d5) * dLog);
        }
        return dExp * dC;
    }

    public final void f() {
        int i6 = this.f18190d;
        float f10 = i6 * i6;
        float fAbs = f10 / (Math.abs(this.f18192f) * 2.0f);
        float fSignum = Math.signum(this.f18190d);
        int i10 = this.f18198l;
        if (fAbs > i10) {
            this.f18192f = ((-fSignum) * f10) / (i10 * 2.0f);
            fAbs = i10;
        }
        this.f18198l = (int) fAbs;
        this.f18200n = 2;
        int i11 = this.f18187a;
        int i12 = this.f18190d;
        if (i12 <= 0) {
            fAbs = -fAbs;
        }
        this.f18189c = i11 + ((int) fAbs);
        this.f18194h = -((int) ((i12 * 1000.0f) / this.f18192f));
        if (H) {
            this.f18202p = 0;
        }
    }

    public final void g(int i6, int i10) {
        this.f18197k = false;
        this.f18200n = 1;
        this.f18187a = i6;
        this.f18188b = i6;
        this.f18189c = i10;
        int i11 = i6 - i10;
        this.f18192f = i11 > 0 ? -2000.0f : 2000.0f;
        this.f18190d = -i11;
        this.f18198l = Math.abs(i11);
        int iSqrt = (int) (Math.sqrt((((double) i11) * (-2.0d)) / ((double) this.f18192f)) * 1000.0d);
        this.f18194h = iSqrt;
        if (this.w) {
            this.f18194h = iSqrt / 3;
        }
    }

    public final boolean h() {
        float fC;
        float f10;
        double d3;
        double d5;
        if (this.f18200n == 3) {
            return this.f18197k;
        }
        long jCurrentAnimationTimeMillis = AnimationUtils.currentAnimationTimeMillis() - this.f18193g;
        if (H && this.f18200n == 0) {
            int i6 = this.f18202p;
            if (i6 > 0) {
                jCurrentAnimationTimeMillis = (this.f18203q + jCurrentAnimationTimeMillis) / 2;
            }
            if (i6 > 30) {
                long j10 = this.f18203q;
                long j11 = jCurrentAnimationTimeMillis - j10;
                long j12 = this.f18204r;
                if (j11 > j12 + 1) {
                    jCurrentAnimationTimeMillis = j10 + j12 + 1;
                } else if (j11 < j12 - 1) {
                    jCurrentAnimationTimeMillis = (j10 + j12) - 1;
                }
            }
            if (jCurrentAnimationTimeMillis < 0) {
                jCurrentAnimationTimeMillis = 0;
            }
            this.f18204r = jCurrentAnimationTimeMillis - this.f18203q;
            this.f18203q = jCurrentAnimationTimeMillis;
            this.f18202p = i6 + 1;
        }
        if (jCurrentAnimationTimeMillis == 0) {
            return this.f18194h > 0;
        }
        int i10 = this.f18194h;
        if (jCurrentAnimationTimeMillis > i10) {
            return false;
        }
        int i11 = this.f18200n;
        if (i11 != 0) {
            if (i11 == 1) {
                float f11 = jCurrentAnimationTimeMillis / i10;
                float f12 = f11 * f11;
                float fSignum = Math.signum(this.f18190d);
                int i12 = this.f18198l;
                d3 = ((3.0f * f12) - ((2.0f * f11) * f12)) * i12 * fSignum;
                this.f18191e = ((-f11) + f12) * fSignum * i12 * 6.0f;
            } else if (i11 != 2) {
                d5 = 0.0d;
            } else {
                float f13 = jCurrentAnimationTimeMillis / 1000.0f;
                int i13 = this.f18190d;
                float f14 = this.f18192f;
                this.f18191e = (f14 * f13) + i13;
                d5 = (((f14 * f13) * f13) / 2.0f) + (i13 * f13);
            }
            this.f18188b = this.f18187a + ((int) Math.round(d5));
            return true;
        }
        int i14 = this.f18195i;
        float f15 = jCurrentAnimationTimeMillis / i14;
        int i15 = (int) (f15 * 100.0f);
        if (i15 < 100) {
            float f16 = i15 / 100.0f;
            int i16 = i15 + 1;
            float[] fArr = E;
            float f17 = fArr[i15];
            f10 = (fArr[i16] - f17) / ((i16 / 100.0f) - f16);
            fC = com.honeyspace.ui.common.parser.a.c(f15, f16, f10, f17);
        } else {
            fC = 1.0f;
            f10 = 0.0f;
        }
        int i17 = this.f18196j;
        d3 = fC * i17;
        this.f18191e = ((f10 * i17) / i14) * 1000.0f;
        d5 = d3;
        this.f18188b = this.f18187a + ((int) Math.round(d5));
        return true;
    }
}
