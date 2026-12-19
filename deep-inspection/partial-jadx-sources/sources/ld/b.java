package ld;

import android.content.Context;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.HoneyDataSource;
import gi.k;
import java.util.Iterator;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.CopyOnWriteArraySet;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends f {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f16846l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final CopyOnWriteArrayList f16847m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final l9.d f16848n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final j f16849o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(Context context, HoneyDataSource honeyDataSource, CoroutineScope coroutineScope) {
        super(context);
        k.m(context, "context");
        k.m(honeyDataSource, "honeyDataSource");
        k.m(coroutineScope, "scope");
        this.f16846l = "FilteredItemProvider";
        CopyOnWriteArrayList copyOnWriteArrayList = new CopyOnWriteArrayList();
        this.f16847m = copyOnWriteArrayList;
        this.f16848n = new l9.d(context);
        j jVar = new j(context, coroutineScope);
        this.f16849o = jVar;
        copyOnWriteArrayList.add(jVar);
        copyOnWriteArrayList.add(new d(context, honeyDataSource));
        copyOnWriteArrayList.add(new a(context));
        copyOnWriteArrayList.add(new c(context, honeyDataSource));
    }

    @Override // ld.f
    public final CopyOnWriteArraySet a() {
        CopyOnWriteArraySet copyOnWriteArraySet = this.f16859k;
        copyOnWriteArraySet.clear();
        for (f fVar : this.f16847m) {
            if (fVar.f16858j) {
                LogTagBuildersKt.info(this, "filtered " + fVar.a().size() + " from " + fVar.getClass().getSimpleName());
                copyOnWriteArraySet.addAll(fVar.a());
            }
        }
        copyOnWriteArraySet.removeIf(new e(0));
        return copyOnWriteArraySet;
    }

    @Override // ld.f
    public final void d(boolean z2, boolean z3) {
        this.f16856h = z2;
        this.f16857i = z3;
        Iterator it = this.f16847m.iterator();
        while (it.hasNext()) {
            ((f) it.next()).d(z2, z3);
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f16846l;
    }
}
