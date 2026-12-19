package of;

import android.widget.TextView;
import androidx.databinding.DataBindingUtil;
import com.honeyspace.ui.honeypots.workspace.presentation.MinusOneEditContent;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f19128e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ MinusOneEditContent f19129h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ k(MinusOneEditContent minusOneEditContent, int i6) {
        super(0);
        this.f19128e = i6;
        this.f19129h = minusOneEditContent;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        StateFlow stateFlowW;
        int i6 = this.f19128e;
        MinusOneEditContent minusOneEditContent = this.f19129h;
        switch (i6) {
            case 0:
                lf.r layoutInfo = minusOneEditContent.getLayoutInfo();
                if (layoutInfo != null) {
                    return Float.valueOf(((Number) layoutInfo.U.getValue()).intValue());
                }
                return null;
            case 1:
                return (kf.e) DataBindingUtil.findBinding(minusOneEditContent);
            case 2:
                return mo181invoke();
            case 3:
                kf.e binding = minusOneEditContent.getBinding();
                if (binding != null) {
                    return binding.f16492n;
                }
                return null;
            case 4:
                WorkspaceViewModel viewModel = minusOneEditContent.getViewModel();
                if (viewModel == null || (stateFlowW = viewModel.W()) == null) {
                    return null;
                }
                return (lf.r) stateFlowW.getValue();
            case 5:
                kf.e binding2 = minusOneEditContent.getBinding();
                gi.k.j(binding2);
                return binding2.f16487i;
            case 6:
                kf.e binding3 = minusOneEditContent.getBinding();
                gi.k.j(binding3);
                return binding3.f16488j;
            case 7:
                kf.e binding4 = minusOneEditContent.getBinding();
                gi.k.j(binding4);
                return binding4.f16490l;
            case 8:
                WorkspaceViewModel viewModel2 = minusOneEditContent.getViewModel();
                if (viewModel2 != null) {
                    return viewModel2.e0();
                }
                return null;
            case 9:
                kf.e binding5 = minusOneEditContent.getBinding();
                gi.k.j(binding5);
                return binding5.f16489k;
            case 10:
                return mo181invoke();
            default:
                kf.e binding6 = minusOneEditContent.getBinding();
                if (binding6 != null) {
                    return binding6.f16491m;
                }
                return null;
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final TextView mo181invoke() {
        int i6 = this.f19128e;
        MinusOneEditContent minusOneEditContent = this.f19129h;
        switch (i6) {
            case 2:
                kf.e binding = minusOneEditContent.getBinding();
                gi.k.j(binding);
                return binding.f16486h;
            default:
                kf.e binding2 = minusOneEditContent.getBinding();
                gi.k.j(binding2);
                return binding2.f16485e;
        }
    }
}
