package th;

import android.os.Bundle;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends b {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f23067c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ArrayList f23068d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f23069e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final ArrayList f23070f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final ArrayList f23071g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ArrayList f23072h;

    public e(Bundle bundle) {
        super(bundle);
        this.f23068d = new ArrayList();
        this.f23069e = new ArrayList();
        this.f23070f = new ArrayList();
        this.f23071g = new ArrayList();
        this.f23072h = new ArrayList();
        this.f23067c = bundle.getString("key_current_active_mode_value");
        ArrayList<String> stringArrayList = bundle.getStringArrayList("key_entry_primary_title_list");
        this.f23068d = stringArrayList;
        this.f23069e = bundle.getStringArrayList("key_entry_secondary_title_list");
        this.f23070f = bundle.getStringArrayList("key_entry_value_list");
        this.f23071g = bundle.getIntegerArrayList("key_entry_image_list");
        if (stringArrayList != null) {
            int i6 = 0;
            while (i6 < this.f23068d.size()) {
                String str = (String) this.f23068d.get(i6);
                ArrayList arrayList = this.f23069e;
                if (arrayList != null && arrayList.size() > i6) {
                }
                ArrayList arrayList2 = this.f23071g;
                int iIntValue = (arrayList2 == null || arrayList2.size() <= i6) ? 0 : ((Integer) this.f23071g.get(i6)).intValue();
                ArrayList arrayList3 = this.f23070f;
                this.f23072h.add(new d(iIntValue, str, (arrayList3 == null || arrayList3.size() <= i6) ? null : (String) this.f23070f.get(i6)));
                i6++;
            }
        }
    }

    @Override // th.b
    public final int a() {
        return 5;
    }
}
