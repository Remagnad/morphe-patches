package androidx.fragment.app;

/* JADX INFO: loaded from: classes.dex */
public final class u implements n.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Fragment f2205a;

    public u(Fragment fragment) {
        this.f2205a = fragment;
    }

    @Override // n.a
    public final Object apply(Object obj) {
        Fragment fragment = this.f2205a;
        Object obj2 = fragment.mHost;
        return obj2 instanceof androidx.activity.result.i ? ((androidx.activity.result.i) obj2).getActivityResultRegistry() : fragment.requireActivity().getActivityResultRegistry();
    }
}
