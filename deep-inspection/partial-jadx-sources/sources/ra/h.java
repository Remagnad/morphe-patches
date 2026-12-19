package ra;

import android.animation.ValueAnimator;
import com.honeyspace.sdk.HoneyState;

/* JADX INFO: loaded from: classes2.dex */
public final class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HoneyState f21502a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public HoneyState f21503b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ValueAnimator f21504c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f21505d;

    public h(HoneyState honeyState, HoneyState honeyState2, ValueAnimator valueAnimator) {
        gi.k.m(honeyState, "fromState");
        gi.k.m(honeyState2, "toState");
        this.f21502a = honeyState;
        this.f21503b = honeyState2;
        this.f21504c = valueAnimator;
        this.f21505d = false;
    }

    public final ValueAnimator a() {
        return this.f21504c;
    }

    public final void b() {
        this.f21505d = true;
    }

    public final void c(HoneyState honeyState) {
        gi.k.m(honeyState, "<set-?>");
        this.f21503b = honeyState;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof h)) {
            return false;
        }
        h hVar = (h) obj;
        return gi.k.d(this.f21502a, hVar.f21502a) && gi.k.d(this.f21503b, hVar.f21503b) && gi.k.d(this.f21504c, hVar.f21504c) && this.f21505d == hVar.f21505d;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v7, types: [int] */
    /* JADX WARN: Type inference failed for: r2v2, types: [int] */
    /* JADX WARN: Type inference failed for: r2v3 */
    /* JADX WARN: Type inference failed for: r2v4 */
    public final int hashCode() {
        int iHashCode = (this.f21504c.hashCode() + ((this.f21503b.hashCode() + (this.f21502a.hashCode() * 31)) * 31)) * 31;
        boolean z2 = this.f21505d;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        return iHashCode + r10;
    }

    public final String toString() {
        return "StateChangeInfo(fromState=" + this.f21502a + ", toState=" + this.f21503b + ", animator=" + this.f21504c + ", reversed=" + this.f21505d + ")";
    }
}
