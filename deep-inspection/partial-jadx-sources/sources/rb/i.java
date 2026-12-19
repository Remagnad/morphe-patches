package rb;

import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.homescreen.screengrid.ScreenGridPanel;
import com.honeyspace.ui.honeypots.homescreen.viewmodel.HomeGridViewModel;
import com.honeyspace.ui.honeypots.homescreen.viewmodel.HomescreenViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class i extends ViewDataBinding {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final /* synthetic */ int f21591o = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final LinearLayout f21592e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final LinearLayout f21593h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Button f21594i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ScreenGridPanel f21595j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Button f21596k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final LinearLayout f21597l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public HomescreenViewModel f21598m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public HomeGridViewModel f21599n;

    public i(Object obj, View view, LinearLayout linearLayout, LinearLayout linearLayout2, Button button, ScreenGridPanel screenGridPanel, Button button2, LinearLayout linearLayout3) {
        super(obj, view, 5);
        this.f21592e = linearLayout;
        this.f21593h = linearLayout2;
        this.f21594i = button;
        this.f21595j = screenGridPanel;
        this.f21596k = button2;
        this.f21597l = linearLayout3;
    }

    public abstract void c(HomeGridViewModel homeGridViewModel);

    public abstract void d(HomescreenViewModel homescreenViewModel);
}
