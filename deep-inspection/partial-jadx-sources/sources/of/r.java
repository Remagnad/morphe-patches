package of;

import androidx.appcompat.widget.SwitchCompat;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.workspace.presentation.MinusOneSwitch;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class r extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f19240e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ MinusOneSwitch f19241h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ r(MinusOneSwitch minusOneSwitch, int i6) {
        super(0);
        this.f19240e = i6;
        this.f19241h = minusOneSwitch;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f19240e;
        MinusOneSwitch minusOneSwitch = this.f19241h;
        switch (i6) {
            case 0:
                ViewDataBinding viewDataBindingFindBinding = DataBindingUtil.findBinding(minusOneSwitch);
                gi.k.j(viewDataBindingFindBinding);
                return (kf.g) viewDataBindingFindBinding;
            case 1:
                SwitchCompat switchCompat = minusOneSwitch.getBinding().f16497e;
                gi.k.l(switchCompat, "binding.minusOneSwitch");
                return switchCompat;
            default:
                WorkspaceViewModel workspaceViewModel = minusOneSwitch.getBinding().f16499i;
                gi.k.k(workspaceViewModel, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel");
                return workspaceViewModel;
        }
    }
}
