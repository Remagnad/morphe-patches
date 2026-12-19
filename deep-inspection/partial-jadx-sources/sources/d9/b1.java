package d9;

import android.view.View;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.search.ui.honeypot.presentation.content.ContrastTextView;

/* JADX INFO: loaded from: classes.dex */
public abstract class b1 extends ViewDataBinding {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final /* synthetic */ int f8405p = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final RelativeLayout f8406e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ImageView f8407h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ContrastTextView f8408i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final TextView f8409j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final TextView f8410k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final TextView f8411l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ContrastTextView f8412m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final RelativeLayout f8413n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public u9.c f8414o;

    public b1(Object obj, View view, RelativeLayout relativeLayout, ImageView imageView, ContrastTextView contrastTextView, TextView textView, TextView textView2, TextView textView3, ContrastTextView contrastTextView2, RelativeLayout relativeLayout2) {
        super(obj, view, 0);
        this.f8406e = relativeLayout;
        this.f8407h = imageView;
        this.f8408i = contrastTextView;
        this.f8409j = textView;
        this.f8410k = textView2;
        this.f8411l = textView3;
        this.f8412m = contrastTextView2;
        this.f8413n = relativeLayout2;
    }

    public abstract void c(u9.c cVar);
}
