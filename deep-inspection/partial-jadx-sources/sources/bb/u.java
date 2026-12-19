package bb;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.folder.presentation.OpenPopupFolderTitle;
import hb.i0;

/* JADX INFO: loaded from: classes2.dex */
public abstract class u extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final OpenPopupFolderTitle f3745e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public i0 f3746h;

    public u(Object obj, View view, OpenPopupFolderTitle openPopupFolderTitle) {
        super(obj, view, 1);
        this.f3745e = openPopupFolderTitle;
    }

    public abstract void c(i0 i0Var);
}
