package c6;

import android.content.Context;
import android.view.animation.AnimationUtils;
import android.view.animation.Interpolator;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f4106a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f4107b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object f4108c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Object f4109d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Object f4110e;

    public a() {
        this.f4108c = "com.google.android.googlequicksearchbox";
        this.f4106a = 6;
        this.f4110e = null;
        this.f4109d = "";
        this.f4107b = false;
    }

    public final boolean a() {
        boolean z2 = false;
        if (c()) {
            return false;
        }
        int i6 = this.f4106a;
        Object obj = this.f4109d;
        Object obj2 = this.f4108c;
        if (i6 == 0) {
            ne.f fVar = (ne.f) obj2;
            if ((fVar.f18200n == 3 || ((ne.f) obj).f18200n == 3) && !c()) {
                z2 = true;
            }
            if (z2) {
                return true;
            }
            long jCurrentAnimationTimeMillis = AnimationUtils.currentAnimationTimeMillis() - fVar.f18193g;
            int i10 = fVar.f18194h;
            if (jCurrentAnimationTimeMillis < i10) {
                float interpolation = ((Interpolator) this.f4110e).getInterpolation(jCurrentAnimationTimeMillis / i10);
                if (fVar.f18200n != 3) {
                    int i11 = fVar.f18187a;
                    fVar.f18188b = Math.round((fVar.f18189c - i11) * interpolation) + i11;
                }
                ne.f fVar2 = (ne.f) obj;
                if (fVar2.f18200n != 3) {
                    int i12 = fVar2.f18187a;
                    fVar2.f18188b = Math.round(interpolation * (fVar2.f18189c - i12)) + i12;
                }
            } else {
                fVar.c();
                ((ne.f) obj).c();
            }
        } else if (i6 == 1) {
            ne.f fVar3 = (ne.f) obj2;
            if (!fVar3.f18197k && !fVar3.h() && !fVar3.b()) {
                fVar3.c();
            }
            ne.f fVar4 = (ne.f) obj;
            if (!fVar4.f18197k && !fVar4.h() && !fVar4.b()) {
                fVar4.c();
            }
        }
        return true;
    }

    public final void b(int i6, int i10, int i11, int i12, int i13, int i14, Runnable runnable) {
        int i15;
        int i16;
        boolean z2 = this.f4107b;
        Object obj = this.f4109d;
        Object obj2 = this.f4108c;
        if (z2 && !c()) {
            float f10 = ((ne.f) obj2).f18191e;
            float f11 = ((ne.f) obj).f18191e;
            i15 = i11;
            float f12 = i15;
            if (Math.signum(f12) == Math.signum(f10)) {
                i16 = i12;
                float f13 = i16;
                if (Math.signum(f13) == Math.signum(f11)) {
                    i15 = (int) (f12 + f10);
                    i16 = (int) (f13 + f11);
                }
            }
            this.f4106a = 1;
            ((ne.f) obj2).d(i6, i15, 0, i13, 0, runnable);
            ((ne.f) obj).d(i10, i16, 0, i14, 0, runnable);
        }
        i15 = i11;
        i16 = i12;
        this.f4106a = 1;
        ((ne.f) obj2).d(i6, i15, 0, i13, 0, runnable);
        ((ne.f) obj).d(i10, i16, 0, i14, 0, runnable);
    }

    public final boolean c() {
        return ((ne.f) this.f4108c).f18197k && ((ne.f) this.f4109d).f18197k;
    }

    public a(int i6) {
        this.f4108c = "com.google.android.googlequicksearchbox";
        this.f4106a = 7;
        this.f4110e = null;
        this.f4107b = true;
        this.f4109d = "";
    }

    public a(Context context) {
        this.f4110e = je.b.f15505h;
        this.f4107b = true;
        this.f4108c = new ne.f(context);
        this.f4109d = new ne.f(context);
    }
}
