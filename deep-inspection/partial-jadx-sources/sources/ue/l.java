package ue;

import android.content.Context;
import com.android.systemui.shared.recents.model.Task;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f23905e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ o f23906h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Task f23907i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(o oVar, Task task, Continuation continuation) {
        super(2, continuation);
        this.f23906h = oVar;
        this.f23907i = task;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new l(this.f23906h, this.f23907i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((l) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f23905e;
        mm.n nVar = mm.n.f17980a;
        int i10 = 0;
        Task task = this.f23907i;
        o oVar = this.f23906h;
        if (i6 == 0) {
            uh.a.l0(obj);
            fe.b bVar = oVar.f23931i;
            ee.c cVar = new ee.c(o.j(task));
            this.f23905e = 1;
            fe.g gVarR = ((ce.b) bVar).f4552a.r();
            Object objW = gi.k.w((f3.d0) gVarR.f11185h, new fe.f(gVarR, cVar, i10), this);
            if (objW != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                objW = nVar;
            }
            if (objW == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        Context context = oVar.f23932j;
        String packageName = task.key.getPackageName();
        gi.k.l(packageName, "it.key.packageName");
        Object[] objArr = {Boxing.boxInt(2), packageName};
        gi.k.m(context, "context");
        tf.d dVar = new tf.d(context);
        tf.a aVar = new tf.a();
        aVar.f23049a = "Options Lock app";
        aVar.f23050b = objArr;
        tf.d.a(dVar, aVar);
        return nVar;
    }
}
