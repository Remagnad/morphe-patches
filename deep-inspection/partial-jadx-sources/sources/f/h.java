package f;

import android.R;
import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import androidx.appcompat.app.AlertController$RecycleListView;

/* JADX INFO: loaded from: classes.dex */
public final class h extends ArrayAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ AlertController$RecycleListView f9974e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ k f9975h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(k kVar, Context context, int i6, CharSequence[] charSequenceArr, AlertController$RecycleListView alertController$RecycleListView) {
        super(context, i6, R.id.text1, charSequenceArr);
        this.f9975h = kVar;
        this.f9974e = alertController$RecycleListView;
    }

    @Override // android.widget.ArrayAdapter, android.widget.Adapter
    public final View getView(int i6, View view, ViewGroup viewGroup) {
        View view2 = super.getView(i6, view, viewGroup);
        boolean[] zArr = this.f9975h.f10003p;
        if (zArr != null && zArr[i6]) {
            this.f9974e.setItemChecked(i6, true);
        }
        return view2;
    }
}
