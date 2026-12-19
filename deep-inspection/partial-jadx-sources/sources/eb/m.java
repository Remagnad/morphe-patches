package eb;

import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class m extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f9444e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ o0 f9445h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ GlobalSettingsDataSource f9446i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m(o0 o0Var, GlobalSettingsDataSource globalSettingsDataSource, Continuation continuation) {
        super(2, continuation);
        this.f9445h = o0Var;
        this.f9446i = globalSettingsDataSource;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        m mVar = new m(this.f9445h, this.f9446i, continuation);
        mVar.f9444e = obj;
        return mVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        m mVar = (m) create((Integer) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        mVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Integer num = (Integer) this.f9444e;
        o0.d(this.f9445h, (Integer) this.f9446i.get(GlobalSettingKeys.INSTANCE.getBADGE_ENABLE()).getValue(), num);
        return mm.n.f17980a;
    }
}
