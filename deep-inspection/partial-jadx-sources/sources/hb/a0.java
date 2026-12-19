package hb;

import android.view.View;
import android.view.ViewGroup;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.widget.WidgetData;
import java.util.Comparator;

/* JADX INFO: loaded from: classes2.dex */
public final class a0 implements Comparator {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f13023e;

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ a0() {
        this(16);
        this.f13023e = 16;
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0031 A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:16:0x0033 A[RETURN, SYNTHETIC] */
    public final int a(String str, String str2) {
        switch (this.f13023e) {
            case 17:
                int iMin = Math.min(str.length(), str2.length());
                for (int i6 = 4; i6 < iMin; i6++) {
                    char cCharAt = str.charAt(i6);
                    char cCharAt2 = str2.charAt(i6);
                    if (cCharAt != cCharAt2) {
                        if (cCharAt < cCharAt2) {
                            return -1;
                        }
                        return 1;
                    }
                }
                int length = str.length();
                int length2 = str2.length();
                if (length == length2) {
                    return 0;
                }
                if (length < length2) {
                    return -1;
                }
                return 1;
            default:
                return str.compareTo(str2);
        }
    }

    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        switch (this.f13023e) {
            case 0:
                return gi.k.q(Integer.valueOf(((cb.n) obj).e()), Integer.valueOf(((cb.n) obj2).e()));
            case 1:
                return gi.k.q(Integer.valueOf(((c) obj).f13025b), Integer.valueOf(((c) obj2).f13025b));
            case 2:
                return gi.k.q(Integer.valueOf(((cb.n) obj).e()), Integer.valueOf(((cb.n) obj2).e()));
            case 3:
                return gi.k.q(Integer.valueOf(((c) obj).f13025b), Integer.valueOf(((c) obj2).f13025b));
            case 4:
                return gi.k.q(Integer.valueOf(((cb.n) obj).e()), Integer.valueOf(((cb.n) obj2).e()));
            case 5:
                return gi.k.q(Integer.valueOf(((fc.i) obj).c()), Integer.valueOf(((fc.i) obj2).c()));
            case 6:
                return gi.k.q(Integer.valueOf(((ItemData) obj).getRank()), Integer.valueOf(((ItemData) obj2).getRank()));
            case 7:
                return gi.k.q(Integer.valueOf(((ItemData) obj).getRank()), Integer.valueOf(((ItemData) obj2).getRank()));
            case 8:
                return gi.k.q(Float.valueOf(((View) obj).getX()), Float.valueOf(((View) obj2).getX()));
            case 9:
                return gi.k.q(Float.valueOf(((View) obj).getX()), Float.valueOf(((View) obj2).getX()));
            case 10:
                ViewGroup.LayoutParams layoutParams = ((View) obj).getLayoutParams();
                gi.k.k(layoutParams, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
                Integer numValueOf = Integer.valueOf(((CellLayout.LayoutParams) layoutParams).getCellX());
                ViewGroup.LayoutParams layoutParams2 = ((View) obj2).getLayoutParams();
                gi.k.k(layoutParams2, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
                return gi.k.q(numValueOf, Integer.valueOf(((CellLayout.LayoutParams) layoutParams2).getCellX()));
            case 11:
                return gi.k.q(Integer.valueOf(((fc.i) obj).c()), Integer.valueOf(((fc.i) obj2).c()));
            case 12:
                return gi.k.q(Integer.valueOf(((fc.i) obj).c()), Integer.valueOf(((fc.i) obj2).c()));
            case 13:
                return gi.k.q(Integer.valueOf(((fc.i) obj).c()), Integer.valueOf(((fc.i) obj2).c()));
            case 14:
                return gi.k.q(Integer.valueOf(tm.a.u(((WidgetData) obj).getSpan().charAt(0))), Integer.valueOf(tm.a.u(((WidgetData) obj2).getSpan().charAt(0))));
            case 15:
                return gi.k.q(Integer.valueOf(((ItemData) obj).getRank()), Integer.valueOf(((ItemData) obj2).getRank()));
            case 16:
                cl.d dVar = (cl.d) obj;
                cl.d dVar2 = (cl.d) obj2;
                int panelOrder = (int) ((dVar.getPanelOrder() - dVar2.getPanelOrder()) * 2.0f);
                return panelOrder == 0 ? (int) (dVar2.getAddedTimeStamp() - dVar.getAddedTimeStamp()) : panelOrder;
            case 17:
                return a((String) obj, (String) obj2);
            default:
                return a((String) obj, (String) obj2);
        }
    }

    public /* synthetic */ a0(int i6) {
        this.f13023e = i6;
    }
}
