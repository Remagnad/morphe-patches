package s9;

import android.content.Context;
import android.content.Intent;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes.dex */
public final class j0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f22202e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Intent f22203h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Context f22204i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ e f22205j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j0(Intent intent, Context context, e eVar, Continuation continuation) {
        super(2, continuation);
        this.f22203h = intent;
        this.f22204i = context;
        this.f22205j = eVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new j0(this.f22203h, this.f22204i, this.f22205j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((j0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f22202e;
        if (i6 == 0) {
            uh.a.l0(obj);
            this.f22202e = 1;
            if (DelayKt.delay(30L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        Intent intent = this.f22203h;
        if (intent != null) {
            uh.a.g0(this.f22204i, intent, this.f22205j);
        }
        return mm.n.f17980a;
    }
}
