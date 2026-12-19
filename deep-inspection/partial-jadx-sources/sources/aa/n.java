package aa;

import com.honeyspace.common.log.LogTagBuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;
import o9.d0;
import o9.k0;
import o9.r;

/* JADX INFO: loaded from: classes.dex */
public final class n extends p {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final r f293l;

    public n(r rVar) {
        gi.k.m(rVar, "searchDataManager");
        this.f293l = rVar;
    }

    @Override // aa.p
    public final void b(String str) {
        gi.k.m(str, "keyword");
        LogTagBuildersKt.info(this, "InitState: onSearch");
        k0 k0Var = (k0) this.f293l;
        k0Var.e();
        k0Var.f18693r = 0;
        CoroutineScope CoroutineScope = CoroutineScopeKt.CoroutineScope(SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null).plus(Dispatchers.getIO()));
        k0Var.f18687l = CoroutineScope;
        LogTagBuildersKt.info(k0Var, "loadSuggestsResult: " + CoroutineScope + " " + (CoroutineScope != null ? Boolean.valueOf(CoroutineScopeKt.isActive(CoroutineScope)) : null));
        CoroutineScope coroutineScope = k0Var.f18687l;
        if (coroutineScope != null) {
            BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new d0(k0Var, null), 3, null);
        }
    }
}
