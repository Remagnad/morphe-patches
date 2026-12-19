package ld;

import android.content.Context;
import com.honeyspace.sdk.database.HoneyDataSource;
import gi.k;
import java.util.Set;
import java.util.concurrent.CopyOnWriteArraySet;
import java.util.stream.Collectors;
import jc.c0;
import jc.q1;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends f {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final HoneyDataSource f16850l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f16851m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(Context context, HoneyDataSource honeyDataSource) {
        super(context);
        k.m(context, "context");
        k.m(honeyDataSource, "honeyDataSource");
        this.f16850l = honeyDataSource;
        this.f16851m = "FilteredItemProvider[HiddenApps]";
    }

    @Override // ld.f
    public final CopyOnWriteArraySet a() {
        return new CopyOnWriteArraySet((Set) this.f16850l.getHiddenAppList().stream().map(new com.honeyspace.ui.common.quickoption.c(1, new q1(2, this))).filter(new com.honeyspace.ui.common.widget.d(19, c0.f15214u)).collect(Collectors.toSet()));
    }

    @Override // ld.f
    public final void d(boolean z2, boolean z3) {
        this.f16858j = true;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f16851m;
    }
}
