package fd;

import java.util.concurrent.CancellationException;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes2.dex */
public final class s extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f11126e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f11127h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ y f11128i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f11129j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f11130k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s(y yVar, int i6, int i10, Continuation continuation) {
        super(2, continuation);
        this.f11128i = yVar;
        this.f11129j = i6;
        this.f11130k = i10;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        s sVar = new s(this.f11128i, this.f11129j, this.f11130k, continuation);
        sVar.f11127h = obj;
        return sVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((s) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        CoroutineScope coroutineScope;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f11126e;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineScope coroutineScope2 = (CoroutineScope) this.f11127h;
            this.f11127h = coroutineScope2;
            this.f11126e = 1;
            if (DelayKt.delay(400L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            coroutineScope = coroutineScope2;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            coroutineScope = (CoroutineScope) this.f11127h;
            uh.a.l0(obj);
        }
        if (CoroutineScopeKt.isActive(coroutineScope)) {
            y yVar = this.f11128i;
            if (yVar.f11160h.getScrollState() == 0) {
                d dVar = yVar.w;
                if (dVar == null) {
                    gi.k.Z("stackedWidgetDragCallback");
                    throw null;
                }
                int i10 = this.f11129j;
                int i11 = this.f11130k;
                ((h) dVar).c(i10, i11);
                y.e(yVar, yVar.f11160h, i11);
                Job job = yVar.f11170r;
                if (job != null) {
                    Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
                }
                yVar.f11170r = null;
                yVar.f11170r = BuildersKt__Builders_commonKt.launch$default(yVar.f11162j, null, null, new t(yVar, null), 3, null);
            }
        }
        return mm.n.f17980a;
    }
}
