package sl;

import f9.c1;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.z;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f22618e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b f22619h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ z f22620i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(b bVar, z zVar, Continuation continuation) {
        super(2, continuation);
        this.f22619h = bVar;
        this.f22620i = zVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new a(this.f22619h, this.f22620i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((a) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f22618e;
        if (i6 == 0) {
            uh.a.l0(obj);
            b bVar = this.f22619h;
            Flow<List<c1>> activeSearchableList = bVar.f22621e.getActiveSearchableList();
            k2.d dVar = new k2.d(12, this.f22620i, bVar);
            this.f22618e = 1;
            if (activeSearchableList.collect(dVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return n.f17980a;
    }
}
