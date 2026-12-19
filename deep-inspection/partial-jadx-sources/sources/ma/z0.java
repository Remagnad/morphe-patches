package ma;

import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class z0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f17723e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17724h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ha.e f17725i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z0(ApplistViewModel applistViewModel, ha.e eVar, Continuation continuation) {
        super(2, continuation);
        this.f17724h = applistViewModel;
        this.f17725i = eVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new z0(this.f17724h, this.f17725i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((z0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17723e;
        if (i6 == 0) {
            uh.a.l0(obj);
            ha.e eVar = this.f17725i;
            IconItem iconItemC = eVar.c();
            ApplistViewModel applistViewModel = this.f17724h;
            applistViewModel.getClass();
            if (ApplistViewModel.X(iconItemC) && (eVar instanceof ha.c)) {
                ha.c cVar = (ha.c) eVar;
                String packageName = cVar.f12930e.getComponent().getPackageName();
                this.f17723e = 1;
                if (applistViewModel.p(packageName, cVar, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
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
