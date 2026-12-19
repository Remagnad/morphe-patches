package jc;

import android.content.ComponentName;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.RunningTaskViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Deferred;

/* JADX INFO: loaded from: classes2.dex */
public final class m1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15330e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f15331h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ yc.g f15332i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ RunningTaskViewModel f15333j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ ComponentName f15334k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ int f15335l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ boolean f15336m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m1(int i6, ComponentName componentName, RunningTaskViewModel runningTaskViewModel, yc.g gVar, Continuation continuation, boolean z2) {
        super(2, continuation);
        this.f15332i = gVar;
        this.f15333j = runningTaskViewModel;
        this.f15334k = componentName;
        this.f15335l = i6;
        this.f15336m = z2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        yc.g gVar = this.f15332i;
        RunningTaskViewModel runningTaskViewModel = this.f15333j;
        m1 m1Var = new m1(this.f15335l, this.f15334k, runningTaskViewModel, gVar, continuation, this.f15336m);
        m1Var.f15331h = obj;
        return m1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((m1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        yc.g gVar;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15330e;
        yc.g gVar2 = this.f15332i;
        if (i6 == 0) {
            uh.a.l0(obj);
            Deferred deferredAsync$default = BuildersKt__Builders_commonKt.async$default((CoroutineScope) this.f15331h, null, null, new l1(this.f15335l, this.f15334k, this.f15333j, this.f15332i, null, this.f15336m), 3, null);
            this.f15331h = gVar2;
            this.f15330e = 1;
            obj = deferredAsync$default.await(this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            gVar = gVar2;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            gVar = (yc.g) this.f15331h;
            uh.a.l0(obj);
        }
        gi.k.k(obj, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.IconItem");
        gVar.f26073n = (IconItem) obj;
        int i10 = gVar2.f26067h;
        ComponentName componentName = this.f15334k;
        RunningTaskViewModel runningTaskViewModel = this.f15333j;
        yc.g gVarC = runningTaskViewModel.c(i10, componentName);
        if (gVarC == null) {
            gVar2.f26076q = true;
            runningTaskViewModel.f7038v.add(0, gVar2);
            runningTaskViewModel.g();
        } else {
            IconItem iconItem = gVarC.f26073n;
            gi.k.k(iconItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            int runningTaskId = ((AppItem) iconItem).getRunningTaskId();
            int i11 = this.f15335l;
            if (runningTaskId != i11) {
                runningTaskViewModel.h(gVarC, i11, gVar2.f26069j);
            }
        }
        return mm.n.f17980a;
    }
}
