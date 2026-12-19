package d9;

import android.view.View;
import android.widget.ProgressBar;
import androidx.cardview.widget.CardView;
import androidx.databinding.ViewDataBinding;

/* JADX INFO: loaded from: classes.dex */
public abstract class n1 extends ViewDataBinding {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final /* synthetic */ int f8532j = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final CardView f8533e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ProgressBar f8534h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final View f8535i;

    public n1(Object obj, View view, CardView cardView, ProgressBar progressBar, View view2) {
        super(obj, view, 0);
        this.f8533e = cardView;
        this.f8534h = progressBar;
        this.f8535i = view2;
    }
}
