package zb;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.minusonepage.MinusOnePageUtils;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f26296e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ l f26297h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(l lVar, Continuation continuation) {
        super(2, continuation);
        this.f26297h = lVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        j jVar = new j(this.f26297h, continuation);
        jVar.f26296e = ((Boolean) obj).booleanValue();
        return jVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        j jVar = (j) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        jVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        mm.n nVar;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f26296e;
        boolean zIsGuest = MinusOnePageUtils.Companion.isGuest();
        mm.n nVar2 = mm.n.f17980a;
        if (!zIsGuest) {
            Boolean boolBoxBoolean = Boxing.boxBoolean(z2);
            if (!boolBoxBoolean.booleanValue()) {
                boolBoxBoolean = null;
            }
            l lVar = this.f26297h;
            if (boolBoxBoolean != null) {
                boolBoxBoolean.booleanValue();
                LogTagBuildersKt.info(lVar, "-1 page enabled");
                vb.d dVar = lVar.f26314u;
                if (dVar == null) {
                    gi.k.Z("minusOnePageMover");
                    throw null;
                }
                dVar.d();
                nVar = nVar2;
            } else {
                nVar = null;
            }
            if (nVar == null) {
                LogTagBuildersKt.info(lVar, "-1 page disabled");
                vb.d dVar2 = lVar.f26314u;
                if (dVar2 == null) {
                    gi.k.Z("minusOnePageMover");
                    throw null;
                }
                dVar2.b();
            }
        }
        return nVar2;
    }
}
