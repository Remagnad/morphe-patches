package com.samsung.app.honeyspace.edge.cocktailsettings.widget;

import android.content.Context;
import android.content.res.Resources;
import android.database.Cursor;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.AdapterView;
import android.widget.GridView;
import android.widget.ListAdapter;
import androidx.preference.Preference;
import androidx.recyclerview.widget.f3;
import bi.n;
import com.samsung.app.honeyspace.edge.cocktailsettings.widget.ColorSelectorPreference;
import com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider;
import com.sec.android.app.launcher.R;
import hk.y;
import qj.e;
import s2.c0;
import w6.f;
import wj.b;
import xj.a;

/* JADX INFO: loaded from: classes2.dex */
public class ColorSelectorPreference extends Preference {

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public b f7978d0;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public int f7979e0;
    public GridView f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public r2.b f7980g0;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public int f7981h0;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public Integer f7982i0;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public zj.b f7983j0;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public boolean f7984k0;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public f3 f7985l0;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public final f f7986m0;

    public ColorSelectorPreference(Context context, AttributeSet attributeSet, int i6, int i10) {
        super(context, attributeSet, i6, i10);
        this.f7979e0 = 0;
        this.f7984k0 = false;
        this.f7986m0 = new f(12, this);
        this.M = R.layout.layout_color_selector_preference;
    }

    public final f3 X(int i6) {
        int iR;
        f3 f3Var = new f3(1);
        DisplayMetrics displayMetrics = new DisplayMetrics();
        Context context = this.f2972e;
        ((WindowManager) context.getSystemService("window")).getDefaultDisplay().getMetrics(displayMetrics);
        if (!a.f25724j || (a.f25729o && y.j(context))) {
            iR = 0;
        } else {
            iR = (int) (hi.a.R(context) * Resources.getSystem().getDisplayMetrics().widthPixels);
        }
        int i10 = displayMetrics.widthPixels - (iR * 2);
        int dimensionPixelSize = context.getResources().getDimensionPixelSize(R.dimen.setting_handle_color_icon_item_size);
        int dimensionPixelSize2 = (((i10 - (context.getResources().getDimensionPixelSize(R.dimen.setting_handle_color_selector_side_padding) * 2)) - (dimensionPixelSize * i6)) / (i6 - 1)) / 2;
        int dimensionPixelSize3 = context.getResources().getDimensionPixelSize(R.dimen.setting_handle_color_icon_item_size);
        f3Var.f3221a = i10;
        f3Var.f3222b = dimensionPixelSize;
        f3Var.f3223c = dimensionPixelSize3;
        f3Var.f3224d = dimensionPixelSize2;
        f3Var.f3225e = i6;
        return f3Var;
    }

    public final void Y(GridView gridView) {
        if (gridView == null) {
            return;
        }
        boolean z2 = a.f25724j;
        Context context = this.f2972e;
        if (!z2 || (a.f25729o && y.j(context))) {
            this.f7985l0 = X(6);
        } else {
            f3 f3VarX = X(12);
            this.f7985l0 = f3VarX;
            if (f3VarX.f3224d * 2 <= 5) {
                this.f7985l0 = X(6);
            }
        }
        f3 f3Var = this.f7985l0;
        if (f3Var.f3224d * 2 <= 5) {
            f3Var.f3224d = context.getResources().getDimensionPixelSize(R.dimen.setting_handle_color_selector_horizontal_space) / 2;
        }
        int dimensionPixelSize = context.getResources().getDimensionPixelSize(R.dimen.setting_handle_color_selector_updown_padding);
        gridView.setNumColumns(this.f7985l0.f3225e);
        gridView.setHorizontalSpacing(0);
        gridView.setVerticalSpacing(dimensionPixelSize);
        gridView.setPadding(0, dimensionPixelSize, 0, dimensionPixelSize);
        ListAdapter adapter = gridView.getAdapter();
        if (adapter == null || adapter.getView(0, null, gridView) == null) {
            return;
        }
        int count = gridView.getAdapter().getCount();
        f3 f3Var2 = this.f7985l0;
        int i6 = f3Var2.f3225e;
        int i10 = (count / i6) + (count % i6 != 0 ? 1 : 0);
        int i11 = f3Var2.f3221a;
        int dimensionPixelSize2 = context.getResources().getDimensionPixelSize(R.dimen.setting_handle_color_selector_side_padding);
        f3 f3Var3 = this.f7985l0;
        int i12 = i11 - ((dimensionPixelSize2 - f3Var3.f3224d) * 2);
        int i13 = (dimensionPixelSize * 2) + (f3Var3.f3223c * i10);
        ViewGroup.LayoutParams layoutParams = gridView.getLayoutParams();
        layoutParams.width = i12;
        layoutParams.height = ((i10 - 1) * dimensionPixelSize) + i13;
        gridView.setLayoutParams(layoutParams);
        gridView.requestLayout();
    }

