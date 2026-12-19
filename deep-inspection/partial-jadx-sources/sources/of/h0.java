package of;

import android.content.res.Resources;
import androidx.databinding.DataBindingUtil;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import dagger.hilt.EntryPoints;

/* JADX INFO: loaded from: classes2.dex */
public final class h0 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f19084e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WorkspaceCellLayout f19085h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ h0(WorkspaceCellLayout workspaceCellLayout, int i6) {
        super(0);
        this.f19084e = i6;
        this.f19085h = workspaceCellLayout;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        Object frViewModel;
        int i6 = this.f19084e;
        WorkspaceCellLayout workspaceCellLayout = this.f19085h;
        switch (i6) {
            case 0:
                return (kf.k) DataBindingUtil.findBinding(workspaceCellLayout);
            case 1:
                return workspaceCellLayout.getViewModel().O();
            case 2:
                FastRecyclerView frViewTypeParent = workspaceCellLayout.getFrViewTypeParent();
                frViewModel = frViewTypeParent != null ? frViewTypeParent.getFrViewModel() : null;
                gi.k.k(frViewModel, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel");
                return (WorkspaceFastRecyclerViewModel) frViewModel;
            case 3:
                kf.k binding = workspaceCellLayout.getBinding();
                frViewModel = binding != null ? binding.f16514k : null;
                gi.k.k(frViewModel, "null cannot be cast to non-null type com.honeyspace.ui.common.pagereorder.PageReorder");
                return frViewModel;
            case 4:
                kf.k binding2 = workspaceCellLayout.getBinding();
                frViewModel = binding2 != null ? binding2.f16517n : null;
                gi.k.k(frViewModel, "null cannot be cast to non-null type com.honeyspace.ui.common.entity.HoneyPot");
                return frViewModel;
            case 5:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(workspaceCellLayout.getParentHoney().getContext()), SingletonEntryPoint.class)).getSALoggingHelper();
            case 6:
                Resources resources = workspaceCellLayout.getResources();
                gi.k.l(resources, "resources");
                return new a0(resources, new j0(1, workspaceCellLayout));
            default:
                kf.k binding3 = workspaceCellLayout.getBinding();
                frViewModel = binding3 != null ? binding3.f16512i : null;
                gi.k.k(frViewModel, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel");
                return frViewModel;
        }
    }
}
