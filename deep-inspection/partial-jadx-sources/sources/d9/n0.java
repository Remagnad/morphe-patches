package d9;

import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.search.ui.honeypot.presentation.content.ContrastTextView;

/* JADX INFO: loaded from: classes.dex */
public abstract class n0 extends ViewDataBinding {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final /* synthetic */ int f8526l = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ImageView f8527e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final LinearLayout f8528h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ContrastTextView f8529i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ContrastTextView f8530j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public u9.c f8531k;

    public n0(Object obj, View view, ImageView imageView, LinearLayout linearLayout, ContrastTextView contrastTextView, ContrastTextView contrastTextView2) {
        super(obj, view, 1);
        this.f8527e = imageView;
        this.f8528h = linearLayout;
        this.f8529i = contrastTextView;
        this.f8530j = contrastTextView2;
    }

    public abstract void c(u9.c cVar);
}
