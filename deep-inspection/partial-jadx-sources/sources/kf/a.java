package kf;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.ui.common.util.VibratorUtil;
import com.honeyspace.ui.honeypots.workspace.presentation.DeletePageLayout;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final DeletePageLayout f16467e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final View f16468h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final View f16469i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public WorkspaceViewModel f16470j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public WorkspaceFastRecyclerViewModel f16471k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public HoneySharedData f16472l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public VibratorUtil f16473m;

    public a(Object obj, View view, DeletePageLayout deletePageLayout, View view2, View view3) {
        super(obj, view, 2);
        this.f16467e = deletePageLayout;
        this.f16468h = view2;
        this.f16469i = view3;
    }

    public abstract void c(WorkspaceViewModel workspaceViewModel);
}
