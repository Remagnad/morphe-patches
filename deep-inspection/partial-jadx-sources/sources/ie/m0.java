package ie;

import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class m0 extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ n0 f14407e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m0(n0 n0Var) {
        super(1);
        this.f14407e = n0Var;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        RecentStyler.RecentStyleData recentStyleData = (RecentStyler.RecentStyleData) obj;
        gi.k.m(recentStyleData, "it");
        n0 n0Var = this.f14407e;
        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(n0Var), null, null, new l0(n0Var, recentStyleData, null), 3, null);
        return mm.n.f17980a;
    }
}
