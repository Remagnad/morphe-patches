package ec;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatContainer;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HotseatContainer f9665e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HotseatCellLayout f9666h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public HotseatViewModel f9667i;

    public a(Object obj, View view, HotseatContainer hotseatContainer, HotseatCellLayout hotseatCellLayout) {
        super(obj, view, 8);
        this.f9665e = hotseatContainer;
        this.f9666h = hotseatCellLayout;
    }

    public abstract void c(HotseatViewModel hotseatViewModel);
}
