package q8;

import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class d implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ g f20808e;

    public d(g gVar) {
        this.f20808e = gVar;
    }

    @Override // kotlinx.coroutines.flow.FlowCollector
    public final Object emit(Object obj, Continuation continuation) {
        l lVar = (l) obj;
        g gVar = this.f20808e;
        LogTagBuildersKt.info(gVar, "currentLoaded.collect " + gVar.f20821m + " -> " + lVar);
        boolean zD = gi.k.d(gVar.f20821m, lVar);
        n nVar = n.f17980a;
        if (zD) {
            return nVar;
        }
        gVar.f20821m = lVar;
        Object objRebuildComponent$default = HoneyGeneratedComponentManager.DefaultImpls.rebuildComponent$default(gVar, 0, continuation, 1, null);
        return objRebuildComponent$default == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objRebuildComponent$default : nVar;
    }
}
