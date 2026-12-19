package androidx.fragment.app;

import android.view.View;
import java.util.ArrayList;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class p1 implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2182e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ArrayList f2183h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ArrayList f2184i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ ArrayList f2185j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ ArrayList f2186k;

    public p1(int i6, ArrayList arrayList, ArrayList arrayList2, ArrayList arrayList3, ArrayList arrayList4) {
        this.f2182e = i6;
        this.f2183h = arrayList;
        this.f2184i = arrayList2;
        this.f2185j = arrayList3;
        this.f2186k = arrayList4;
    }

    @Override // java.lang.Runnable
    public final void run() {
        for (int i6 = 0; i6 < this.f2182e; i6++) {
            View view = (View) this.f2183h.get(i6);
            String str = (String) this.f2184i.get(i6);
            WeakHashMap weakHashMap = y0.y0.f25901a;
            y0.q0.v(view, str);
            y0.q0.v((View) this.f2185j.get(i6), (String) this.f2186k.get(i6));
        }
    }
}
