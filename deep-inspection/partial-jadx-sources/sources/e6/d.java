package e6;

import android.animation.ObjectAnimator;
import android.animation.TimeInterpolator;
import com.honeyspace.common.constants.ParserConstants;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f9227a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f9228b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final TimeInterpolator f9229c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f9230d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f9231e;

    public d(long j10) {
        this.f9227a = 0L;
        this.f9228b = 300L;
        this.f9229c = null;
        this.f9230d = 0;
        this.f9231e = 1;
        this.f9227a = j10;
        this.f9228b = 150L;
    }

    public final void a(ObjectAnimator objectAnimator) {
        objectAnimator.setStartDelay(this.f9227a);
        objectAnimator.setDuration(this.f9228b);
        objectAnimator.setInterpolator(b());
        objectAnimator.setRepeatCount(this.f9230d);
        objectAnimator.setRepeatMode(this.f9231e);
    }

    public final TimeInterpolator b() {
        TimeInterpolator timeInterpolator = this.f9229c;
        return timeInterpolator != null ? timeInterpolator : a.f9220b;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof d)) {
            return false;
        }
        d dVar = (d) obj;
        if (this.f9227a == dVar.f9227a && this.f9228b == dVar.f9228b && this.f9230d == dVar.f9230d && this.f9231e == dVar.f9231e) {
            return b().getClass().equals(dVar.b().getClass());
        }
        return false;
    }

    public final int hashCode() {
        long j10 = this.f9227a;
        long j11 = this.f9228b;
        return ((((b().getClass().hashCode() + (((((int) (j10 ^ (j10 >>> 32))) * 31) + ((int) ((j11 >>> 32) ^ j11))) * 31)) * 31) + this.f9230d) * 31) + this.f9231e;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder(ParserConstants.NEW_LINE);
        sb2.append(d.class.getName());
        sb2.append('{');
        sb2.append(Integer.toHexString(System.identityHashCode(this)));
        sb2.append(" delay: ");
        sb2.append(this.f9227a);
        sb2.append(" duration: ");
        sb2.append(this.f9228b);
        sb2.append(" interpolator: ");
        sb2.append(b().getClass());
        sb2.append(" repeatCount: ");
        sb2.append(this.f9230d);
        sb2.append(" repeatMode: ");
        return com.honeyspace.ui.common.parser.a.l(sb2, this.f9231e, "}\n");
    }

    public d(long j10, long j11, TimeInterpolator timeInterpolator) {
        this.f9227a = 0L;
        this.f9228b = 300L;
        this.f9229c = null;
        this.f9230d = 0;
        this.f9231e = 1;
        this.f9227a = j10;
        this.f9228b = j11;
        this.f9229c = timeInterpolator;
    }
}
