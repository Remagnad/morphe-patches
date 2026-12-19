package androidx.compose.ui.platform;

import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleEventObserver;
import androidx.lifecycle.LifecycleOwner;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineStart;

/* JADX INFO: loaded from: classes.dex */
public final class WindowRecomposer_androidKt$createLifecycleAwareViewTreeRecomposer$2 implements LifecycleEventObserver {
    @Override // androidx.lifecycle.LifecycleEventObserver
    public final void onStateChanged(LifecycleOwner lifecycleOwner, Lifecycle.Event event) {
        gi.k.m(lifecycleOwner, "lifecycleOwner");
        gi.k.m(event, "event");
        int i6 = o.f1457a[event.ordinal()];
        if (i6 == 1) {
            BuildersKt__Builders_commonKt.launch$default(null, null, CoroutineStart.UNDISPATCHED, new p(lifecycleOwner, this, null), 1, null);
        } else if (i6 != 2 && i6 != 3 && i6 == 4) {
            throw null;
        }
    }
}
