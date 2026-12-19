package d9;

import android.view.View;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.databinding.ViewDataBinding;

/* JADX INFO: loaded from: classes.dex */
public abstract class i extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final RelativeLayout f8462e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final TextView f8463h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public t9.a f8464i;

    public i(Object obj, View view, RelativeLayout relativeLayout, TextView textView) {
        super(obj, view, 0);
        this.f8462e = relativeLayout;
        this.f8463h = textView;
    }

    public abstract void c(t9.a aVar);
}
