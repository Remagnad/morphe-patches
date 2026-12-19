package ue;

import android.content.Context;
import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.ui.common.taskScene.TaskSceneExtensionKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class m extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f23913e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ o f23914h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ String f23915i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ boolean f23916j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Task f23917k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m(o oVar, String str, boolean z2, Task task, Continuation continuation) {
        super(2, continuation);
        this.f23914h = oVar;
        this.f23915i = str;
        this.f23916j = z2;
        this.f23917k = task;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new m(this.f23914h, this.f23915i, this.f23916j, this.f23917k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((m) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f23913e;
        mm.n nVar = mm.n.f17980a;
        o oVar = this.f23914h;
        int i10 = 1;
        if (i6 == 0) {
            uh.a.l0(obj);
            fe.b bVar = oVar.f23931i;
            ee.c cVar = new ee.c(this.f23915i);
            this.f23913e = 1;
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
        Integer numBoxInt = Boxing.boxInt(1);
        Integer numBoxInt2 = Boxing.boxInt(2);
        String packageName = this.f23917k.key.getPackageName();
        gi.k.l(packageName, "task.key.packageName");
        Object[] objArr = {TaskSceneExtensionKt.getFirst(this.f23916j, numBoxInt, numBoxInt2), packageName};
        gi.k.m(context, "context");
        tf.d dVar = new tf.d(context);
        tf.a aVar = new tf.a();
        aVar.f23049a = "Unlock app";
        aVar.f23050b = objArr;
        tf.d.a(dVar, aVar);
        return nVar;
    }
}
