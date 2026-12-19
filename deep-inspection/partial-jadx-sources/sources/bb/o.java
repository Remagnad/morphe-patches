package bb;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderTitle;
import hb.i0;

/* JADX INFO: loaded from: classes2.dex */
public abstract class o extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final OpenFolderTitle f3711e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public i0 f3712h;

    public o(Object obj, View view, OpenFolderTitle openFolderTitle) {
        super(obj, view, 1);
        this.f3711e = openFolderTitle;
    }

    public abstract void c(i0 i0Var);
}
