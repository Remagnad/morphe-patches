package com.google.android.material.datepicker;

import android.view.LayoutInflater;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.recyclerview.widget.k1;
import androidx.recyclerview.widget.t2;
import com.sec.android.app.launcher.R;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class u extends k1 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final MaterialCalendar f5202e;

    public u(MaterialCalendar materialCalendar) {
        this.f5202e = materialCalendar;
    }

    @Override // androidx.recyclerview.widget.k1
    public final int getItemCount() {
        return this.f5202e.f5122i.f5163l;
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onBindViewHolder(t2 t2Var, int i6) {
        t tVar = (t) t2Var;
        MaterialCalendar materialCalendar = this.f5202e;
        int i10 = materialCalendar.f5122i.f5158e.f5180i + i6;
        String string = tVar.f5201e.getContext().getString(R.string.mtrl_picker_navigate_to_year_description);
        String str = String.format(Locale.getDefault(), "%d", Integer.valueOf(i10));
        TextView textView = tVar.f5201e;
        textView.setText(str);
        textView.setContentDescription(String.format(string, Integer.valueOf(i10)));
        android.support.v4.media.u uVar = materialCalendar.f5125l;
        if (r.b().get(1) == i10) {
            Object obj = uVar.f629f;
        } else {
            Object obj2 = uVar.f627d;
        }
        throw null;
    }

    @Override // androidx.recyclerview.widget.k1
    public final t2 onCreateViewHolder(ViewGroup viewGroup, int i6) {
        return new t((TextView) LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.mtrl_calendar_year, viewGroup, false));
    }
}
