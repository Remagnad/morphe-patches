package h3;

import android.os.Bundle;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleEventObserver;
import androidx.lifecycle.LifecycleOwner;
import androidx.savedstate.Recreator;
import gi.k;
import java.util.Map;
import m.g;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final f f12648a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final d f12649b = new d();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f12650c;

    public e(f fVar) {
        this.f12648a = fVar;
    }

    public final void a() {
        f fVar = this.f12648a;
        Lifecycle lifecycle = fVar.getLifecycle();
        k.l(lifecycle, "owner.lifecycle");
        if (!(lifecycle.getCurrentState() == Lifecycle.State.INITIALIZED)) {
            throw new IllegalStateException("Restarter must be created only during owner's initialization stage".toString());
        }
        lifecycle.addObserver(new Recreator(fVar));
        final d dVar = this.f12649b;
        dVar.getClass();
        if (!(!dVar.f12643b)) {
            throw new IllegalStateException("SavedStateRegistry was already attached.".toString());
        }
        lifecycle.addObserver(new LifecycleEventObserver() { // from class: h3.a
            @Override // androidx.lifecycle.LifecycleEventObserver
            public final void onStateChanged(LifecycleOwner lifecycleOwner, Lifecycle.Event event) {
                d dVar2 = dVar;
                k.m(dVar2, "this$0");
                k.m(lifecycleOwner, "<anonymous parameter 0>");
                k.m(event, "event");
                if (event == Lifecycle.Event.ON_START) {
                    dVar2.f12647f = true;
                } else if (event == Lifecycle.Event.ON_STOP) {
                    dVar2.f12647f = false;
                }
            }
        });
        dVar.f12643b = true;
        this.f12650c = true;
    }

    public final void b(Bundle bundle) {
        if (!this.f12650c) {
            a();
        }
        Lifecycle lifecycle = this.f12648a.getLifecycle();
        k.l(lifecycle, "owner.lifecycle");
        if (!(!lifecycle.getCurrentState().isAtLeast(Lifecycle.State.STARTED))) {
            throw new IllegalStateException(("performRestore cannot be called when owner is " + lifecycle.getCurrentState()).toString());
        }
        d dVar = this.f12649b;
        if (!dVar.f12643b) {
            throw new IllegalStateException("You must call performAttach() before calling performRestore(Bundle).".toString());
        }
        if (!(!dVar.f12645d)) {
            throw new IllegalStateException("SavedStateRegistry was already restored.".toString());
        }
        dVar.f12644c = bundle != null ? bundle.getBundle("androidx.lifecycle.BundlableSavedStateRegistry.key") : null;
        dVar.f12645d = true;
    }

    public final void c(Bundle bundle) {
        k.m(bundle, "outBundle");
        d dVar = this.f12649b;
        dVar.getClass();
        Bundle bundle2 = new Bundle();
        Bundle bundle3 = dVar.f12644c;
        if (bundle3 != null) {
            bundle2.putAll(bundle3);
        }
        g gVar = dVar.f12642a;
        gVar.getClass();
        m.d dVar2 = new m.d(gVar);
        gVar.f17391i.put(dVar2, Boolean.FALSE);
        while (dVar2.hasNext()) {
            Map.Entry entry = (Map.Entry) dVar2.next();
            bundle2.putBundle((String) entry.getKey(), ((c) entry.getValue()).saveState());
        }
        if (bundle2.isEmpty()) {
            return;
        }
        bundle.putBundle("androidx.lifecycle.BundlableSavedStateRegistry.key", bundle2);
    }
}
