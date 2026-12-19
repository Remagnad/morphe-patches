package u4;

import com.honeyspace.sdk.source.CommonSettingsDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class t0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f23661e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ u0 f23662h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t0(u0 u0Var, Continuation continuation) {
        super(2, continuation);
        this.f23662h = u0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new t0(this.f23662h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((t0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f23661e;
        if (i6 == 0) {
            uh.a.l0(obj);
            u0 u0Var = this.f23662h;
            CommonSettingsDataSource commonSettingsDataSource = ((n) u0Var.f23664s).commonSettingsSource;
            if (commonSettingsDataSource == null) {
                gi.k.Z("commonSettingsSource");
                throw null;
            }
            boolean z2 = u0Var.f23666u;
            this.f23661e = 1;
            if (commonSettingsDataSource.save(CommonSettingsDataSource.Constants.KEY_LOCK_SCREEN_LAYOUT, z2, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}
