package y8;

import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import dagger.hilt.EntryPoints;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public abstract class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HoneyGeneratedComponentManager f25972a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f25973b;

    public c(HoneyGeneratedComponentManager honeyGeneratedComponentManager, int i6) {
        k.m(honeyGeneratedComponentManager, "generatedComponentManager");
        this.f25972a = honeyGeneratedComponentManager;
        this.f25973b = i6;
    }

    public final d a() {
        Object obj = EntryPoints.get(this.f25972a.generatedComponent(this.f25973b), d.class);
        k.l(obj, "get(\n            generat…int::class.java\n        )");
        return (d) obj;
    }
}
