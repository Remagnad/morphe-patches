package com.samsung.app.honeyspace.edge.cocktailsettings.search;

import android.content.Context;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import com.google.android.material.chip.ChipGroup;
import com.sec.android.app.launcher.R;
import hi.a;
import qj.i;
import sj.h;

/* JADX INFO: loaded from: classes2.dex */
public class HistoryView extends LinearLayout {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public h f7953e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ScrollView f7954h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ViewGroup f7955i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ChipGroup f7956j;

    public HistoryView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        View viewInflate = LayoutInflater.from(getContext()).inflate(R.layout.history_layout, this);
        this.f7955i = (ViewGroup) viewInflate.findViewById(R.id.history_container);
        this.f7954h = (ScrollView) viewInflate.findViewById(R.id.no_recent_searches);
        this.f7956j = (ChipGroup) viewInflate.findViewById(R.id.chip_group);
        ViewGroup viewGroup = (ViewGroup) viewInflate.findViewById(R.id.chip_clear_all);
        viewGroup.setOnClickListener(new i(1, this));
        a.U0((TextView) viewGroup.findViewById(R.id.clear_all_tv), a.C0(getResources().getConfiguration()));
    }

    public void setListener(h hVar) {
        this.f7953e = hVar;
    }
}
