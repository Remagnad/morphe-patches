package kf;

import android.view.View;
import android.widget.Button;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatRadioButton;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.common.minusonepage.ResourceData;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class e extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final TextView f16485e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final TextView f16486h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final View f16487i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final AppCompatRadioButton f16488j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Button f16489k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public ResourceData f16490l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public WorkspaceViewModel f16491m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public WorkspaceFastRecyclerViewModel f16492n;

    public e(Object obj, View view, TextView textView, TextView textView2, View view2, AppCompatRadioButton appCompatRadioButton, Button button) {
        super(obj, view, 1);
        this.f16485e = textView;
        this.f16486h = textView2;
        this.f16487i = view2;
        this.f16488j = appCompatRadioButton;
        this.f16489k = button;
    }

    public abstract void c(ResourceData resourceData);

    public abstract void d(WorkspaceViewModel workspaceViewModel);
}
