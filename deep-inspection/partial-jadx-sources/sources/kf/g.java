package kf;

import android.view.View;
import androidx.appcompat.widget.SwitchCompat;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.workspace.presentation.MinusOneSwitch;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class g extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final SwitchCompat f16497e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final MinusOneSwitch f16498h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public WorkspaceViewModel f16499i;

    public g(Object obj, View view, SwitchCompat switchCompat, MinusOneSwitch minusOneSwitch) {
        super(obj, view, 2);
        this.f16497e = switchCompat;
        this.f16498h = minusOneSwitch;
    }

    public abstract void c(WorkspaceViewModel workspaceViewModel);
}
