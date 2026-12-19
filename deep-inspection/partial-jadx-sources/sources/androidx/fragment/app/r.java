package androidx.fragment.app;

/* JADX INFO: loaded from: classes.dex */
public final class r implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2191e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Fragment f2192h;

    public /* synthetic */ r(Fragment fragment, int i6) {
        this.f2191e = i6;
        this.f2192h = fragment;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f2191e;
        Fragment fragment = this.f2192h;
        switch (i6) {
            case 0:
                fragment.startPostponedEnterTransition();
                break;
            default:
                fragment.callStartTransitionListener(false);
                break;
        }
    }
}
