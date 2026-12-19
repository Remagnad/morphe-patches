package xe;

import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.common.iconview.IconView;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a extends ViewDataBinding {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final /* synthetic */ int f25615n = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ImageView f25616e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final LinearLayout f25617h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final IconView f25618i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final TextView f25619j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ConstraintLayout f25620k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public ye.a f25621l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public af.a f25622m;

    public a(Object obj, View view, ImageView imageView, LinearLayout linearLayout, IconView iconView, TextView textView, ConstraintLayout constraintLayout) {
        super(obj, view, 0);
        this.f25616e = imageView;
        this.f25617h = linearLayout;
        this.f25618i = iconView;
        this.f25619j = textView;
        this.f25620k = constraintLayout;
    }

    public abstract void c(ye.a aVar);
}
