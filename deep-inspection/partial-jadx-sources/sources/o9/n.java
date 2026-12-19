package o9;

import com.honeyspace.common.log.LogTag;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: loaded from: classes.dex */
public final class n implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final f9.j f18702e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final f9.y f18703h;

    @Inject
    public n(f9.j jVar, f9.y yVar) {
        gi.k.m(jVar, "appLaunchHistoryManager");
        gi.k.m(yVar, "historyDataManager");
        this.f18702e = jVar;
        this.f18703h = yVar;
    }

    public final void a(String str) {
        gi.k.m(str, "keyword");
        f9.y yVar = this.f18703h;
        yVar.getClass();
        String string = dn.n.M0(dn.n.K0(str).toString()).toString();
        if (string.length() == 0) {
            return;
        }
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new f9.t(yVar, string, null), 3, null);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "ModelDataManagerImpl";
    }
}