    public final void Z() {
        int[] iArr;
        Integer num = this.f7982i0;
        Context context = this.f2972e;
        int iR = num == null ? uh.a.r(context) : num.intValue();
        Cursor cursorQuery = context.getContentResolver().query(EdgeSettingProvider.f8072m, null, null, null, null);
        if (cursorQuery != null) {
            try {
                int[] iArr2 = new int[cursorQuery.getCount()];
                int i6 = 0;
                while (cursorQuery.moveToNext()) {
                    int i10 = i6 + 1;
                    iArr2[i6] = cursorQuery.getInt(0);
                    i6 = i10;
                }
                cursorQuery.close();
                iArr = iArr2;
            } catch (Throwable th2) {
                try {
                    cursorQuery.close();
                } catch (Throwable th3) {
                    th2.addSuppressed(th3);
                }
                throw th2;
            }
        } else {
            if (cursorQuery != null) {
                cursorQuery.close();
            }
            iArr = null;
        }
        r2.b bVar = new r2.b(this.f2972e, this.f7986m0, iR, iArr, false);
        this.f7980g0 = bVar;
        bVar.setOnDismissListener(new n(1, this));
        this.f7980g0.f21104m.setOnColorChangedListener(new n0.f(17, this));
        this.f7980g0.show();
        ((e) this.f7983j0).c(iR, true);
    }

    @Override // androidx.preference.Preference
    public final CharSequence m() {
        return null;
    }

    @Override // androidx.preference.Preference
    public final void u(c0 c0Var) {
        super.u(c0Var);
        ((e) this.f7983j0).getClass();
        Context context = this.f2972e;
        this.f7979e0 = uh.a.s(context);
        this.f0 = (GridView) c0Var.q(R.id.sub_option_color_grid_view);
        if (this.f7978d0 == null) {
            this.f7978d0 = new b(this);
        }
        this.f0.setAdapter((ListAdapter) this.f7978d0);
        this.f7978d0.notifyDataSetChanged();
        this.f0.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: wj.a
            @Override // android.widget.AdapterView.OnItemClickListener
            public final void onItemClick(AdapterView adapterView, View view, int i6, long j10) {
                ColorSelectorPreference colorSelectorPreference = this.f25060e;
                colorSelectorPreference.getClass();
                if (view.getTag() != null) {
                    c cVar = (c) view.getTag();
                    int i10 = cVar.f25062a;
                    if (i10 == 10) {
                        colorSelectorPreference.f7982i0 = null;
                        colorSelectorPreference.Z();
                        return;
                    }
                    if (colorSelectorPreference.f7979e0 != i10) {
                        colorSelectorPreference.f7979e0 = i10;
                        colorSelectorPreference.f7978d0.notifyDataSetChanged();
                        Log.i("Edge.ColorSelectorPreference", " onclick select index : " + colorSelectorPreference.f7979e0);
                        if (cVar.f25062a != 10) {
                            zj.b bVar = colorSelectorPreference.f7983j0;
                            int i11 = colorSelectorPreference.f7979e0;
                            Context context2 = colorSelectorPreference.f2972e;
                            int iA = ((e) bVar).a(context2, i11);
                            zj.b bVar2 = colorSelectorPreference.f7983j0;
                            int i12 = colorSelectorPreference.f7979e0;
                            ((e) bVar2).getClass();
                            uh.a.Z(context2, i12, iA);
                            colorSelectorPreference.f7981h0 = iA;
                            ((e) colorSelectorPreference.f7983j0).c(iA, true);
                        }
                    }
                }
            }
        });
        ((e) this.f7983j0).getClass();
        this.f7981h0 = uh.a.r(context);
    }

    public ColorSelectorPreference(Context context, AttributeSet attributeSet, int i6) {
        this(context, attributeSet, i6, 0);
    }

    public ColorSelectorPreference(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }
}
