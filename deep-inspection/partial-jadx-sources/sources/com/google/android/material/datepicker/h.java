package com.google.android.material.datepicker;

import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.p2;
import androidx.recyclerview.widget.t0;

/* JADX INFO: loaded from: classes.dex */
public final class h extends LinearLayoutManager {
    public final /* synthetic */ int L;
    public final /* synthetic */ MaterialCalendar M;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(MaterialCalendar materialCalendar, int i6, int i10) {
        super(i6, false);
        this.M = materialCalendar;
        this.L = i10;
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.x1
    public final void G0(RecyclerView recyclerView, p2 p2Var, int i6) {
        t0 t0Var = new t0(this, recyclerView.getContext(), 2);
        t0Var.f3461a = i6;
        H0(t0Var);
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager
    public final void J0(p2 p2Var, int[] iArr) {
        int i6 = this.L;
        MaterialCalendar materialCalendar = this.M;
        if (i6 == 0) {
            iArr[0] = materialCalendar.f5127n.getWidth();
            iArr[1] = materialCalendar.f5127n.getWidth();
        } else {
            iArr[0] = materialCalendar.f5127n.getHeight();
            iArr[1] = materialCalendar.f5127n.getHeight();
        }
    }
}
