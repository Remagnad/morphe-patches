package oa;

import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.appscreen.viewmodel.ScreenGridViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class g extends ViewDataBinding {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final /* synthetic */ int f18787m = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final LinearLayout f18788e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final LinearLayout f18789h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Button f18790i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Button f18791j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final LinearLayout f18792k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public ScreenGridViewModel f18793l;

    public g(Object obj, View view, LinearLayout linearLayout, LinearLayout linearLayout2, Button button, Button button2, LinearLayout linearLayout3) {
        super(obj, view, 1);
        this.f18788e = linearLayout;
        this.f18789h = linearLayout2;
        this.f18790i = button;
        this.f18791j = button2;
        this.f18792k = linearLayout3;
    }

    public abstract void c(ScreenGridViewModel screenGridViewModel);
}
