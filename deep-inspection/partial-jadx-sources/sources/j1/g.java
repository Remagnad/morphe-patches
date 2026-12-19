package j1;

import gi.k;
import java.util.Collections;
import java.util.Map;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;
import nm.u;

/* JADX INFO: loaded from: classes.dex */
public final class g extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f14713e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f14714h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ um.e f14715i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(um.e eVar, Continuation continuation) {
        super(2, continuation);
        this.f14715i = eVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        g gVar = new g(this.f14715i, continuation);
        gVar.f14714h = obj;
        return gVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((g) create((f) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f14713e;
        if (i6 != 0) {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a aVar = (a) this.f14714h;
            uh.a.l0(obj);
            return aVar;
        }
        uh.a.l0(obj);
        Map mapUnmodifiableMap = Collections.unmodifiableMap(((a) ((f) this.f14714h)).f14706a);
        k.l(mapUnmodifiableMap, "unmodifiableMap(preferencesMap)");
        a aVar2 = new a(u.B0(mapUnmodifiableMap), false);
        this.f14714h = aVar2;
        this.f14713e = 1;
        return this.f14715i.invoke(aVar2, this) == coroutine_suspended ? coroutine_suspended : aVar2;
    }
}
