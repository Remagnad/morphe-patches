package y0;

import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleEventObserver;

/* JADX INFO: loaded from: classes.dex */
public final class n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Lifecycle f25874a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public LifecycleEventObserver f25875b;

    public n(Lifecycle lifecycle, LifecycleEventObserver lifecycleEventObserver) {
        this.f25874a = lifecycle;
        this.f25875b = lifecycleEventObserver;
        lifecycle.addObserver(lifecycleEventObserver);
    }
}
