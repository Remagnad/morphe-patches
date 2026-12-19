package com.google.android.material.datepicker;

import android.view.View;
import android.widget.AdapterView;

/* JADX INFO: loaded from: classes.dex */
public final class n implements AdapterView.OnItemClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ MaterialCalendarGridView f5190e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ p f5191h;

    public n(p pVar, MaterialCalendarGridView materialCalendarGridView) {
        this.f5191h = pVar;
        this.f5190e = materialCalendarGridView;
    }

    @Override // android.widget.AdapterView.OnItemClickListener
    public final void onItemClick(AdapterView adapterView, View view, int i6, long j10) {
        MaterialCalendarGridView materialCalendarGridView = this.f5190e;
        m adapter = materialCalendarGridView.getAdapter();
        if (i6 >= adapter.a() && i6 <= (adapter.a() + adapter.f5187e.f5182k) + (-1)) {
            if (materialCalendarGridView.getAdapter().getItem(i6).longValue() >= ((e) ((MaterialCalendar) this.f5191h.f5195h.f10108h).f5122i.f5160i).f5165e) {
                throw null;
            }
        }
    }
}
