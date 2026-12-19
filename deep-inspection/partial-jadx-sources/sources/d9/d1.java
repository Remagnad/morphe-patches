package d9;

import android.view.View;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.databinding.ViewDataBinding;

/* JADX INFO: loaded from: classes.dex */
public abstract class d1 extends ViewDataBinding {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final /* synthetic */ int f8432j = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final RelativeLayout f8433e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final TextView f8434h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public u9.c f8435i;

    public d1(Object obj, View view, RelativeLayout relativeLayout, TextView textView) {
        super(obj, view, 0);
        this.f8433e = relativeLayout;
        this.f8434h = textView;
    }

    public abstract void c(u9.c cVar);
}
