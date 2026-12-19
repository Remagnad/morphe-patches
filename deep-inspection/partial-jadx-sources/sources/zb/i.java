package zb;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.minusonepage.MinusOnePageUtils;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f26294e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ l f26295h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(l lVar, Continuation continuation) {
        super(2, continuation);
        this.f26295h = lVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        i iVar = new i(this.f26295h, continuation);
        iVar.f26294e = obj;
        return iVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        i iVar = (i) create((String) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        iVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        String str = (String) this.f26294e;
        l lVar = this.f26295h;
        LogTagBuildersKt.info(lVar, "change -1 page package : " + str);
        vb.d dVar = lVar.f26314u;
        if (dVar == null) {
            gi.k.Z("minusOnePageMover");
            throw null;
        }
        dVar.b();
        if (!lVar.f26317y.equals(MinusOnePageUtils.BIXBYHOME_PACKAGE_NAME)) {
            vb.d dVar2 = lVar.f26314u;
            if (dVar2 == null) {
                gi.k.Z("minusOnePageMover");
                throw null;
            }
            dVar2.e(false);
        }
        lVar.c(str);
        lVar.d();
        vb.d dVar3 = lVar.f26314u;
        if (dVar3 != null) {
            dVar3.d();
            return mm.n.f17980a;
        }
        gi.k.Z("minusOnePageMover");
        throw null;
    }
}
