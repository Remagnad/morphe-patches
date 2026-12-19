package androidx.compose.ui.platform;

import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleEventObserver;
import androidx.lifecycle.LifecycleOwner;
import com.honeyspace.common.log.SALoggingUtils;

/* JADX INFO: loaded from: classes.dex */
final class WrappedComposition implements LifecycleEventObserver {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f1447e;

    @Override // androidx.lifecycle.LifecycleEventObserver
    public final void onStateChanged(LifecycleOwner lifecycleOwner, Lifecycle.Event event) {
        gi.k.m(lifecycleOwner, SALoggingUtils.SA_SOURCE);
        gi.k.m(event, "event");
        if (event == Lifecycle.Event.ON_DESTROY) {
            if (this.f1447e) {
                throw null;
            }
            this.f1447e = true;
            throw null;
        }
        if (event != Lifecycle.Event.ON_CREATE || this.f1447e) {
            return;
        }
        gi.k.m(null, "content");
        throw null;
    }
}
