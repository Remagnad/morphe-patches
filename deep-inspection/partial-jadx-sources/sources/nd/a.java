package nd;

import android.view.View;
import android.widget.LinearLayout;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.honeypots.suggestedapps.viewmodel.SuggestedAppsViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final CellLayout f18168e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final LinearLayout f18169h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public SuggestedAppsViewModel f18170i;

    public a(Object obj, View view, CellLayout cellLayout, LinearLayout linearLayout) {
        super(obj, view, 1);
        this.f18168e = cellLayout;
        this.f18169h = linearLayout;
    }

    public abstract void c(SuggestedAppsViewModel suggestedAppsViewModel);
}
