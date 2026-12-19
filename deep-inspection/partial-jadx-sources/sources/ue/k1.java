package ue;

import com.honeyspace.ui.common.util.SplitBounds;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;
import java.util.ArrayList;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class k1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ArrayList f23898e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f23899h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f23900i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ TaskViewModel f23901j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ List f23902k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ SplitBounds f23903l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ um.f f23904m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k1(TaskViewModel taskViewModel, List list, SplitBounds splitBounds, um.f fVar, Continuation continuation) {
        super(2, continuation);
        this.f23901j = taskViewModel;
        this.f23902k = list;
        this.f23903l = splitBounds;
        this.f23904m = fVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        k1 k1Var = new k1(this.f23901j, this.f23902k, this.f23903l, this.f23904m, continuation);
        k1Var.f23900i = obj;
        return k1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((k1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        CoroutineScope coroutineScope;
        ArrayList arrayList;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f23899h;
        TaskViewModel taskViewModel = this.f23901j;
        if (i6 == 0) {
            uh.a.l0(obj);
            coroutineScope = (CoroutineScope) this.f23900i;
            ArrayList arrayList2 = new ArrayList();
            ce.j jVar = (ce.j) taskViewModel.f7357h;
            jVar.getClass();
            List list = this.f23902k;
            gi.k.m(list, "taskList");
            Flow flow = FlowKt.flow(new ce.h(list, jVar, null));
            i1 i1Var = new i1(0, arrayList2);
            this.f23900i = coroutineScope;
            this.f23898e = arrayList2;
            this.f23899h = 1;
            if (flow.collect(i1Var, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            arrayList = arrayList2;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ArrayList arrayList3 = this.f23898e;
            coroutineScope = (CoroutineScope) this.f23900i;
            uh.a.l0(obj);
            arrayList = arrayList3;
        }
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, taskViewModel.f7360k, null, new j1(arrayList, taskViewModel, this.f23903l, this.f23904m, this.f23902k, null), 2, null);
        return mm.n.f17980a;
    }
}
