package com.google.android.material.datepicker;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.TextView;
import com.sec.android.app.launcher.R;
import java.util.Calendar;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class f extends BaseAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Calendar f5166e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f5167h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f5168i;

    public f() {
        Calendar calendarC = r.c(null);
        this.f5166e = calendarC;
        this.f5167h = calendarC.getMaximum(7);
        this.f5168i = calendarC.getFirstDayOfWeek();
    }

    @Override // android.widget.Adapter
    public final int getCount() {
        return this.f5167h;
    }

    @Override // android.widget.Adapter
    public final Object getItem(int i6) {
        int i10 = this.f5167h;
        if (i6 >= i10) {
            return null;
        }
        int i11 = i6 + this.f5168i;
        if (i11 > i10) {
            i11 -= i10;
        }
        return Integer.valueOf(i11);
    }

    @Override // android.widget.Adapter
    public final long getItemId(int i6) {
        return 0L;
    }

    @Override // android.widget.Adapter
    public final View getView(int i6, View view, ViewGroup viewGroup) {
        TextView textView = (TextView) view;
        if (view == null) {
            textView = (TextView) LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.mtrl_calendar_day_of_week, viewGroup, false);
        }
        int i10 = i6 + this.f5168i;
        int i11 = this.f5167h;
        if (i10 > i11) {
            i10 -= i11;
        }
        Calendar calendar = this.f5166e;
        calendar.set(7, i10);
        textView.setText(calendar.getDisplayName(7, 4, textView.getResources().getConfiguration().locale));
        textView.setContentDescription(String.format(viewGroup.getContext().getString(R.string.mtrl_picker_day_of_week_column_header), calendar.getDisplayName(7, 2, Locale.getDefault())));
        return textView;
    }

    public f(int i6) {
        Calendar calendarC = r.c(null);
        this.f5166e = calendarC;
        this.f5167h = calendarC.getMaximum(7);
        this.f5168i = i6;
    }
}
