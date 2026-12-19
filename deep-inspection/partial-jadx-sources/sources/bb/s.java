package bb;

import android.view.View;
import android.widget.ImageView;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewStubProxy;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.ui.common.FastRecyclerViewModel;
import com.honeyspace.ui.honeypots.folder.presentation.BlurBackground;
import com.honeyspace.ui.honeypots.folder.presentation.ColorBackground;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderColorButton;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderFRView;
import com.honeyspace.ui.honeypots.folder.presentation.OpenPopupFolderContainer;
import hb.i0;

/* JADX INFO: loaded from: classes2.dex */
public abstract class s extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ImageView f3730e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final BlurBackground f3731h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ColorBackground f3732i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final OpenFolderColorButton f3733j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final OpenPopupFolderContainer f3734k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final OpenFolderFRView f3735l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ViewStubProxy f3736m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final u f3737n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final ViewStubProxy f3738o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public i0 f3739p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public FastRecyclerViewModel f3740q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public FolderItem f3741r;

    public s(Object obj, View view, ImageView imageView, BlurBackground blurBackground, ColorBackground colorBackground, OpenFolderColorButton openFolderColorButton, OpenPopupFolderContainer openPopupFolderContainer, OpenFolderFRView openFolderFRView, ViewStubProxy viewStubProxy, u uVar, ViewStubProxy viewStubProxy2) {
        super(obj, view, 3);
        this.f3730e = imageView;
        this.f3731h = blurBackground;
        this.f3732i = colorBackground;
        this.f3733j = openFolderColorButton;
        this.f3734k = openPopupFolderContainer;
        this.f3735l = openFolderFRView;
        this.f3736m = viewStubProxy;
        this.f3737n = uVar;
        this.f3738o = viewStubProxy2;
    }

    public abstract void c(FastRecyclerViewModel fastRecyclerViewModel);

    public abstract void d(i0 i0Var);
}
