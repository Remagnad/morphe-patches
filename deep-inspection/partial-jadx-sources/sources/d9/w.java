package d9;

import android.view.View;
import androidx.cardview.widget.CardView;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.search.ui.honeypot.presentation.content.animatable.EnterAnimateRecyclerView;

/* JADX INFO: loaded from: classes.dex */
public abstract class w extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final EnterAnimateRecyclerView f8597e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CardView f8598h;

    public w(Object obj, View view, EnterAnimateRecyclerView enterAnimateRecyclerView, CardView cardView) {
        super(obj, view, 0);
        this.f8597e = enterAnimateRecyclerView;
        this.f8598h = cardView;
    }
}
