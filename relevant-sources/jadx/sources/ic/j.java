package ic;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.PopupFolderMode;
import com.honeyspace.ui.common.iconview.FolderIconSupplier;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f14245e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f14246h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ IconView f14247i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ o f14248j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(IconView iconView, o oVar, Continuation continuation) {
        super(2, continuation);
        this.f14247i = iconView;
        this.f14248j = oVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        j jVar = new j(this.f14247i, this.f14248j, continuation);
        jVar.f14246h = obj;
        return jVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((j) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        CoroutineScope coroutineScope;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f14245e;
        mm.n nVar = mm.n.f17980a;
        IconView iconView = this.f14247i;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineScope coroutineScope2 = (CoroutineScope) this.f14246h;
            x0.h iconSupplier = iconView.getIconSupplier();
            gi.k.k(iconSupplier, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.FolderIconSupplier");
            if (((FolderIconSupplier) iconSupplier).getLocked()) {
                return nVar;
            }
            this.f14246h = coroutineScope2;
            this.f14245e = 1;
            if (DelayKt.delay(800L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            coroutineScope = coroutineScope2;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            coroutineScope = (CoroutineScope) this.f14246h;
            uh.a.l0(obj);
        }
        if (CoroutineScopeKt.isActive(coroutineScope)) {
            o oVar = this.f14248j;
            LogTagBuildersKt.info(oVar, "openFolderJob launched");
            iconView.performClick();
            HotseatViewModel hotseatViewModel = oVar.f14263h.f6964n;
            if (hotseatViewModel == null) {
                gi.k.Z("viewModel");
                throw null;
            }
            if (hotseatViewModel.f6999n0 instanceof PopupFolderMode) {
                oVar.r(oVar.f14268m);
            }
        }
        return nVar;
    }
}
