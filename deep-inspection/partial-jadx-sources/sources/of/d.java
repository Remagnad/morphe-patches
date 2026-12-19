package of;

import androidx.databinding.DataBindingUtil;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.honeypots.workspace.presentation.DeletePageLayout;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f19001e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ DeletePageLayout f19002h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ d(DeletePageLayout deletePageLayout, int i6) {
        super(0);
        this.f19001e = i6;
        this.f19002h = deletePageLayout;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f19001e;
        DeletePageLayout deletePageLayout = this.f19002h;
        switch (i6) {
            case 0:
                BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(deletePageLayout), null, null, new j(deletePageLayout, deletePageLayout.getPageId(), null), 3, null);
                return mm.n.f17980a;
            case 1:
                return (kf.a) DataBindingUtil.findBinding(deletePageLayout);
            case 2:
                kf.a binding = deletePageLayout.getBinding();
                if (binding != null) {
                    return binding.f16471k;
                }
                return null;
            case 3:
                kf.a binding2 = deletePageLayout.getBinding();
                if (binding2 != null) {
                    return binding2.f16472l;
                }
                return null;
            case 4:
                WorkspaceViewModel viewModel = deletePageLayout.getViewModel();
                Integer numValueOf = Integer.valueOf(viewModel != null ? viewModel.Y(deletePageLayout.getRank()) : -1);
                int iIntValue = numValueOf.intValue();
                LogTagBuildersKt.info(deletePageLayout, "init pageId, rank = " + deletePageLayout.getRank() + ", pageId = " + iIntValue);
                return numValueOf;
            case 5:
                kf.a binding3 = deletePageLayout.getBinding();
                if (binding3 != null) {
                    return binding3.f16473m;
                }
                return null;
            default:
                kf.a binding4 = deletePageLayout.getBinding();
                if (binding4 != null) {
                    return binding4.f16470j;
                }
                return null;
        }
    }
}
