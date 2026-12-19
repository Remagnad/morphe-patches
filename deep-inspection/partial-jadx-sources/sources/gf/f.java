package gf;

import android.view.LayoutInflater;
import java.util.ArrayList;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f12148a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final LayoutInflater f12149b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final CoroutineScope f12150c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ArrayList f12151d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f12152e;

    public f(LayoutInflater layoutInflater, CoroutineScope coroutineScope) {
        gi.k.m(layoutInflater, "inflate");
        gi.k.m(coroutineScope, "scope");
        this.f12148a = 20;
        this.f12149b = layoutInflater;
        this.f12150c = coroutineScope;
        this.f12151d = new ArrayList();
    }
}
