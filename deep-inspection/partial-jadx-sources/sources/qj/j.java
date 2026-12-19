package qj;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.TextView;
import com.samsung.app.honeyspace.edge.cocktailsettings.OpenSourceLicenseList;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends BaseAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f20952e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final i f20953h = new i(0, this);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ OpenSourceLicenseList f20954i;

    public j(OpenSourceLicenseList openSourceLicenseList, Context context) {
        this.f20954i = openSourceLicenseList;
        this.f20952e = context;
    }

    @Override // android.widget.Adapter
    public final int getCount() {
        return this.f20954i.f7909e.size();
    }

    @Override // android.widget.Adapter
    public final Object getItem(int i6) {
        return null;
    }

    @Override // android.widget.Adapter
    public final long getItemId(int i6) {
        return 0L;
    }

    @Override // android.widget.Adapter
    public final View getView(int i6, View view, ViewGroup viewGroup) {
        h hVar;
        if (view == null) {
            view = LayoutInflater.from(this.f20952e).inflate(R.layout.open_source_license_list_item, viewGroup, false);
            hVar = new h();
            hVar.f20948a = (TextView) view.findViewById(R.id.license_list_item_panel_name);
            view.setOnClickListener(this.f20953h);
            view.setTag(hVar);
        } else {
            hVar = (h) view.getTag();
        }
        k kVar = (k) this.f20954i.f7909e.get(i6);
        if (kVar != null) {
            hVar.f20948a.setText(kVar.f20955a);
            hVar.f20949b = kVar.f20956b;
        }
        return view;
    }
}
