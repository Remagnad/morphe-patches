package of;

import com.honeyspace.ui.honeypots.workspace.presentation.DeletePageLayout;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ float f19015e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ DeletePageLayout f19016h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(DeletePageLayout deletePageLayout, Continuation continuation) {
        super(2, continuation);
        this.f19016h = deletePageLayout;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        e eVar = new e(this.f19016h, continuation);
        eVar.f19015e = ((Number) obj).floatValue();
        return eVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        e eVar = (e) create(Float.valueOf(((Number) obj).floatValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        eVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        float f10 = this.f19015e;
        DeletePageLayout deletePageLayout = this.f19016h;
        deletePageLayout.f7454o = f10;
        DeletePageLayout.g(deletePageLayout);
        DeletePageLayout.h(deletePageLayout, 1);
        return mm.n.f17980a;
    }
}
