package androidx.activity;

import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleEventObserver;
import androidx.lifecycle.LifecycleOwner;
import java.util.ArrayDeque;

/* JADX INFO: loaded from: classes.dex */
class OnBackPressedDispatcher$LifecycleOnBackPressedCancellable implements LifecycleEventObserver, a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Lifecycle f636e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final k f637h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public o f638i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ p f639j;

    public OnBackPressedDispatcher$LifecycleOnBackPressedCancellable(p pVar, Lifecycle lifecycle, k kVar) {
        this.f639j = pVar;
        this.f636e = lifecycle;
        this.f637h = kVar;
        lifecycle.addObserver(this);
    }

    @Override // androidx.activity.a
    public final void cancel() {
        this.f636e.removeObserver(this);
        this.f637h.f654b.remove(this);
        o oVar = this.f638i;
        if (oVar != null) {
            oVar.cancel();
            this.f638i = null;
        }
    }

    @Override // androidx.lifecycle.LifecycleEventObserver
    public final void onStateChanged(LifecycleOwner lifecycleOwner, Lifecycle.Event event) {
        if (event == Lifecycle.Event.ON_START) {
            p pVar = this.f639j;
            ArrayDeque arrayDeque = pVar.f663b;
            k kVar = this.f637h;
            arrayDeque.add(kVar);
            o oVar = new o(pVar, kVar);
            kVar.f654b.add(oVar);
            pVar.c();
            kVar.f655c = pVar.f664c;
            this.f638i = oVar;
            return;
        }
        if (event != Lifecycle.Event.ON_STOP) {
            if (event == Lifecycle.Event.ON_DESTROY) {
                cancel();
            }
        } else {
            o oVar2 = this.f638i;
            if (oVar2 != null) {
                oVar2.cancel();
            }
        }
    }
}
