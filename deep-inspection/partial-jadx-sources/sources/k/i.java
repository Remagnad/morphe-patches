package k;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import androidx.appcompat.view.menu.ListMenuItemView;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class i extends BaseAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final l f15911e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f15912h = -1;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f15913i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f15914j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f15915k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final boolean f15916l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final LayoutInflater f15917m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f15918n;

    public i(l lVar, LayoutInflater layoutInflater, boolean z2, int i6) {
        this.f15916l = z2;
        this.f15917m = layoutInflater;
        this.f15911e = lVar;
        this.f15918n = i6;
        a();
    }

    public final void a() {
        l lVar = this.f15911e;
        n nVar = lVar.f15941v;
        if (nVar != null) {
            lVar.i();
            ArrayList arrayList = lVar.f15929j;
            int size = arrayList.size();
            for (int i6 = 0; i6 < size; i6++) {
                if (((n) arrayList.get(i6)) == nVar) {
                    this.f15912h = i6;
                    return;
                }
            }
        }
        this.f15912h = -1;
    }

    @Override // android.widget.Adapter
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public final n getItem(int i6) {
        ArrayList arrayListL;
        boolean z2 = this.f15916l;
        l lVar = this.f15911e;
        if (z2) {
            lVar.i();
            arrayListL = lVar.f15929j;
        } else {
            arrayListL = lVar.l();
        }
        int i10 = this.f15912h;
        if (i10 >= 0 && i6 >= i10) {
            i6++;
        }
        return (n) arrayListL.get(i6);
    }

    @Override // android.widget.Adapter
    public final int getCount() {
        ArrayList arrayListL;
        boolean z2 = this.f15916l;
        l lVar = this.f15911e;
        if (z2) {
            lVar.i();
            arrayListL = lVar.f15929j;
        } else {
            arrayListL = lVar.l();
        }
        return this.f15912h < 0 ? arrayListL.size() : arrayListL.size() - 1;
    }

    @Override // android.widget.Adapter
    public final long getItemId(int i6) {
        return i6;
    }

    @Override // android.widget.Adapter
    public final View getView(int i6, View view, ViewGroup viewGroup) {
        boolean z2 = false;
        if (view == null) {
            view = this.f15917m.inflate(this.f15918n, viewGroup, false);
            this.f15913i = view.getPaddingTop();
            this.f15914j = view.getPaddingBottom();
        }
        int i10 = getItem(i6).f15947b;
        int i11 = i6 - 1;
        int i12 = i11 >= 0 ? getItem(i11).f15947b : i10;
        ListMenuItemView listMenuItemView = (ListMenuItemView) view;
        if (this.f15911e.m() && i10 != i12) {
            z2 = true;
        }
        listMenuItemView.setGroupDividerEnabled(z2);
        a0 a0Var = (a0) view;
        if (this.f15915k) {
            listMenuItemView.setForceShowIcon(true);
        }
        a0Var.c(getItem(i6));
        int dimensionPixelSize = view.getResources().getDimensionPixelSize(R.dimen.sesl_popup_menu_first_last_item_vertical_edge_padding);
        int i13 = this.f15913i + dimensionPixelSize;
        int i14 = this.f15914j + dimensionPixelSize;
        int paddingLeft = view.getPaddingLeft();
        if (i6 != 0) {
            i13 = this.f15913i;
        }
        int paddingRight = view.getPaddingRight();
        if (i6 != getCount() - 1) {
            i14 = this.f15914j;
        }
        view.setPadding(paddingLeft, i13, paddingRight, i14);
        return view;
    }

    @Override // android.widget.BaseAdapter
    public final void notifyDataSetChanged() {
        a();
        super.notifyDataSetChanged();
    }
}
