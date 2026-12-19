package bb;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.folder.presentation.BlurBackground;
import com.honeyspace.ui.honeypots.folder.presentation.DialogFolderContainer;
import hb.i0;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final BlurBackground f3677e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final DialogFolderContainer f3678h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final View f3679i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public i0 f3680j;

    public a(Object obj, View view, BlurBackground blurBackground, DialogFolderContainer dialogFolderContainer, View view2) {
        super(obj, view, 0);
        this.f3677e = blurBackground;
        this.f3678h = dialogFolderContainer;
        this.f3679i = view2;
    }

    public abstract void c(i0 i0Var);
}
