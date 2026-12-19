package com.google.android.material.datepicker;

import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.recyclerview.widget.t2;
import com.sec.android.app.launcher.R;
import java.util.WeakHashMap;
import y0.g0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class o extends t2 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final TextView f5192e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final MaterialCalendarGridView f5193h;

    public o(LinearLayout linearLayout, boolean z2) {
        super(linearLayout);
        TextView textView = (TextView) linearLayout.findViewById(R.id.month_title);
        this.f5192e = textView;
        WeakHashMap weakHashMap = y0.f25901a;
        new g0(R.id.tag_accessibility_heading, 3).c(textView, Boolean.TRUE);
        this.f5193h = (MaterialCalendarGridView) linearLayout.findViewById(R.id.month_grid);
        if (z2) {
            return;
        }
        textView.setVisibility(8);
    }
}
