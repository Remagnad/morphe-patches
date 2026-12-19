package com.google.android.material.datepicker;

import android.view.View;
import androidx.recyclerview.widget.LinearLayoutManager;
import java.util.Calendar;

/* JADX INFO: loaded from: classes.dex */
public final class j implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f5174e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ p f5175h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ MaterialCalendar f5176i;

    public /* synthetic */ j(MaterialCalendar materialCalendar, p pVar, int i6) {
        this.f5174e = i6;
        this.f5176i = materialCalendar;
        this.f5175h = pVar;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i6 = this.f5174e;
        p pVar = this.f5175h;
        MaterialCalendar materialCalendar = this.f5176i;
        switch (i6) {
            case 0:
                int iT0 = ((LinearLayoutManager) materialCalendar.f5127n.getLayoutManager()).T0() + 1;
                if (iT0 < materialCalendar.f5127n.getAdapter().getItemCount()) {
                    Calendar calendarA = r.a(pVar.f5194e.f5158e.f5178e);
                    calendarA.add(2, iT0);
                    materialCalendar.k(new l(calendarA));
                }
                break;
            default:
                int iV0 = ((LinearLayoutManager) materialCalendar.f5127n.getLayoutManager()).V0() - 1;
                if (iV0 >= 0) {
                    Calendar calendarA2 = r.a(pVar.f5194e.f5158e.f5178e);
                    calendarA2.add(2, iV0);
                    materialCalendar.k(new l(calendarA2));
                }
                break;
        }
    }
}
