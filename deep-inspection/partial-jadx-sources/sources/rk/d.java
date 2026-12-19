package rk;

import android.content.Context;
import android.view.View;
import androidx.recyclerview.widget.t2;
import com.samsung.app.honeyspace.edge.appsedge.common.ui.TabStrip;
import com.samsung.app.honeyspace.edge.fromrecent.presentation.FromRecentTextView;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends t2 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f21799e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public FromRecentTextView f21800h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(Context context, View view, int i6) {
        super(view);
        k.m(context, "context");
        this.f21799e = context;
        ((TabStrip) view.findViewById(R.id.tab)).setDividerColor(context.getResources().getColor(R.color.section_color, null));
        View viewFindViewById = view.findViewById(R.id.section_title);
        k.l(viewFindViewById, "view.findViewById(R.id.section_title)");
        FromRecentTextView fromRecentTextView = (FromRecentTextView) viewFindViewById;
        this.f21800h = fromRecentTextView;
        float dimension = context.getResources().getDimension(R.dimen.section_title_text_size);
        float f10 = context.getResources().getConfiguration().fontScale;
        fromRecentTextView.setTextSize(0, dimension * (f10 > 1.3f ? 1.3f : f10));
        FromRecentTextView fromRecentTextView2 = this.f21800h;
        if (fromRecentTextView2 == null) {
            k.Z("textView");
            throw null;
        }
        if (i6 == 0) {
            fromRecentTextView2.setText(fromRecentTextView2.getContext().getResources().getString(R.string.recent_apps));
            FromRecentTextView fromRecentTextView3 = this.f21800h;
            if (fromRecentTextView3 != null) {
                fromRecentTextView3.setVisibility(0);
                return;
            } else {
                k.Z("textView");
                throw null;
            }
        }
        if (i6 != 3) {
            fromRecentTextView2.setVisibility(8);
            return;
        }
        fromRecentTextView2.setText(fromRecentTextView2.getContext().getResources().getString(R.string.most_used_apps));
        FromRecentTextView fromRecentTextView4 = this.f21800h;
        if (fromRecentTextView4 != null) {
            fromRecentTextView4.setVisibility(0);
        } else {
            k.Z("textView");
            throw null;
        }
    }
}
