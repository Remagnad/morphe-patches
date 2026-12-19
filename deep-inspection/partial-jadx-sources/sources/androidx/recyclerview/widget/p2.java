package androidx.recyclerview.widget;

/* JADX INFO: loaded from: classes.dex */
public final class p2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f3363a = -1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f3364b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f3365c = 0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f3366d = 1;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f3367e = 0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f3368f = false;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f3369g = false;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f3370h = false;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f3371i = false;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f3372j = false;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f3373k = false;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f3374l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f3375m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f3376n;

    public final void a(int i6) {
        if ((this.f3366d & i6) != 0) {
            return;
        }
        throw new IllegalStateException("Layout state should be one of " + Integer.toBinaryString(i6) + " but it is " + Integer.toBinaryString(this.f3366d));
    }

    public final int b() {
        return this.f3369g ? this.f3364b - this.f3365c : this.f3367e;
    }

    public final String toString() {
        return "State{mTargetPosition=" + this.f3363a + ", mData=null, mItemCount=" + this.f3367e + ", mIsMeasuring=" + this.f3371i + ", mPreviousLayoutItemCount=" + this.f3364b + ", mDeletedInvisibleItemCountSincePreviousLayout=" + this.f3365c + ", mStructureChanged=" + this.f3368f + ", mInPreLayout=" + this.f3369g + ", mRunSimpleAnimations=" + this.f3372j + ", mRunPredictiveAnimations=" + this.f3373k + '}';
    }
}
