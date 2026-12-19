package of;

import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreenManager;

/* JADX INFO: loaded from: classes2.dex */
public final class x2 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ b5 f19371e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x2(b5 b5Var) {
        super(0);
        this.f19371e = b5Var;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(this.f19371e.getHoneyScreenManager(), HomeScreen.Normal.INSTANCE, 0.0f, true, false, false, false, false, 0L, 0.0f, 506, null);
        return mm.n.f17980a;
    }
}
