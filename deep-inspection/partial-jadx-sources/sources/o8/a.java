package o8;

import com.honeyspace.common.performance.PerformancePolicy;
import com.honeyspace.sdk.source.HomeUpDataSource;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import p8.w;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class a extends SuspendLambda implements e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f18606e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b f18607h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Boolean f18608i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(b bVar, Boolean bool, Continuation continuation) {
        super(2, continuation);
        this.f18607h = bVar;
        this.f18608i = bool;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new a(this.f18607h, this.f18608i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((a) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f18606e;
        if (i6 == 0) {
            uh.a.l0(obj);
            b bVar = this.f18607h;
            w wVar = bVar.commonController;
            if (wVar == null) {
                k.Z("commonController");
                throw null;
            }
            HomeUpDataSource homeUp = wVar.c().getHomeUp();
            Boolean bool = this.f18608i;
            k.l(bool, PerformancePolicy.ENABLED);
            HomeUpDataSource.HomeUpFeature homeUpFeature = new HomeUpDataSource.HomeUpFeature(bool.booleanValue() && bVar.f18611i);
            this.f18606e = 1;
            if (homeUp.save(homeUpFeature, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return n.f17980a;
    }
}
