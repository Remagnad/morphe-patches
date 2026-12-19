package bb;

import android.view.View;
import android.widget.ImageView;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewStubProxy;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.ui.common.FastRecyclerViewModel;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderColorButton;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderFRView;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFullFolderContainer;
import hb.i0;

/* JADX INFO: loaded from: classes2.dex */
public abstract class q extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ImageView f3714e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ViewStubProxy f3715h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ViewStubProxy f3716i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final OpenFolderColorButton f3717j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final OpenFullFolderContainer f3718k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final OpenFolderFRView f3719l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ViewStubProxy f3720m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final o f3721n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final ViewStubProxy f3722o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final ViewStubProxy f3723p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public i0 f3724q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public FastRecyclerViewModel f3725r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public FolderItem f3726s;

    public q(Object obj, View view, ImageView imageView, ViewStubProxy viewStubProxy, ViewStubProxy viewStubProxy2, OpenFolderColorButton openFolderColorButton, OpenFullFolderContainer openFullFolderContainer, OpenFolderFRView openFolderFRView, ViewStubProxy viewStubProxy3, o oVar, ViewStubProxy viewStubProxy4, ViewStubProxy viewStubProxy5) {
        super(obj, view, 3);
        this.f3714e = imageView;
        this.f3715h = viewStubProxy;
        this.f3716i = viewStubProxy2;
        this.f3717j = openFolderColorButton;
        this.f3718k = openFullFolderContainer;
        this.f3719l = openFolderFRView;
        this.f3720m = viewStubProxy3;
        this.f3721n = oVar;
        this.f3722o = viewStubProxy4;
        this.f3723p = viewStubProxy5;
    }

    public abstract void c(FastRecyclerViewModel fastRecyclerViewModel);

    public abstract void d(FolderItem folderItem);

    public abstract void e(i0 i0Var);
}
