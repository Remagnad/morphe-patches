package androidx.activity;

import android.window.OnBackInvokedCallback;
import android.window.OnBackInvokedDispatcher;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleOwner;
import java.util.ArrayDeque;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Runnable f662a;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public OnBackInvokedDispatcher f666e;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayDeque f663b = new ArrayDeque();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f667f = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final l f664c = new l(0, this);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final OnBackInvokedCallback f665d = n.a(new b(2, this));

    public p(Runnable runnable) {
        this.f662a = runnable;
    }

    public final void a(LifecycleOwner lifecycleOwner, k kVar) {
        Lifecycle lifecycle = lifecycleOwner.getLifecycle();
        if (lifecycle.getCurrentState() == Lifecycle.State.DESTROYED) {
            return;
        }
        kVar.f654b.add(new OnBackPressedDispatcher$LifecycleOnBackPressedCancellable(this, lifecycle, kVar));
        c();
        kVar.f655c = this.f664c;
    }

    public final void b() {
        Iterator itDescendingIterator = this.f663b.descendingIterator();
        while (itDescendingIterator.hasNext()) {
            k kVar = (k) itDescendingIterator.next();
            if (kVar.f653a) {
                kVar.a();
                return;
            }
        }
        Runnable runnable = this.f662a;
        if (runnable != null) {
            runnable.run();
        }
    }

    public final void c() {
        boolean z2;
        Iterator itDescendingIterator = this.f663b.descendingIterator();
        while (true) {
            if (!itDescendingIterator.hasNext()) {
                z2 = false;
                break;
            } else if (((k) itDescendingIterator.next()).f653a) {
                z2 = true;
                break;
            }
        }
        OnBackInvokedDispatcher onBackInvokedDispatcher = this.f666e;
        if (onBackInvokedDispatcher != null) {
            OnBackInvokedCallback onBackInvokedCallback = this.f665d;
            if (z2 && !this.f667f) {
                n.b(onBackInvokedDispatcher, 0, onBackInvokedCallback);
                this.f667f = true;
            } else {
                if (z2 || !this.f667f) {
                    return;
                }
                n.c(onBackInvokedDispatcher, onBackInvokedCallback);
                this.f667f = false;
            }
        }
    }
}
