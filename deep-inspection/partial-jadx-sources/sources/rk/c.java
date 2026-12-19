package rk;

import android.content.Context;
import android.view.View;
import androidx.recyclerview.widget.t2;
import com.samsung.app.honeyspace.edge.fromrecent.presentation.FromRecentTextView;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends t2 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f21797e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public FromRecentTextView f21798h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(Context context, View view) {
        super(view);
        k.m(context, "context");
        this.f21797e = context;
        View viewFindViewById = view.findViewById(R.id.no_item_text_view);
        k.l(viewFindViewById, "view.findViewById(R.id.no_item_text_view)");
        FromRecentTextView fromRecentTextView = (FromRecentTextView) viewFindViewById;
        this.f21798h = fromRecentTextView;
        float dimension = context.getResources().getDimension(R.dimen.no_items_text_size);
        float f10 = context.getResources().getConfiguration().fontScale;
        fromRecentTextView.setTextSize(0, dimension * (f10 > 1.3f ? 1.3f : f10));
    }
}
