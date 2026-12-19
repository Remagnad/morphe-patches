package k;

import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class g extends BaseAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15903e = -1;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ h f15904h;

    public g(h hVar) {
        this.f15904h = hVar;
        a();
    }

    public final void a() {
        l lVar = this.f15904h.f15907i;
        n nVar = lVar.f15941v;
        if (nVar != null) {
            lVar.i();
            ArrayList arrayList = lVar.f15929j;
            int size = arrayList.size();
            for (int i6 = 0; i6 < size; i6++) {
                if (((n) arrayList.get(i6)) == nVar) {
                    this.f15903e = i6;
                    return;
                }
            }
        }
        this.f15903e = -1;
    }

    @Override // android.widget.Adapter
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public final n getItem(int i6) {
        h hVar = this.f15904h;
        l lVar = hVar.f15907i;
        lVar.i();
        ArrayList arrayList = lVar.f15929j;
        hVar.getClass();
        int i10 = i6 + 0;
        int i11 = this.f15903e;
        if (i11 >= 0 && i10 >= i11) {
            i10++;
        }
        return (n) arrayList.get(i10);
    }

    @Override // android.widget.Adapter
    public final int getCount() {
        h hVar = this.f15904h;
        l lVar = hVar.f15907i;
        lVar.i();
        int size = lVar.f15929j.size();
        hVar.getClass();
        int i6 = size + 0;
        return this.f15903e < 0 ? i6 : i6 - 1;
    }

    @Override // android.widget.Adapter
    public final long getItemId(int i6) {
        return i6;
    }

    @Override // android.widget.Adapter
    public final View getView(int i6, View view, ViewGroup viewGroup) {
        if (view == null) {
            view = this.f15904h.f15906h.inflate(R.layout.sesl_list_menu_item_layout, viewGroup, false);
        }
        ((a0) view).c(getItem(i6));
        return view;
    }

    @Override // android.widget.BaseAdapter
    public final void notifyDataSetChanged() {
        a();
        super.notifyDataSetChanged();
    }
}
