package d9;

import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.search.ui.honeypot.presentation.content.AppLabelTextView;

/* JADX INFO: loaded from: classes.dex */
public abstract class c extends ViewDataBinding {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final /* synthetic */ int f8415k = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ImageView f8416e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final AppLabelTextView f8417h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final LinearLayout f8418i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public u9.c f8419j;

    public c(Object obj, View view, ImageView imageView, AppLabelTextView appLabelTextView, LinearLayout linearLayout) {
        super(obj, view, 0);
        this.f8416e = imageView;
        this.f8417h = appLabelTextView;
        this.f8418i = linearLayout;
    }

    public abstract void c(u9.c cVar);
}
