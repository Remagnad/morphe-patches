package com.google.android.material.datepicker;

import android.text.format.DateUtils;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.c2;
import com.google.android.material.button.MaterialButton;
import java.util.Calendar;

/* JADX INFO: loaded from: classes.dex */
public final class i extends c2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ p f5171a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ MaterialButton f5172b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ MaterialCalendar f5173c;

    public i(MaterialCalendar materialCalendar, p pVar, MaterialButton materialButton) {
        this.f5173c = materialCalendar;
        this.f5171a = pVar;
        this.f5172b = materialButton;
    }

    @Override // androidx.recyclerview.widget.c2
    public final void a(RecyclerView recyclerView, int i6) {
        if (i6 == 0) {
            recyclerView.announceForAccessibility(this.f5172b.getText());
        }
    }

    @Override // androidx.recyclerview.widget.c2
    public final void b(RecyclerView recyclerView, int i6, int i10) {
        MaterialCalendar materialCalendar = this.f5173c;
        int iT0 = i6 < 0 ? ((LinearLayoutManager) materialCalendar.f5127n.getLayoutManager()).T0() : ((LinearLayoutManager) materialCalendar.f5127n.getLayoutManager()).V0();
        p pVar = this.f5171a;
        Calendar calendarA = r.a(pVar.f5194e.f5158e.f5178e);
        calendarA.add(2, iT0);
        materialCalendar.f5123j = new l(calendarA);
        Calendar calendarA2 = r.a(pVar.f5194e.f5158e.f5178e);
        calendarA2.add(2, iT0);
        calendarA2.set(5, 1);
        Calendar calendarA3 = r.a(calendarA2);
        calendarA3.get(2);
        calendarA3.get(1);
        calendarA3.getMaximum(7);
        calendarA3.getActualMaximum(5);
        calendarA3.getTimeInMillis();
        this.f5172b.setText(DateUtils.formatDateTime(null, calendarA3.getTimeInMillis(), 8228));
    }
}
