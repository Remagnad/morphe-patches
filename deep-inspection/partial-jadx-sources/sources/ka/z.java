package ka;

import com.honeyspace.ui.honeypots.applist.presentation.ApplistCellLayout;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class z extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f16428e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f16429h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ApplistCellLayout f16430i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f16431j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z(ApplistCellLayout applistCellLayout, int i6, Continuation continuation) {
        super(2, continuation);
        this.f16430i = applistCellLayout;
        this.f16431j = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        z zVar = new z(this.f16430i, this.f16431j, continuation);
        zVar.f16429h = obj;
        return zVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((z) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        CoroutineScope coroutineScope;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f16428e;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineScope coroutineScope2 = (CoroutineScope) this.f16429h;
            this.f16429h = coroutineScope2;
            this.f16428e = 1;
            if (DelayKt.delay(200L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            coroutineScope = coroutineScope2;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            coroutineScope = (CoroutineScope) this.f16429h;
            uh.a.l0(obj);
        }
        if (CoroutineScopeKt.isActive(coroutineScope)) {
            ApplistCellLayout applistCellLayout = this.f16430i;
            applistCellLayout.f6591k = null;
            int i10 = this.f16431j;
            applistCellLayout.m(i10);
            if (applistCellLayout.f6598r) {
                applistCellLayout.d(i10);
            }
        }
        return mm.n.f17980a;
    }
}
