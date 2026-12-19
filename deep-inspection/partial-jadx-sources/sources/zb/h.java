package zb;

import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.ui.common.minusonepage.MinusOnePageUtils;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f26292e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ l f26293h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(l lVar, Continuation continuation) {
        super(2, continuation);
        this.f26293h = lVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new h(this.f26293h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((h) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f26292e;
        if (i6 == 0) {
            uh.a.l0(obj);
            l lVar = this.f26293h;
            CommonSettingsDataSource commonSettingsDataSourceA = lVar.a();
            mm.j jVar = lVar.A;
            boolean z2 = ((MinusOnePageUtils) jVar.getValue()).supportMinusOnePage() && ((MinusOnePageUtils) jVar.getValue()).getMinusOnePageEnabled();
            this.f26292e = 1;
            if (commonSettingsDataSourceA.save(CommonSettingsDataSource.Constants.KEY_MEDIA_PAGE, z2, this) == coroutine_suspended) {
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
