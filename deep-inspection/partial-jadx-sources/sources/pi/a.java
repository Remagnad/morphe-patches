package pi;

import androidx.lifecycle.MutableLiveData;
import com.honeyspace.sdk.source.entity.IconItem;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.samsung.app.honeyspace.edge.fromrecent.entity.FromRecentItem;
import java.text.Collator;
import java.util.Comparator;
import java.util.Locale;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements Comparator {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f20379e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Collator f20380h;

    public a(int i6) {
        this.f20379e = i6;
        if (i6 != 1) {
            this.f20380h = Collator.getInstance(Locale.getDefault());
        } else {
            this.f20380h = Collator.getInstance(Locale.getDefault());
        }
    }

    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        MutableLiveData<CharSequence> label;
        CharSequence value;
        MutableLiveData<CharSequence> label2;
        CharSequence value2;
        int i6 = this.f20379e;
        Collator collator = this.f20380h;
        String string = null;
        switch (i6) {
            case 0:
                AppsEdgeItem appsEdgeItem = (AppsEdgeItem) obj;
                AppsEdgeItem appsEdgeItem2 = (AppsEdgeItem) obj2;
                gi.k.m(appsEdgeItem, "item1");
                gi.k.m(appsEdgeItem2, "item2");
                CharSequence value3 = appsEdgeItem.getItem().getLabel().getValue();
                String string2 = value3 != null ? value3.toString() : null;
                CharSequence value4 = appsEdgeItem2.getItem().getLabel().getValue();
                string = value4 != null ? value4.toString() : null;
                if (string2 == null || string == null) {
                    return 0;
                }
                return collator.compare(string2, string);
            default:
                FromRecentItem fromRecentItem = (FromRecentItem) obj;
                FromRecentItem fromRecentItem2 = (FromRecentItem) obj2;
                gi.k.m(fromRecentItem, "item1");
                gi.k.m(fromRecentItem2, "item2");
                IconItem item = fromRecentItem.getItem();
                String string3 = (item == null || (label2 = item.getLabel()) == null || (value2 = label2.getValue()) == null) ? null : value2.toString();
                IconItem item2 = fromRecentItem2.getItem();
                if (item2 != null && (label = item2.getLabel()) != null && (value = label.getValue()) != null) {
                    string = value.toString();
                }
                if (string3 == null || string == null) {
                    return 0;
                }
                return collator.compare(string3, string);
        }
    }
}
