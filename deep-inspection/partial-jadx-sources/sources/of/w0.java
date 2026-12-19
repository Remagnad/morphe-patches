package of;

import android.graphics.Rect;
import android.util.ArrayMap;
import com.honeyspace.ui.common.CellAndSpan;
import com.samsung.android.gtscell.data.FieldName;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public final class w0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayMap f19327a = new ArrayMap();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayMap f19328b = new ArrayMap();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ArrayList f19329c = new ArrayList();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f19330d;

    public w0() {
        new CellAndSpan(0, 0, 0, 0, 15, null);
    }

    public final void a(ArrayList arrayList, Rect rect) {
        gi.k.m(arrayList, FieldName.ITEMS);
        gi.k.m(rect, "outRect");
        Iterator it = arrayList.iterator();
        boolean z2 = true;
        while (it.hasNext()) {
            CellAndSpan cellAndSpan = (CellAndSpan) this.f19327a.get((lf.i0) it.next());
            if (cellAndSpan != null) {
                if (z2) {
                    rect.set(cellAndSpan.getCellX(), cellAndSpan.getCellY(), cellAndSpan.getSpanX() + cellAndSpan.getCellX(), cellAndSpan.getSpanY() + cellAndSpan.getCellY());
                    z2 = false;
                } else {
                    rect.union(cellAndSpan.getCellX(), cellAndSpan.getCellY(), cellAndSpan.getSpanX() + cellAndSpan.getCellX(), cellAndSpan.getSpanY() + cellAndSpan.getCellY());
                }
            }
        }
    }
}
