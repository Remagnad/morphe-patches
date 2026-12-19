package androidx.activity;

import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes.dex */
public abstract class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f653a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final CopyOnWriteArrayList f654b = new CopyOnWriteArrayList();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public x0.a f655c;

    public k(boolean z2) {
        this.f653a = z2;
    }

    public abstract void a();

    public final void b(boolean z2) {
        this.f653a = z2;
        x0.a aVar = this.f655c;
        if (aVar != null) {
            aVar.accept(Boolean.valueOf(z2));
        }
    }
}
