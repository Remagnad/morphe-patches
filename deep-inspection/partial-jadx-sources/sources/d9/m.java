package d9;

import android.view.View;
import android.widget.RelativeLayout;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.search.ui.honeypot.presentation.content.animatable.AnimatableRecyclerView;

/* JADX INFO: loaded from: classes.dex */
public abstract class m extends ViewDataBinding {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final /* synthetic */ int f8513k = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final RelativeLayout f8514e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final i f8515h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final k f8516i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final AnimatableRecyclerView f8517j;

    public m(Object obj, View view, RelativeLayout relativeLayout, i iVar, k kVar, AnimatableRecyclerView animatableRecyclerView) {
        super(obj, view, 2);
        this.f8514e = relativeLayout;
        this.f8515h = iVar;
        this.f8516i = kVar;
        this.f8517j = animatableRecyclerView;
    }
}
