package xb;

import android.animation.ValueAnimator;
import com.honeyspace.sdk.HoneyState;

/* JADX INFO: loaded from: classes2.dex */
public final class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HoneyState f25326a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public HoneyState f25327b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ValueAnimator f25328c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f25329d;

    public h(HoneyState honeyState, HoneyState honeyState2, ValueAnimator valueAnimator) {
        gi.k.m(honeyState, "fromState");
        gi.k.m(honeyState2, "toState");
        this.f25326a = honeyState;
        this.f25327b = honeyState2;
        this.f25328c = valueAnimator;
        this.f25329d = false;
    }

    public final ValueAnimator a() {
        return this.f25328c;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof h)) {
            return false;
        }
        h hVar = (h) obj;
        return gi.k.d(this.f25326a, hVar.f25326a) && gi.k.d(this.f25327b, hVar.f25327b) && gi.k.d(this.f25328c, hVar.f25328c) && this.f25329d == hVar.f25329d;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v7, types: [int] */
    /* JADX WARN: Type inference failed for: r2v2, types: [int] */
    /* JADX WARN: Type inference failed for: r2v3 */
    /* JADX WARN: Type inference failed for: r2v4 */
    public final int hashCode() {
        int iHashCode = (this.f25328c.hashCode() + ((this.f25327b.hashCode() + (this.f25326a.hashCode() * 31)) * 31)) * 31;
        boolean z2 = this.f25329d;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        return iHashCode + r10;
    }

    public final String toString() {
        return "StateChangeInfo(fromState=" + this.f25326a + ", toState=" + this.f25327b + ", animator=" + this.f25328c + ", reversed=" + this.f25329d + ")";
    }
}
