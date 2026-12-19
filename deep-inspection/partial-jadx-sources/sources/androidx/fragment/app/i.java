package androidx.fragment.app;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class i implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2121e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f2122h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f2123i;

    public /* synthetic */ i(int i6, Object obj, Object obj2) {
        this.f2121e = i6;
        this.f2123i = obj;
        this.f2122h = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f2121e;
        Object obj = this.f2122h;
        switch (i6) {
            case 0:
                j1.a(4, (ArrayList) obj);
                break;
            default:
                ((v1) obj).c();
                break;
        }
    }
}
