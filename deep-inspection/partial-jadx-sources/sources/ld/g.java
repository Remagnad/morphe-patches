package ld;

import com.honeyspace.sdk.source.HomeUpDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f16860e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ j f16861h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(j jVar, Continuation continuation) {
        super(2, continuation);
        this.f16861h = jVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        g gVar = new g(this.f16861h, continuation);
        gVar.f16860e = obj;
        return gVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        g gVar = (g) create((HomeUpDataSource.HomeUpFeature) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        gVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean enabled = ((HomeUpDataSource.HomeUpFeature) this.f16860e).getEnabled();
        j jVar = this.f16861h;
        jVar.f16871o = enabled;
        j.e(jVar, jVar.f16871o && jVar.f16870n);
        return n.f17980a;
    }
}
