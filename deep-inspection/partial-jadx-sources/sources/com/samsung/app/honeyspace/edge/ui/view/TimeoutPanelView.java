package com.samsung.app.honeyspace.edge.ui.view;

import android.content.Context;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.TextView;
import com.samsung.android.cocktailbar.Cocktail;
import com.samsung.app.honeyspace.edge.ui.panel.RoundedPanelView;
import com.sec.android.app.launcher.R;
import el.e;
import hi.a;
import hk.j;

/* JADX INFO: loaded from: classes2.dex */
public class TimeoutPanelView extends RoundedPanelView {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Cocktail f8101i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final e f8102j;

    public TimeoutPanelView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        e eVar = new e(this, 1);
        this.f8102j = eVar;
        removeAllViews();
        LayoutInflater.from(getContext()).inflate(R.layout.panel_mode_layout, this);
        setOnClickListener(eVar);
        setCocktail(this.f8101i);
    }

    public void setCocktail(Cocktail cocktail) {
        if (cocktail != null) {
            this.f8101i = cocktail;
            View viewFindViewById = findViewById(R.id.panel_mode_root_view);
            int iC = (int) (j.c(getContext()) * 0.036f);
            viewFindViewById.setPadding(iC, 0, iC, 0);
            ((TextView) findViewById(R.id.panel_mode_text)).setText(getContext().getString(R.string.used_all_time, a.v(getContext(), cocktail)));
        }
    }
}
