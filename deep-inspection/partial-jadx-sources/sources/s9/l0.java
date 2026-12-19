package s9;

import java.util.ArrayList;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.AwaitKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class l0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f22214e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f22215h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ List f22216i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ um.f f22217j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l0(List list, um.f fVar, Continuation continuation) {
        super(2, continuation);
        this.f22216i = list;
        this.f22217j = fVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        l0 l0Var = new l0(this.f22216i, this.f22217j, continuation);
        l0Var.f22215h = obj;
        return l0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((l0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f22214e;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineScope coroutineScope = (CoroutineScope) this.f22215h;
            List list = this.f22216i;
            ArrayList arrayList = new ArrayList(cn.n.u0(list, 10));
            int i10 = 0;
            for (Object obj2 : list) {
                int i11 = i10 + 1;
                if (i10 < 0) {
                    uh.a.k0();
                    throw null;
                }
                arrayList.add(BuildersKt__Builders_commonKt.async$default(coroutineScope, null, null, new k0(this.f22217j, i10, obj2, null), 3, null));
                i10 = i11;
            }
            this.f22214e = 1;
            obj = AwaitKt.awaitAll(arrayList, this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return obj;
    }
}
