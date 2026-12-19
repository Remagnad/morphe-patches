package com.google.android.material.datepicker;

import android.content.res.Resources;
import android.os.Bundle;
import android.view.ContextThemeWrapper;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.GridView;
import android.widget.ListAdapter;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.b1;
import com.google.android.material.button.MaterialButton;
import com.sec.android.app.launcher.R;
import f.u0;
import java.util.Calendar;
import java.util.GregorianCalendar;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class MaterialCalendar<S> extends PickerFragment<S> {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final /* synthetic */ int f5120q = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f5121h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public c f5122i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public l f5123j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f5124k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public android.support.v4.media.u f5125l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public RecyclerView f5126m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public RecyclerView f5127n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public View f5128o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public View f5129p;

    public final void k(l lVar) {
        l lVar2 = ((p) this.f5127n.getAdapter()).f5194e.f5158e;
        Calendar calendar = lVar2.f5178e;
        if (!(calendar instanceof GregorianCalendar)) {
            throw new IllegalArgumentException("Only Gregorian calendars are supported.");
        }
        int i6 = lVar.f5180i;
        int i10 = lVar2.f5180i;
        int i11 = lVar.f5179h;
        int i12 = lVar2.f5179h;
        int i13 = (i11 - i12) + ((i6 - i10) * 12);
        l lVar3 = this.f5123j;
        if (!(calendar instanceof GregorianCalendar)) {
            throw new IllegalArgumentException("Only Gregorian calendars are supported.");
        }
        int i14 = i13 - ((lVar3.f5179h - i12) + ((lVar3.f5180i - i10) * 12));
        boolean z2 = Math.abs(i14) > 3;
        boolean z3 = i14 > 0;
        this.f5123j = lVar;
        if (z2 && z3) {
            this.f5127n.scrollToPosition(i13 - 3);
            this.f5127n.post(new w3.q(this, i13));
        } else if (!z2) {
            this.f5127n.post(new w3.q(this, i13));
        } else {
            this.f5127n.scrollToPosition(i13 + 3);
            this.f5127n.post(new w3.q(this, i13));
        }
    }

    public final void l(int i6) {
        this.f5124k = i6;
        if (i6 == 2) {
            this.f5126m.getLayoutManager().w0(this.f5123j.f5180i - ((u) this.f5126m.getAdapter()).f5202e.f5122i.f5158e.f5180i);
            this.f5128o.setVisibility(0);
            this.f5129p.setVisibility(8);
            return;
        }
        if (i6 == 1) {
            this.f5128o.setVisibility(8);
            this.f5129p.setVisibility(0);
            k(this.f5123j);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (bundle == null) {
            bundle = getArguments();
        }
        this.f5121h = bundle.getInt("THEME_RES_ID_KEY");
        this.f5122i = (c) bundle.getParcelable("CALENDAR_CONSTRAINTS_KEY");
        this.f5123j = (l) bundle.getParcelable("CURRENT_MONTH_KEY");
    }

    @Override // androidx.fragment.app.Fragment
    public final View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        int i6;
        int i10;
        ContextThemeWrapper contextThemeWrapper = new ContextThemeWrapper(getContext(), this.f5121h);
        int i11 = 1;
        this.f5125l = new android.support.v4.media.u(contextThemeWrapper, 1);
        LayoutInflater layoutInflaterCloneInContext = layoutInflater.cloneInContext(contextThemeWrapper);
        l lVar = this.f5122i.f5158e;
        int i12 = 0;
        if (MaterialDatePicker.n(contextThemeWrapper)) {
            i6 = R.layout.mtrl_calendar_vertical;
            i10 = 1;
        } else {
            i6 = R.layout.mtrl_calendar_horizontal;
            i10 = 0;
        }
        View viewInflate = layoutInflaterCloneInContext.inflate(i6, viewGroup, false);
        Resources resources = requireContext().getResources();
        int dimensionPixelOffset = resources.getDimensionPixelOffset(R.dimen.mtrl_calendar_navigation_bottom_padding) + resources.getDimensionPixelOffset(R.dimen.mtrl_calendar_navigation_top_padding) + resources.getDimensionPixelSize(R.dimen.mtrl_calendar_navigation_height);
        int dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.mtrl_calendar_days_of_week_height);
        int i13 = m.f5185j;
        viewInflate.setMinimumHeight(dimensionPixelOffset + dimensionPixelSize + (resources.getDimensionPixelOffset(R.dimen.mtrl_calendar_month_vertical_padding) * (i13 - 1)) + (resources.getDimensionPixelSize(R.dimen.mtrl_calendar_day_height) * i13) + resources.getDimensionPixelOffset(R.dimen.mtrl_calendar_bottom_padding));
        GridView gridView = (GridView) viewInflate.findViewById(R.id.mtrl_calendar_days_of_week);
        y0.j(gridView, new g(i12, this));
        int i14 = this.f5122i.f5162k;
        gridView.setAdapter((ListAdapter) (i14 > 0 ? new f(i14) : new f()));
        gridView.setNumColumns(lVar.f5181j);
        gridView.setEnabled(false);
        this.f5127n = (RecyclerView) viewInflate.findViewById(R.id.mtrl_calendar_months);
        getContext();
        this.f5127n.setLayoutManager(new h(this, i10, i10));
        this.f5127n.setTag("MONTHS_VIEW_GROUP_TAG");
        p pVar = new p(contextThemeWrapper, this.f5122i, new u0(28, this));
        this.f5127n.setAdapter(pVar);
        int integer = contextThemeWrapper.getResources().getInteger(R.integer.mtrl_calendar_year_selector_span);
        RecyclerView recyclerView = (RecyclerView) viewInflate.findViewById(R.id.mtrl_calendar_year_selector_frame);
        this.f5126m = recyclerView;
        if (recyclerView != null) {
            recyclerView.setHasFixedSize(true);
            this.f5126m.setLayoutManager(new GridLayoutManager(integer, 1, false));
            this.f5126m.setAdapter(new u(this));
            this.f5126m.addItemDecoration(new c2.e(this));
        }
        if (viewInflate.findViewById(R.id.month_navigation_fragment_toggle) != null) {
            MaterialButton materialButton = (MaterialButton) viewInflate.findViewById(R.id.month_navigation_fragment_toggle);
            materialButton.setTag("SELECTOR_TOGGLE_TAG");
            y0.j(materialButton, new g(i11, this));
            MaterialButton materialButton2 = (MaterialButton) viewInflate.findViewById(R.id.month_navigation_previous);
            materialButton2.setTag("NAVIGATION_PREV_TAG");
            MaterialButton materialButton3 = (MaterialButton) viewInflate.findViewById(R.id.month_navigation_next);
            materialButton3.setTag("NAVIGATION_NEXT_TAG");
            this.f5128o = viewInflate.findViewById(R.id.mtrl_calendar_year_selector_frame);
            this.f5129p = viewInflate.findViewById(R.id.mtrl_calendar_day_selector_frame);
            l(1);
            materialButton.setText(this.f5123j.c());
            this.f5127n.addOnScrollListener(new i(this, pVar, materialButton));
            materialButton.setOnClickListener(new f.f(7, this));
            materialButton3.setOnClickListener(new j(this, pVar, i12));
            materialButton2.setOnClickListener(new j(this, pVar, i11));
        }
        if (!MaterialDatePicker.n(contextThemeWrapper)) {
            new b1().a(this.f5127n);
        }
        RecyclerView recyclerView2 = this.f5127n;
        l lVar2 = this.f5123j;
        l lVar3 = pVar.f5194e.f5158e;
        if (!(lVar3.f5178e instanceof GregorianCalendar)) {
            throw new IllegalArgumentException("Only Gregorian calendars are supported.");
        }
        recyclerView2.scrollToPosition((lVar2.f5179h - lVar3.f5179h) + ((lVar2.f5180i - lVar3.f5180i) * 12));
        return viewInflate;
    }

    @Override // androidx.fragment.app.Fragment
    public final void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        bundle.putInt("THEME_RES_ID_KEY", this.f5121h);
        bundle.putParcelable("GRID_SELECTOR_KEY", null);
        bundle.putParcelable("CALENDAR_CONSTRAINTS_KEY", this.f5122i);
        bundle.putParcelable("CURRENT_MONTH_KEY", this.f5123j);
    }
}
