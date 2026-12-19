package ie;

import android.animation.ValueAnimator;
import com.honeyspace.sdk.source.entity.RecentEnterAnimation;
import com.honeyspace.sdk.source.entity.TaskViewInfo;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class s extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f14460e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ u f14461h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ArrayList f14462i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ ArrayList f14463j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ ArrayList f14464k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ ArrayList f14465l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s(u uVar, ArrayList arrayList, ArrayList arrayList2, ArrayList arrayList3, ArrayList arrayList4, Continuation continuation) {
        super(2, continuation);
        this.f14461h = uVar;
        this.f14462i = arrayList;
        this.f14463j = arrayList2;
        this.f14464k = arrayList3;
        this.f14465l = arrayList4;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new s(this.f14461h, this.f14462i, this.f14463j, this.f14464k, this.f14465l, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((s) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f14460e;
        int i10 = 1;
        if (i6 == 0) {
            uh.a.l0(obj);
            u uVar = this.f14461h;
            MutableSharedFlow mutableSharedFlow = uVar.f14485p;
            ArrayList arrayList = this.f14462i;
            ArrayList arrayList2 = this.f14463j;
            ArrayList arrayList3 = this.f14464k;
            ArrayList arrayList4 = this.f14465l;
            ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(1.0f, 0.0f);
            valueAnimatorOfFloat.addUpdateListener(new a7.g(11, uVar));
            valueAnimatorOfFloat.addListener(new q(uVar, i10));
            q qVar = new q(uVar, 0);
            valueAnimatorOfFloat.addListener(qVar);
            uVar.getClass();
            TaskViewInfo taskViewInfo = new TaskViewInfo(arrayList, arrayList2, arrayList3, arrayList4, new RecentEnterAnimation(valueAnimatorOfFloat, qVar));
            this.f14460e = 1;
            if (mutableSharedFlow.emit(taskViewInfo, this) == coroutine_suspended) {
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
