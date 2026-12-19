package androidx.recyclerview.widget;

import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class e implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ List f3183e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ List f3184h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f3185i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Runnable f3186j = null;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ g f3187k;

    public e(g gVar, List list, List list2, int i6) {
        this.f3187k = gVar;
        this.f3183e = list;
        this.f3184h = list2;
        this.f3185i = i6;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.f3187k.f3229c.execute(new android.support.v4.media.j(5, this, k9.a.g(new d(this))));
    }
}
