package ue;

import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class o1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f23937e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f23938h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ TaskViewModel f23939i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ List f23940j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ um.e f23941k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o1(TaskViewModel taskViewModel, List list, um.e eVar, Continuation continuation) {
        super(2, continuation);
        this.f23939i = taskViewModel;
        this.f23940j = list;
        this.f23941k = eVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        o1 o1Var = new o1(this.f23939i, this.f23940j, this.f23941k, continuation);
        o1Var.f23938h = obj;
        return o1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((o1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        CoroutineScope coroutineScope;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f23937e;
        List list = this.f23940j;
        TaskViewModel taskViewModel = this.f23939i;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineScope coroutineScope2 = (CoroutineScope) this.f23938h;
            this.f23938h = coroutineScope2;
            this.f23937e = 1;
            Object objA = TaskViewModel.a(taskViewModel, list, this);
            if (objA == coroutine_suspended) {
                return coroutine_suspended;
            }
            coroutineScope = coroutineScope2;
            obj = objA;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            CoroutineScope coroutineScope3 = (CoroutineScope) this.f23938h;
            uh.a.l0(obj);
            coroutineScope = coroutineScope3;
        }
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, taskViewModel.f7360k, null, new n1(this.f23941k, list, (List) obj, null), 2, null);
        return mm.n.f17980a;
    }
}
