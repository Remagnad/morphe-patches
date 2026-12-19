package rb;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.homescreen.droptargetbar.CancelDropTarget;
import com.honeyspace.ui.honeypots.homescreen.droptargetbar.CancelDropTargetBar;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a extends ViewDataBinding {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final /* synthetic */ int f21569i = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final CancelDropTarget f21570e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CancelDropTargetBar f21571h;

    public a(Object obj, View view, CancelDropTarget cancelDropTarget, CancelDropTargetBar cancelDropTargetBar) {
        super(obj, view, 0);
        this.f21570e = cancelDropTarget;
        this.f21571h = cancelDropTargetBar;
    }
}
