package r8;

import android.animation.ValueAnimator;
import com.honeyspace.sdk.HoneyScreen;

/* JADX INFO: loaded from: classes.dex */
public final class o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f21386a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f21387b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public HoneyScreen f21388c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public ValueAnimator f21389d;

    public o(boolean z2, boolean z3, HoneyScreen honeyScreen, ValueAnimator valueAnimator) {
        this.f21386a = z2;
        this.f21387b = z3;
        this.f21388c = honeyScreen;
        this.f21389d = valueAnimator;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof o)) {
            return false;
        }
        o oVar = (o) obj;
        return this.f21386a == oVar.f21386a && this.f21387b == oVar.f21387b && gi.k.d(this.f21388c, oVar.f21388c) && gi.k.d(this.f21389d, oVar.f21389d);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v0 */
    /* JADX WARN: Type inference failed for: r0v1, types: [int] */
    /* JADX WARN: Type inference failed for: r0v6 */
    /* JADX WARN: Type inference failed for: r1v1, types: [int] */
    /* JADX WARN: Type inference failed for: r1v3, types: [int] */
    /* JADX WARN: Type inference failed for: r1v8 */
    /* JADX WARN: Type inference failed for: r1v9 */
    public final int hashCode() {
        boolean z2 = this.f21386a;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int i6 = r10 * 31;
        boolean z3 = this.f21387b;
        int i10 = (i6 + (z3 ? 1 : z3)) * 31;
        HoneyScreen honeyScreen = this.f21388c;
        int iHashCode = (i10 + (honeyScreen == null ? 0 : honeyScreen.hashCode())) * 31;
        ValueAnimator valueAnimator = this.f21389d;
        return iHashCode + (valueAnimator != null ? valueAnimator.hashCode() : 0);
    }

    public final String toString() {
        return "ScreenAnimationInfo(canOpen=" + this.f21386a + ", isPositiveDirection=" + this.f21387b + ", animationScreen=" + this.f21388c + ", animator=" + this.f21389d + ")";
    }
}
