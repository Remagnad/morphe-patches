package xb;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.ui.honeypots.homescreen.presentation.HomeView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class y extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f25394e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ m0 f25395h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y(m0 m0Var, Continuation continuation) {
        super(2, continuation);
        this.f25395h = m0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        y yVar = new y(this.f25395h, continuation);
        yVar.f25394e = obj;
        return yVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        y yVar = (y) create((mm.n) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        yVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        String str = "receive StartMinusOnePage, " + ((mm.n) this.f25394e);
        m0 m0Var = this.f25395h;
        LogTagBuildersKt.info(m0Var, str);
        if (m0Var.f25357l.get(CommonSettingsDataSource.Constants.KEY_MEDIA_PAGE)) {
            HomeView homeView = m0Var.f25368x;
            if (homeView == null) {
                gi.k.Z("homeView");
                throw null;
            }
            homeView.i();
        } else {
            HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(m0Var.getHoneyScreenManager(), HomeScreen.Normal.INSTANCE, 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
        }
        return mm.n.f17980a;
    }
}
