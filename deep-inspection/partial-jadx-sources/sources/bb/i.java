package bb;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.common.FastRecyclerViewModel;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderCellLayout;
import hb.i0;

/* JADX INFO: loaded from: classes2.dex */
public abstract class i extends ViewDataBinding {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final /* synthetic */ int f3691k = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final OpenFolderCellLayout f3692e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public i0 f3693h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public FastRecyclerViewModel f3694i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Integer f3695j;

    public i(Object obj, View view, OpenFolderCellLayout openFolderCellLayout) {
        super(obj, view, 0);
        this.f3692e = openFolderCellLayout;
    }
}
