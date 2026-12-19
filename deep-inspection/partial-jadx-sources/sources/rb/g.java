package rb;

import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.homescreen.viewmodel.HomeGridViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class g extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final LinearLayout f21585e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final TextView f21586h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public String f21587i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public HomeGridViewModel f21588j;

    public g(Object obj, View view, LinearLayout linearLayout, TextView textView) {
        super(obj, view, 2);
        this.f21585e = linearLayout;
        this.f21586h = textView;
    }

    public abstract void c(String str);

    public abstract void d(HomeGridViewModel homeGridViewModel);
}
