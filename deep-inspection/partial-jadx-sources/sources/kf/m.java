package kf;

import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.common.databinding.PageIndicatorBinding;
import com.honeyspace.ui.common.pagereorder.PageReorder;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceContainer;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class m extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ImageView f16522e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final FrameLayout f16523h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final View f16524i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final WorkspaceFastRecyclerView f16525j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final PageIndicatorBinding f16526k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final WorkspaceContainer f16527l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public WorkspaceViewModel f16528m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public WorkspaceFastRecyclerViewModel f16529n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public PageReorder f16530o;

    public m(Object obj, View view, ImageView imageView, FrameLayout frameLayout, View view2, WorkspaceFastRecyclerView workspaceFastRecyclerView, PageIndicatorBinding pageIndicatorBinding, WorkspaceContainer workspaceContainer) {
        super(obj, view, 13);
        this.f16522e = imageView;
        this.f16523h = frameLayout;
        this.f16524i = view2;
        this.f16525j = workspaceFastRecyclerView;
        this.f16526k = pageIndicatorBinding;
        this.f16527l = workspaceContainer;
    }

    public abstract void c(WorkspaceViewModel workspaceViewModel);

    public abstract void d(WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel);
}
