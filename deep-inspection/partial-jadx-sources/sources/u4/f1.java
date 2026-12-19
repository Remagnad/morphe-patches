package u4;

import com.honeyspace.sdk.source.CommonSettingsDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class f1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f23571e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ q f23572h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ g1 f23573i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f1(q qVar, g1 g1Var, Continuation continuation) {
        super(2, continuation);
        this.f23572h = qVar;
        this.f23573i = g1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f1(this.f23572h, this.f23573i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((f1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f23571e;
        if (i6 == 0) {
            uh.a.l0(obj);
            CommonSettingsDataSource commonSettingsDataSource = ((n) this.f23572h).commonSettingsSource;
            if (commonSettingsDataSource == null) {
                gi.k.Z("commonSettingsSource");
                throw null;
            }
            boolean z2 = this.f23573i.f23584u;
            this.f23571e = 1;
            if (commonSettingsDataSource.save(CommonSettingsDataSource.Constants.KEY_MEDIA_PAGE, z2, this) == coroutine_suspended) {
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
