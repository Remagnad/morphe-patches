package r9;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import s9.z0;

/* JADX INFO: loaded from: classes.dex */
public final class j implements z0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ n f21405a;

    public j(n nVar) {
        this.f21405a = nVar;
    }

    public final void a() {
        n nVar = this.f21405a;
        LogTagBuildersKt.info(nVar, "hideFinder " + nVar.l());
        if (nVar.l()) {
            HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(nVar.getHoneyScreenManager(), HomeScreen.Normal.INSTANCE, 0.0f, true, false, false, false, !nVar.A, 0L, 0.0f, 442, null);
        }
    }
}
