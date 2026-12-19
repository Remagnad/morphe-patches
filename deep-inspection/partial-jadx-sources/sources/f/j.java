package f;

import android.view.View;
import android.widget.AdapterView;
import androidx.appcompat.app.AlertController$RecycleListView;

/* JADX INFO: loaded from: classes.dex */
public final class j implements AdapterView.OnItemClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ AlertController$RecycleListView f9984e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ n f9985h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ k f9986i;

    public j(k kVar, AlertController$RecycleListView alertController$RecycleListView, n nVar) {
        this.f9986i = kVar;
        this.f9984e = alertController$RecycleListView;
        this.f9985h = nVar;
    }

    @Override // android.widget.AdapterView.OnItemClickListener
    public final void onItemClick(AdapterView adapterView, View view, int i6, long j10) {
        k kVar = this.f9986i;
        boolean[] zArr = kVar.f10003p;
        AlertController$RecycleListView alertController$RecycleListView = this.f9984e;
        if (zArr != null) {
            zArr[i6] = alertController$RecycleListView.isItemChecked(i6);
        }
        kVar.f10007t.onClick(this.f9985h.f10055b, i6, alertController$RecycleListView.isItemChecked(i6));
    }
}
