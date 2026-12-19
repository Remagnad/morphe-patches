package aa;

import com.honeyspace.common.log.LogTagBuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import o9.a0;
import o9.k0;
import o9.r;

/* JADX INFO: loaded from: classes.dex */
public final class m extends p {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final r f292l;

    public m(k0 k0Var) {
        gi.k.m(k0Var, "searchDataManager");
        this.f292l = k0Var;
    }

    @Override // aa.p
    public final void b(String str) {
        gi.k.m(str, "keyword");
        LogTagBuildersKt.info(this, "EnterState: onSearch");
        k0 k0Var = (k0) this.f292l;
        CoroutineScope coroutineScope = k0Var.f18687l;
        if (coroutineScope != null) {
            BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new a0(k0Var, null), 3, null);
        }
    }
}
