package rd;

import com.honeyspace.ui.common.suggestedapps.LayoutStyle;
import com.honeyspace.ui.honeypots.suggestedapps.viewmodel.SuggestedAppsViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f21648e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SuggestedAppsViewModel f21649h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ LayoutStyle f21650i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(SuggestedAppsViewModel suggestedAppsViewModel, LayoutStyle layoutStyle, Continuation continuation) {
        super(2, continuation);
        this.f21649h = suggestedAppsViewModel;
        this.f21650i = layoutStyle;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f(this.f21649h, this.f21650i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((f) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f21648e;
        if (i6 == 0) {
            uh.a.l0(obj);
            sf.f fVar = this.f21649h.f7159l;
            LayoutStyle layoutStyle = this.f21650i;
            Integer numBoxInt = Boxing.boxInt(layoutStyle.getLayoutInfo().getContainerHeight() + layoutStyle.getLayoutInfo().getContainerPaddingBottom());
            this.f21648e = 1;
            if (fVar.emit(numBoxInt, this) == coroutine_suspended) {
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
