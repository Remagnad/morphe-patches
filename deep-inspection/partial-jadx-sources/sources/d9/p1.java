package d9;

import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.search.ui.honeypot.presentation.content.ContrastTextView;

/* JADX INFO: loaded from: classes.dex */
public abstract class p1 extends ViewDataBinding {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final /* synthetic */ int f8549l = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final TextView f8550e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ContrastTextView f8551h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ImageView f8552i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ContrastTextView f8553j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public u9.c f8554k;

    public p1(Object obj, View view, TextView textView, ContrastTextView contrastTextView, ImageView imageView, ContrastTextView contrastTextView2) {
        super(obj, view, 1);
        this.f8550e = textView;
        this.f8551h = contrastTextView;
        this.f8552i = imageView;
        this.f8553j = contrastTextView2;
    }

    public abstract void c(u9.c cVar);
}
