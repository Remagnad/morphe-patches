package dj;

import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.Item;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class r extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f9028e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y f9029h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Item f9030i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r(y yVar, Item item, Continuation continuation) {
        super(2, continuation);
        this.f9029h = yVar;
        this.f9030i = item;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new r(this.f9029h, this.f9030i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((r) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f9028e;
        if (i6 == 0) {
            uh.a.l0(obj);
            ti.w wVar = this.f9029h.f9074j;
            int i10 = this.f9030i.getData().f24123a;
            this.f9028e = 1;
            if (wVar.i(i10, this) == coroutine_suspended) {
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
