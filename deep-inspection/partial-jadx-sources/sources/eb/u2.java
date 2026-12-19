package eb;

import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreenManager;

/* JADX INFO: loaded from: classes2.dex */
public final class u2 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ hb.i0 f9585e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ w2 f9586h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u2(hb.i0 i0Var, w2 w2Var) {
        super(0);
        this.f9585e = i0Var;
        this.f9586h = w2Var;
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0039  */
    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        hb.i0 i0Var = this.f9585e;
        if (i0Var.L0()) {
            w2 w2Var = this.f9586h;
            hb.i0 i0Var2 = w2Var.f9615j;
            if (i0Var2 == null) {
                gi.k.Z("folderViewModel");
                throw null;
            }
            if (i0Var2.P == 7) {
                HoneyScreenManager honeyScreenManager = w2Var.honeyScreenManager;
                if (honeyScreenManager == null) {
                    gi.k.Z("honeyScreenManager");
                    throw null;
                }
                HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(honeyScreenManager, HomeScreen.Normal.INSTANCE, 0.0f, true, false, false, false, false, 0L, 0.0f, 506, null);
            } else {
                i0Var.x0();
            }
        } else {
            i0Var.x0();
        }
        return mm.n.f17980a;
    }
}
