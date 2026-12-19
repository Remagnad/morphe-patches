package d9;

import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.search.ui.honeypot.presentation.content.ContrastTextView;

/* JADX INFO: loaded from: classes.dex */
public abstract class r0 extends ViewDataBinding {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final /* synthetic */ int f8563l = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ImageView f8564e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final LinearLayout f8565h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ContrastTextView f8566i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ContrastTextView f8567j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public u9.c f8568k;

    public r0(Object obj, View view, ImageView imageView, LinearLayout linearLayout, ContrastTextView contrastTextView, ContrastTextView contrastTextView2) {
        super(obj, view, 1);
        this.f8564e = imageView;
        this.f8565h = linearLayout;
        this.f8566i = contrastTextView;
        this.f8567j = contrastTextView2;
    }

    public abstract void c(u9.c cVar);
}
