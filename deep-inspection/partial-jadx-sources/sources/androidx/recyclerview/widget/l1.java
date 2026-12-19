package androidx.recyclerview.widget;

import android.database.Observable;

/* JADX INFO: loaded from: classes.dex */
public final class l1 extends Observable {
    public final boolean a() {
        return !((Observable) this).mObservers.isEmpty();
    }

    public final void b() {
        for (int size = ((Observable) this).mObservers.size() - 1; size >= 0; size--) {
            ((m1) ((Observable) this).mObservers.get(size)).a();
        }
    }

    public final void c(int i6, int i10) {
        for (int size = ((Observable) this).mObservers.size() - 1; size >= 0; size--) {
            ((m1) ((Observable) this).mObservers.get(size)).d(i6, i10);
        }
    }

    public final void d(int i6, int i10, Object obj) {
        for (int size = ((Observable) this).mObservers.size() - 1; size >= 0; size--) {
            ((m1) ((Observable) this).mObservers.get(size)).b(i6, i10, obj);
        }
    }

    public final void e(int i6, int i10) {
        for (int size = ((Observable) this).mObservers.size() - 1; size >= 0; size--) {
            ((m1) ((Observable) this).mObservers.get(size)).c(i6, i10);
        }
    }

    public final void f(int i6, int i10) {
        for (int size = ((Observable) this).mObservers.size() - 1; size >= 0; size--) {
            ((m1) ((Observable) this).mObservers.get(size)).e(i6, i10);
        }
    }

    public final void g() {
        for (int size = ((Observable) this).mObservers.size() - 1; size >= 0; size--) {
            ((m1) ((Observable) this).mObservers.get(size)).f();
        }
    }
}
