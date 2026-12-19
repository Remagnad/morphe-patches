package ef;

import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.common.widget.BaseData;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListExpandCell;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListExpandCellPreview;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetExpandViewModel;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class k extends ViewDataBinding {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final /* synthetic */ int f9782p = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ListExpandCell f9783e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final TextView f9784h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ImageView f9785i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final TextView f9786j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ListExpandCellPreview f9787k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final TextView f9788l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public BaseData f9789m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public WidgetListViewModel f9790n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public WidgetExpandViewModel f9791o;

    public k(Object obj, View view, ListExpandCell listExpandCell, TextView textView, ImageView imageView, TextView textView2, ListExpandCellPreview listExpandCellPreview, TextView textView3) {
        super(obj, view, 0);
        this.f9783e = listExpandCell;
        this.f9784h = textView;
        this.f9785i = imageView;
        this.f9786j = textView2;
        this.f9787k = listExpandCellPreview;
        this.f9788l = textView3;
    }

    public final WidgetExpandViewModel c() {
        return this.f9791o;
    }

    public abstract void d(BaseData baseData);

    public abstract void e(WidgetExpandViewModel widgetExpandViewModel);

    public abstract void f(WidgetListViewModel widgetListViewModel);
}
