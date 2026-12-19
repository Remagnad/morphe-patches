package androidx.recyclerview.widget;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class a3 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f3108a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f3109b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f3110c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f3111d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f3112e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int[] f3113f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final /* synthetic */ StaggeredGridLayoutManager f3114g;

    public a3(StaggeredGridLayoutManager staggeredGridLayoutManager) {
        this.f3114g = staggeredGridLayoutManager;
        a();
    }

    public final void a() {
        this.f3108a = -1;
        this.f3109b = Integer.MIN_VALUE;
        this.f3110c = false;
        this.f3111d = false;
        this.f3112e = false;
        int[] iArr = this.f3113f;
        if (iArr != null) {
            Arrays.fill(iArr, -1);
        }
    }
}
