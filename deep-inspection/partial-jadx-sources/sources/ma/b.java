package ma;

import java.time.LocalDateTime;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f17568e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ CoroutineScope f17569h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ j8.m0 f17570i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(CoroutineScope coroutineScope, j8.m0 m0Var, Continuation continuation) {
        super(2, continuation);
        this.f17569h = coroutineScope;
        this.f17570i = m0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        b bVar = new b(this.f17569h, this.f17570i, continuation);
        bVar.f17568e = obj;
        return bVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        b bVar = (b) create((LocalDateTime) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        bVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        if (((LocalDateTime) this.f17568e) != null) {
            BuildersKt__Builders_commonKt.launch$default(this.f17569h, Dispatchers.getIO(), null, new a(this.f17570i, null), 2, null);
        }
        return mm.n.f17980a;
    }
}
