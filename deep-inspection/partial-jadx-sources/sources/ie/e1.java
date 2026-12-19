package ie;

import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.SettingsKey;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class e1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f14341e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ q1 f14342h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ de.k f14343i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e1(q1 q1Var, de.k kVar, Continuation continuation) {
        super(2, continuation);
        this.f14342h = q1Var;
        this.f14343i = kVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new e1(this.f14342h, this.f14343i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((e1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f14341e;
        if (i6 == 0) {
            uh.a.l0(obj);
            q1 q1Var = this.f14342h;
            GlobalSettingsDataSource globalSettingsDataSource = q1Var.f14444m;
            SettingsKey settingsKey = q1.F;
            StateFlow stateFlow = globalSettingsDataSource.get(q1.F);
            k2.d dVar = new k2.d(7, q1Var, this.f14343i);
            this.f14341e = 1;
            if (stateFlow.collect(dVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        throw new androidx.fragment.app.y();
    }
}
