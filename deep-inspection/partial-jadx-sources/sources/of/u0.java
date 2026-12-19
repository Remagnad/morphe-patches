package of;

import com.honeyspace.ui.common.CellAndSpan;
import java.util.Comparator;

/* JADX INFO: loaded from: classes2.dex */
public final class u0 implements Comparator {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19280e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ v0 f19281h;

    public u0(v0 v0Var) {
        this.f19281h = v0Var;
    }

    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        int spanX;
        int cellX;
        int spanX2;
        int cellX2;
        int cellX3;
        v0 v0Var = this.f19281h;
        CellAndSpan cellAndSpan = (CellAndSpan) v0Var.f19304d.f19327a.get((lf.i0) obj);
        CellAndSpan cellAndSpan2 = (CellAndSpan) v0Var.f19304d.f19327a.get((lf.i0) obj2);
        int i6 = this.f19280e;
        if (i6 == 1) {
            gi.k.j(cellAndSpan2);
            spanX = cellAndSpan2.getSpanX() + cellAndSpan2.getCellX();
            gi.k.j(cellAndSpan);
            cellX = cellAndSpan.getCellX();
            spanX2 = cellAndSpan.getSpanX();
        } else {
            if (i6 != 2) {
                if (i6 == 4) {
                    gi.k.j(cellAndSpan);
                    cellX2 = cellAndSpan.getCellX();
                    gi.k.j(cellAndSpan2);
                    cellX3 = cellAndSpan2.getCellX();
                } else if (i6 != 8) {
                    gi.k.j(cellAndSpan);
                    cellX2 = cellAndSpan.getCellY();
                    gi.k.j(cellAndSpan2);
                    cellX3 = cellAndSpan2.getCellY();
                } else {
                    gi.k.j(cellAndSpan);
                    cellX2 = cellAndSpan.getCellY();
                    gi.k.j(cellAndSpan2);
                    cellX3 = cellAndSpan2.getCellY();
                }
                return cellX2 - cellX3;
            }
            gi.k.j(cellAndSpan2);
            spanX = cellAndSpan2.getSpanY() + cellAndSpan2.getCellY();
            gi.k.j(cellAndSpan);
            cellX = cellAndSpan.getCellY();
            spanX2 = cellAndSpan.getSpanY();
        }
        return spanX - (spanX2 + cellX);
    }
}
