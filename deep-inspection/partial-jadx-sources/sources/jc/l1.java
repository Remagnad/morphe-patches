package jc;

import android.content.ComponentName;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.RunningTaskViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class l1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15320e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ComponentName f15321h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ RunningTaskViewModel f15322i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ yc.g f15323j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f15324k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ boolean f15325l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l1(int i6, ComponentName componentName, RunningTaskViewModel runningTaskViewModel, yc.g gVar, Continuation continuation, boolean z2) {
        super(2, continuation);
        this.f15321h = componentName;
        this.f15322i = runningTaskViewModel;
        this.f15323j = gVar;
        this.f15324k = i6;
        this.f15325l = z2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new l1(this.f15324k, this.f15321h, this.f15322i, this.f15323j, continuation, this.f15325l);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((l1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15320e;
        if (i6 == 0) {
            uh.a.l0(obj);
            ComponentName componentName = this.f15321h;
            if (componentName != null) {
                gc.b bVar = this.f15322i.f7024h;
                int i10 = this.f15323j.f26067h;
                this.f15320e = 1;
                obj = ((dc.r) bVar).a(componentName, i10, this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            return null;
        }
        if (i6 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        uh.a.l0(obj);
        IconItem iconItem = (IconItem) obj;
        if (iconItem != null) {
            AppItem appItem = (AppItem) iconItem;
            int i11 = this.f15324k;
            appItem.setRunningTaskId(i11);
            appItem.setMultiInstance(this.f15325l);
            appItem.addTaskId(i11);
            return iconItem;
        }
        return null;
    }
}
