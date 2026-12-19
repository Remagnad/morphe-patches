package ef;

import android.view.View;
import androidx.core.widget.NestedScrollView;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListExpandContainer;

/* JADX INFO: loaded from: classes2.dex */
public abstract class e extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final i f9733e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ListExpandContainer f9734h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final NestedScrollView f9735i;

    public e(Object obj, View view, i iVar, ListExpandContainer listExpandContainer, NestedScrollView nestedScrollView) {
        super(obj, view, 1);
        this.f9733e = iVar;
        this.f9734h = listExpandContainer;
        this.f9735i = nestedScrollView;
    }
}
