package ka;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.PopupFolderMode;
import com.honeyspace.ui.common.iconview.FolderIconSupplier;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.honeypots.applist.presentation.ApplistCellLayout;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class y extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f16403e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f16404h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ApplistCellLayout f16405i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ IconView f16406j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y(ApplistCellLayout applistCellLayout, IconView iconView, Continuation continuation) {
        super(2, continuation);
        this.f16405i = applistCellLayout;
        this.f16406j = iconView;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        y yVar = new y(this.f16405i, this.f16406j, continuation);
        yVar.f16404h = obj;
        return yVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((y) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        CoroutineScope coroutineScope;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f16403e;
        mm.n nVar = mm.n.f17980a;
        IconView iconView = this.f16406j;
        ApplistCellLayout applistCellLayout = this.f16405i;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineScope coroutineScope2 = (CoroutineScope) this.f16404h;
            ApplistViewModel applistViewModel = applistCellLayout.f6588h;
            if (applistViewModel == null) {
                gi.k.Z("viewModel");
                throw null;
            }
            if (applistViewModel.F()) {
                x0.h iconSupplier = iconView.getIconSupplier();
                gi.k.k(iconSupplier, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.FolderIconSupplier");
                if (!((FolderIconSupplier) iconSupplier).getLocked()) {
                    this.f16404h = coroutineScope2;
                    this.f16403e = 1;
                    if (DelayKt.delay(800L, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    coroutineScope = coroutineScope2;
                }
            }
            return nVar;
        }
        if (i6 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        coroutineScope = (CoroutineScope) this.f16404h;
        uh.a.l0(obj);
        if (CoroutineScopeKt.isActive(coroutineScope)) {
            LogTagBuildersKt.info(applistCellLayout, "openFolderJob launched");
            iconView.performClick();
            ApplistViewModel applistViewModel2 = applistCellLayout.f6588h;
            if (applistViewModel2 == null) {
                gi.k.Z("viewModel");
                throw null;
            }
            if (applistViewModel2.f6700x0 instanceof PopupFolderMode) {
                applistCellLayout.f();
            }
        }
        return nVar;
    }
}
