package eb;

import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f9435e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ o0 f9436h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ GlobalSettingsDataSource f9437i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(o0 o0Var, GlobalSettingsDataSource globalSettingsDataSource, Continuation continuation) {
        super(2, continuation);
        this.f9436h = o0Var;
        this.f9437i = globalSettingsDataSource;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        l lVar = new l(this.f9436h, this.f9437i, continuation);
        lVar.f9435e = obj;
        return lVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        l lVar = (l) create((Integer) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        lVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        o0.d(this.f9436h, (Integer) this.f9435e, (Integer) this.f9437i.get(GlobalSettingKeys.INSTANCE.getBADGE_TYPE()).getValue());
        return mm.n.f17980a;
    }
}
