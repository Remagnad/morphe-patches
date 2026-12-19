package of;

import android.graphics.Point;
import android.graphics.Rect;
import android.util.ArrayMap;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.CellAndSpan;
import com.honeyspace.ui.common.GridOccupancy;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;
import java.util.Stack;

/* JADX INFO: loaded from: classes2.dex */
public final class x0 implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final WorkspaceCellLayout f19346e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final WorkspaceViewModel f19347h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f19348i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ArrayList f19349j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Rect f19350k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Stack f19351l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f19352m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f19353n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final GridOccupancy f19354o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int[] f19355p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final int[] f19356q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final int[] f19357r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final int[] f19358s;

    public x0(WorkspaceCellLayout workspaceCellLayout, WorkspaceViewModel workspaceViewModel) {
        gi.k.m(workspaceCellLayout, "cellLayout");
        gi.k.m(workspaceViewModel, "viewModel");
        this.f19346e = workspaceCellLayout;
        this.f19347h = workspaceViewModel;
        this.f19348i = "WorkspaceDragOperation";
        this.f19349j = new ArrayList();
        this.f19350k = new Rect();
        this.f19351l = new Stack();
        int cellX = workspaceCellLayout.getCellX();
        this.f19352m = cellX;
        int cellY = workspaceCellLayout.getCellY();
        this.f19353n = cellY;
        this.f19354o = new GridOccupancy(cellX, cellY);
        this.f19355p = new int[2];
        this.f19356q = new int[2];
        this.f19357r = new int[2];
        this.f19358s = new int[2];
    }

    public final boolean a(lf.i0 i0Var, Rect rect, int[] iArr, w0 w0Var) {
        CellAndSpan cellAndSpan = (CellAndSpan) w0Var.f19327a.get(i0Var);
        gi.k.j(cellAndSpan);
        GridOccupancy gridOccupancy = this.f19354o;
        boolean z2 = false;
        gridOccupancy.markCells(cellAndSpan, false);
        gridOccupancy.markCells(rect, true);
        f(cellAndSpan.getCellX(), cellAndSpan.getCellY(), cellAndSpan.getSpanX(), cellAndSpan.getSpanY(), iArr, gridOccupancy.getCells(), null, this.f19356q);
        int[] iArr2 = this.f19356q;
        int i6 = iArr2[0];
        if (i6 >= 0 && iArr2[1] >= 0) {
            cellAndSpan.setCellX(i6);
            cellAndSpan.setCellY(iArr2[1]);
            z2 = true;
        }
        gridOccupancy.markCells(cellAndSpan, true);
        return z2;
    }

    public final boolean b(ArrayList arrayList, Rect rect, int[] iArr, w0 w0Var) {
        boolean z2;
        GridOccupancy gridOccupancy;
        ArrayMap arrayMap;
        int i6;
        if (arrayList.size() == 0) {
            return true;
        }
        Rect rect2 = new Rect();
        w0Var.a(arrayList, rect2);
        Iterator it = arrayList.iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            z2 = false;
            gridOccupancy = this.f19354o;
            arrayMap = w0Var.f19327a;
            if (!zHasNext) {
                break;
            }
            CellAndSpan cellAndSpan = (CellAndSpan) arrayMap.get((lf.i0) it.next());
            if (cellAndSpan != null) {
                gridOccupancy.markCells(cellAndSpan, false);
            }
        }
        GridOccupancy gridOccupancy2 = new GridOccupancy(rect2.width(), rect2.height());
        int i10 = rect2.top;
        int i11 = rect2.left;
        Iterator it2 = arrayList.iterator();
        while (it2.hasNext()) {
            CellAndSpan cellAndSpan2 = (CellAndSpan) arrayMap.get((lf.i0) it2.next());
            gi.k.j(cellAndSpan2);
            gridOccupancy2.markCells(cellAndSpan2.getCellX() - i11, cellAndSpan2.getCellY() - i10, cellAndSpan2.getSpanX(), cellAndSpan2.getSpanY(), true);
        }
        gridOccupancy.markCells(rect, true);
        f(rect2.left, rect2.top, rect2.width(), rect2.height(), iArr, gridOccupancy.getCells(), gridOccupancy2.getCells(), this.f19356q);
        int[] iArr2 = this.f19356q;
        int i12 = iArr2[0];
        if (i12 >= 0 && (i6 = iArr2[1]) >= 0) {
            int i13 = i12 - rect2.left;
            int i14 = i6 - rect2.top;
            Iterator it3 = arrayList.iterator();
            while (it3.hasNext()) {
                CellAndSpan cellAndSpan3 = (CellAndSpan) arrayMap.get((lf.i0) it3.next());
                gi.k.j(cellAndSpan3);
                cellAndSpan3.setCellX(cellAndSpan3.getCellX() + i13);
                cellAndSpan3.setCellY(cellAndSpan3.getCellY() + i14);
            }
            z2 = true;
        }
        Iterator it4 = arrayList.iterator();
        while (it4.hasNext()) {
            CellAndSpan cellAndSpan4 = (CellAndSpan) arrayMap.get((lf.i0) it4.next());
            if (cellAndSpan4 != null) {
                gridOccupancy.markCells(cellAndSpan4, true);
            }
        }
        return z2;
    }

    public final boolean c(ArrayList arrayList, Rect rect, int[] iArr, lf.i0 i0Var, w0 w0Var) {
        if (Math.abs(iArr[1]) + Math.abs(iArr[0]) > 1) {
            int i6 = iArr[1];
            iArr[1] = 0;
            if (i(arrayList, rect, iArr, i0Var, w0Var)) {
                return true;
            }
            iArr[1] = i6;
            int i10 = iArr[0];
            iArr[0] = 0;
            if (i(arrayList, rect, iArr, i0Var, w0Var)) {
                return true;
            }
            iArr[0] = i10;
            iArr[0] = i10 * (-1);
            int i11 = iArr[1] * (-1);
            iArr[1] = i11;
            iArr[1] = 0;
            if (i(arrayList, rect, iArr, i0Var, w0Var)) {
                return true;
            }
            iArr[1] = i11;
            int i12 = iArr[0];
            iArr[0] = 0;
            if (i(arrayList, rect, iArr, i0Var, w0Var)) {
                return true;
            }
            iArr[0] = i12;
            iArr[0] = i12 * (-1);
            iArr[1] = iArr[1] * (-1);
        } else {
            if (i(arrayList, rect, iArr, i0Var, w0Var)) {
                return true;
            }
            iArr[0] = iArr[0] * (-1);
            iArr[1] = iArr[1] * (-1);
            if (i(arrayList, rect, iArr, i0Var, w0Var)) {
                return true;
            }
            int i13 = iArr[0] * (-1);
            iArr[0] = i13;
            int i14 = iArr[1] * (-1);
            iArr[1] = i14;
            iArr[1] = i13;
            iArr[0] = i14;
            if (i(arrayList, rect, iArr, i0Var, w0Var)) {
                return true;
            }
            iArr[0] = iArr[0] * (-1);
            iArr[1] = iArr[1] * (-1);
            if (i(arrayList, rect, iArr, i0Var, w0Var)) {
                return true;
            }
            int i15 = iArr[0] * (-1);
            iArr[0] = i15;
            int i16 = iArr[1] * (-1);
            iArr[1] = i16;
            iArr[1] = i15;
            iArr[0] = i16;
        }
        return false;
    }

    public final Rect d(int i6, int i10, int i11, int i12) {
        WorkspaceCellLayout workspaceCellLayout = this.f19346e;
        if (workspaceCellLayout.isRtl()) {
            i6 = (this.f19352m - i6) - i11;
        }
        int cellWidth = (workspaceCellLayout.getCellWidth() * i6) + workspaceCellLayout.getPaddingLeft();
        int cellHeight = (workspaceCellLayout.getCellHeight() * i10) + workspaceCellLayout.getPaddingTop();
        return new Rect(cellWidth, cellHeight, (workspaceCellLayout.getCellWidth() * i11) + cellWidth, (workspaceCellLayout.getCellHeight() * i12) + cellHeight);
    }

    public final void e(float f10, float f11, int[] iArr) {
        iArr[0] = 0;
        iArr[1] = 0;
        if (f10 == 0.0f) {
            LogTagBuildersKt.info(this, "computeDirectionVector - deltaX is 0");
            return;
        }
        double dAtan = Math.atan(f11 / f10);
        if (Math.abs(Math.cos(dAtan)) > 0.5d) {
            iArr[0] = (int) Math.signum(f10);
        }
        if (Math.abs(Math.sin(dAtan)) > 0.5d) {
            iArr[1] = (int) Math.signum(f11);
        }
    }

    public final void f(int i6, int i10, int i11, int i12, int[] iArr, boolean[][] zArr, boolean[][] zArr2, int[] iArr2) {
        int i13;
        int[] iArr3 = iArr2 == null ? new int[2] : iArr2;
        int i14 = this.f19353n - (i12 - 1);
        int i15 = Integer.MIN_VALUE;
        float f10 = Float.MAX_VALUE;
        for (int i16 = 0; i16 < i14; i16++) {
            int i17 = this.f19352m - (i11 - 1);
            int i18 = 0;
            while (i18 < i17) {
                int i19 = 0;
                while (true) {
                    if (i19 >= i11) {
                        int i20 = i18 - i6;
                        int i21 = i16 - i10;
                        i13 = i18;
                        float fHypot = (float) Math.hypot(i20, i21);
                        int[] iArr4 = this.f19355p;
                        e(i20, i21, iArr4);
                        int i22 = (iArr[1] * iArr4[1]) + (iArr[0] * iArr4[0]);
                        if (Float.compare(fHypot, f10) >= 0 && (Float.compare(fHypot, f10) != 0 || i22 <= i15)) {
                            break;
                        }
                        iArr3[0] = i13;
                        iArr3[1] = i16;
                        f10 = fHypot;
                        i15 = i22;
                        break;
                    }
                    for (int i23 = 0; i23 < i12; i23++) {
                        if (zArr[i18 + i19][i16 + i23] && (zArr2 == null || zArr2[i19][i23])) {
                            i13 = i18;
                            break;
                        }
                    }
                    i19++;
                }
                i18 = i13 + 1;
            }
        }
        if (f10 == Float.MAX_VALUE) {
            iArr3[0] = -1;
            iArr3[1] = -1;
        }
    }

    public final w0 g(lf.x xVar, int[] iArr, w0 w0Var, int i6) {
        boolean z2;
        Iterator it;
        boolean z3;
        ArrayList arrayList;
        CellAndSpan cellAndSpan;
        int i10 = xVar.f17077h;
        WorkspaceViewModel workspaceViewModel = this.f19347h;
        Iterator it2 = workspaceViewModel.U(i10).iterator();
        while (true) {
            boolean zHasNext = it2.hasNext();
            ArrayMap arrayMap = w0Var.f19327a;
            if (!zHasNext) {
                ArrayList arrayList2 = this.f19349j;
                Rect rect = this.f19350k;
                if (i6 == -1) {
                    Point point = xVar.f17072c;
                    int i11 = point.x;
                    int i12 = point.y;
                    int i13 = xVar.f17073d;
                    int i14 = xVar.f17074e;
                    if (i11 >= 0 && i12 >= 0) {
                        arrayList2.clear();
                        int i15 = i13 + i11;
                        int i16 = i14 + i12;
                        rect.set(i11, i12, i15, i16);
                        lf.i0 i0Var = workspaceViewModel.f7599m1;
                        if (i0Var != null && (cellAndSpan = (CellAndSpan) arrayMap.get(i0Var)) != null) {
                            cellAndSpan.setCellX(i11);
                            cellAndSpan.setCellY(i12);
                        }
                        ArrayList arrayList3 = workspaceViewModel.f7593k1;
                        Rect rect2 = new Rect(i11, i12, i15, i16);
                        Rect rect3 = new Rect();
                        Iterator it3 = arrayMap.keySet().iterator();
                        while (it3.hasNext()) {
                            lf.i0 i0Var2 = (lf.i0) it3.next();
                            if (!(arrayList3 instanceof Collection) || !arrayList3.isEmpty()) {
                                Iterator it4 = arrayList3.iterator();
                                while (true) {
                                    if (!it4.hasNext()) {
                                        it = it3;
                                        z3 = false;
                                        break;
                                    }
                                    it = it3;
                                    if (((lf.i0) it4.next()).getId() == i0Var2.getId()) {
                                        z3 = true;
                                        break;
                                    }
                                    it3 = it;
                                }
                            } else {
                                it = it3;
                                z3 = false;
                                break;
                            }
                            if (z3) {
                                arrayList = arrayList3;
                            } else {
                                CellAndSpan cellAndSpan2 = (CellAndSpan) arrayMap.get(i0Var2);
                                gi.k.j(cellAndSpan2);
                                arrayList = arrayList3;
                                rect3.set(cellAndSpan2.getCellX(), cellAndSpan2.getCellY(), cellAndSpan2.getSpanX() + cellAndSpan2.getCellX(), cellAndSpan2.getSpanY() + cellAndSpan2.getCellY());
                                if (Rect.intersects(rect2, rect3)) {
                                    arrayList2.add(i0Var2);
                                }
                            }
                            it3 = it;
                            arrayList3 = arrayList;
                        }
                        new ArrayList(arrayList2);
                        if (!c(arrayList2, this.f19350k, iArr, i0Var, w0Var) && !b(arrayList2, rect, iArr, w0Var)) {
                            Iterator it5 = arrayList2.iterator();
                            while (true) {
                                if (it5.hasNext()) {
                                    lf.i0 i0Var3 = (lf.i0) it5.next();
                                    gi.k.l(i0Var3, ParserConstants.TAG_ITEM);
                                    if (!a(i0Var3, rect, iArr, w0Var)) {
                                    }
                                }
                            }
                        }
                        z2 = true;
                    }
                    z2 = false;
                } else {
                    Point point2 = xVar.f17072c;
                    int i17 = point2.x;
                    int i18 = point2.y;
                    int i19 = xVar.f17073d;
                    int i20 = xVar.f17074e;
                    if (i17 >= 0 && i18 >= 0) {
                        arrayList2.clear();
                        int i21 = i19 + i17;
                        int i22 = i20 + i18;
                        rect.set(i17, i18, i21, i22);
                        lf.i0 i0Var4 = workspaceViewModel.f7602n1;
                        Rect rect4 = new Rect(i17, i18, i21, i22);
                        Iterator it6 = arrayMap.keySet().iterator();
                        while (it6.hasNext()) {
                            lf.i0 i0Var5 = (lf.i0) it6.next();
                            CellAndSpan cellAndSpan3 = (CellAndSpan) arrayMap.get(i0Var5);
                            gi.k.j(cellAndSpan3);
                            Iterator it7 = it6;
                            if (Rect.intersects(rect4, new Rect(cellAndSpan3.getCellX(), cellAndSpan3.getCellY(), cellAndSpan3.getSpanX() + cellAndSpan3.getCellX(), cellAndSpan3.getSpanY() + cellAndSpan3.getCellY()))) {
                                arrayList2.add(i0Var5);
                            }
                            it6 = it7;
                        }
                        new ArrayList(arrayList2);
                        if (!c(arrayList2, this.f19350k, iArr, i0Var4, w0Var) && !b(arrayList2, rect, iArr, w0Var)) {
                            Iterator it8 = arrayList2.iterator();
                            while (true) {
                                if (it8.hasNext()) {
                                    lf.i0 i0Var6 = (lf.i0) it8.next();
                                    gi.k.l(i0Var6, ParserConstants.TAG_ITEM);
                                    if (!a(i0Var6, rect, iArr, w0Var)) {
                                    }
                                }
                            }
                        }
                        z2 = true;
                    }
                    z2 = false;
                }
                if (z2) {
                    w0Var.f19330d = true;
                    Point point3 = xVar.f17072c;
                    new CellAndSpan(point3.x, point3.y, xVar.f17073d, xVar.f17074e);
                } else {
                    w0Var.f19330d = false;
                }
                return w0Var;
            }
            lf.i0 i0Var7 = (lf.i0) it2.next();
            if (i0Var7.d() != -1 && i0Var7.e() != -1 && (i6 == -1 || i0Var7.getId() != i6)) {
                int spanX = i0Var7.getSpanX() + i0Var7.d();
                int i23 = this.f19353n;
                int i24 = this.f19352m;
                if (spanX <= i24) {
                    if (i0Var7.getSpanY() + i0Var7.e() <= i23) {
                        arrayMap.put(i0Var7, new CellAndSpan(i0Var7.d(), i0Var7.e(), i0Var7.getSpanX(), i0Var7.getSpanY()));
                        w0Var.f19328b.put(i0Var7, new CellAndSpan(0, 0, 0, 0, 15, null));
                        w0Var.f19329c.add(i0Var7);
                    }
                }
                int id2 = i0Var7.getId();
                int iD = i0Var7.d();
                int iE = i0Var7.e();
                int spanX2 = i0Var7.getSpanX();
                int spanY = i0Var7.getSpanY();
                StringBuilder sbS = android.support.v4.media.e.s("item index is out of range: id=", id2, " (", iD, ",");
                i4.e.u(sbS, iE, "), span=(", spanX2, ",");
                i4.e.u(sbS, spanY, "), count=(", i24, ", ");
                sbS.append(i23);
                sbS.append(")");
                LogTagBuildersKt.errorInfo(this, sbS.toString());
                w0Var.f19330d = false;
                return w0Var;
            }
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f19348i;
    }

    public final void h(int i6) {
        GridOccupancy gridOccupancyX = this.f19347h.X(i6);
        StringBuilder sb2 = new StringBuilder("initTempPlacement page=");
        sb2.append(gridOccupancyX);
        sb2.append(" temp=");
        GridOccupancy gridOccupancy = this.f19354o;
        sb2.append(gridOccupancy);
        LogTagBuildersKt.info(this, sb2.toString());
        gridOccupancyX.copyTo(gridOccupancy);
    }

    public final boolean i(ArrayList arrayList, Rect rect, int[] iArr, lf.i0 i0Var, w0 w0Var) {
        int i6;
        int i10;
        GridOccupancy gridOccupancy;
        ArrayMap arrayMap;
        ArrayMap arrayMap2;
        Rect rect2;
        boolean z2;
        ArrayMap arrayMap3;
        Iterator it;
        int i11;
        Rect rect3;
        w0 w0Var2;
        ArrayMap arrayMap4;
        boolean z3;
        ArrayMap arrayMap5;
        w0 w0Var3 = w0Var;
        int i12 = this.f19352m;
        int i13 = this.f19353n;
        v0 v0Var = new v0(arrayList, w0Var3, i12, i13);
        boolean z9 = v0Var.f19311k;
        ArrayList arrayList2 = v0Var.f19303c;
        Rect rect4 = v0Var.f19305e;
        w0 w0Var4 = v0Var.f19304d;
        if (z9) {
            w0Var4.a(arrayList2, rect4);
        }
        int i14 = iArr[0];
        if (i14 < 0) {
            i6 = rect4.right - rect.left;
            i10 = 1;
        } else if (i14 > 0) {
            i6 = rect.right - rect4.left;
            i10 = 4;
        } else if (iArr[1] < 0) {
            i6 = rect4.bottom - rect.top;
            i10 = 2;
        } else {
            i6 = rect.bottom - rect4.top;
            i10 = 8;
        }
        if (i6 <= 0) {
            return false;
        }
        Iterator it2 = arrayList.iterator();
        while (true) {
            boolean zHasNext = it2.hasNext();
            gridOccupancy = this.f19354o;
            arrayMap = w0Var3.f19327a;
            if (!zHasNext) {
                break;
            }
            CellAndSpan cellAndSpan = (CellAndSpan) arrayMap.get((lf.i0) it2.next());
            if (cellAndSpan != null) {
                gridOccupancy.markCells(cellAndSpan, false);
            }
        }
        Iterator it3 = arrayMap.keySet().iterator();
        while (true) {
            boolean zHasNext2 = it3.hasNext();
            arrayMap2 = w0Var3.f19328b;
            if (!zHasNext2) {
                break;
            }
            lf.i0 i0Var2 = (lf.i0) it3.next();
            Object obj = arrayMap.get(i0Var2);
            gi.k.j(obj);
            arrayMap2.put(i0Var2, CellAndSpan.copy$default((CellAndSpan) obj, 0, 0, 0, 0, 15, null));
        }
        u0 u0Var = v0Var.f19312l;
        u0Var.f19280e = i10;
        Collections.sort(w0Var4.f19329c, u0Var);
        while (i6 > 0) {
            Iterator it4 = w0Var3.f19329c.iterator();
            while (true) {
                boolean zHasNext3 = it4.hasNext();
                arrayMap3 = w0Var4.f19327a;
                if (!zHasNext3) {
                    break;
                }
                lf.i0 i0Var3 = (lf.i0) it4.next();
                if (arrayList2.contains(i0Var3) || i0Var3 == i0Var) {
                    it = it4;
                    i12 = i12;
                    i11 = i13;
                    rect3 = rect4;
                    w0Var2 = w0Var4;
                    arrayMap4 = arrayMap2;
                } else {
                    CellAndSpan cellAndSpan2 = (CellAndSpan) arrayMap3.get(i0Var3);
                    it = it4;
                    int i15 = v0Var.f19310j & i10;
                    int[] iArr2 = v0Var.f19309i;
                    int[] iArr3 = v0Var.f19307g;
                    arrayMap4 = arrayMap2;
                    int[] iArr4 = v0Var.f19308h;
                    i11 = i13;
                    int[] iArr5 = v0Var.f19306f;
                    if (i15 == i10) {
                        int size = arrayList2.size();
                        int i16 = 0;
                        while (i16 < size) {
                            int i17 = size;
                            CellAndSpan cellAndSpan3 = (CellAndSpan) arrayMap3.get(arrayList2.get(i16));
                            Rect rect5 = rect4;
                            if (i10 == 1) {
                                arrayMap5 = arrayMap3;
                                gi.k.j(cellAndSpan3);
                                int cellX = cellAndSpan3.getCellX();
                                for (int cellY = cellAndSpan3.getCellY(); cellY < cellAndSpan3.getSpanY() + cellAndSpan3.getCellY(); cellY++) {
                                    int i18 = iArr5[cellY];
                                    if (cellX < i18 || i18 < 0) {
                                        iArr5[cellY] = cellX;
                                    }
                                }
                            } else if (i10 == 2) {
                                arrayMap5 = arrayMap3;
                                gi.k.j(cellAndSpan3);
                                int cellY2 = cellAndSpan3.getCellY();
                                for (int cellX2 = cellAndSpan3.getCellX(); cellX2 < cellAndSpan3.getSpanX() + cellAndSpan3.getCellX(); cellX2++) {
                                    int i19 = iArr4[cellX2];
                                    if (cellY2 < i19 || i19 < 0) {
                                        iArr4[cellX2] = cellY2;
                                    }
                                }
                            } else if (i10 == 4) {
                                arrayMap5 = arrayMap3;
                                gi.k.j(cellAndSpan3);
                                int spanX = cellAndSpan3.getSpanX() + cellAndSpan3.getCellX();
                                for (int cellY3 = cellAndSpan3.getCellY(); cellY3 < cellAndSpan3.getSpanY() + cellAndSpan3.getCellY(); cellY3++) {
                                    if (spanX > iArr3[cellY3]) {
                                        iArr3[cellY3] = spanX;
                                    }
                                }
                            } else if (i10 != 8) {
                                arrayMap5 = arrayMap3;
                            } else {
                                gi.k.j(cellAndSpan3);
                                int spanY = cellAndSpan3.getSpanY() + cellAndSpan3.getCellY();
                                int cellX3 = cellAndSpan3.getCellX();
                                while (true) {
                                    arrayMap5 = arrayMap3;
                                    if (cellX3 < cellAndSpan3.getSpanX() + cellAndSpan3.getCellX()) {
                                        if (spanY > iArr2[cellX3]) {
                                            iArr2[cellX3] = spanY;
                                        }
                                        cellX3++;
                                        arrayMap3 = arrayMap5;
                                    }
                                }
                            }
                            i16++;
                            size = i17;
                            arrayMap3 = arrayMap5;
                            rect4 = rect5;
                            w0Var4 = w0Var4;
                        }
                        rect3 = rect4;
                        w0Var2 = w0Var4;
                        v0Var.f19310j &= ~i10;
                    } else {
                        rect3 = rect4;
                        w0Var2 = w0Var4;
                    }
                    if (cellAndSpan2 == null) {
                        z3 = false;
                    } else if (i10 == 1) {
                        int cellY4 = cellAndSpan2.getCellY();
                        while (true) {
                            if (cellY4 < cellAndSpan2.getSpanY() + cellAndSpan2.getCellY()) {
                                if (iArr5[cellY4] == cellAndSpan2.getSpanX() + cellAndSpan2.getCellX()) {
                                    z3 = true;
                                } else {
                                    cellY4++;
                                }
                            } else {
                                z3 = false;
                            }
                        }
                    } else if (i10 == 2) {
                        int cellX4 = cellAndSpan2.getCellX();
                        while (true) {
                            if (cellX4 < cellAndSpan2.getSpanX() + cellAndSpan2.getCellX()) {
                                if (iArr4[cellX4] == cellAndSpan2.getSpanY() + cellAndSpan2.getCellY()) {
                                    z3 = true;
                                } else {
                                    cellX4++;
                                }
                            } else {
                                z3 = false;
                            }
                        }
                    } else if (i10 != 4) {
                        if (i10 == 8) {
                            int cellX5 = cellAndSpan2.getCellX();
                            while (true) {
                                if (cellX5 < cellAndSpan2.getSpanX() + cellAndSpan2.getCellX()) {
                                    if (iArr2[cellX5] == cellAndSpan2.getCellY()) {
                                        z3 = true;
                                    } else {
                                        cellX5++;
                                    }
                                }
                            }
                        }
                        z3 = false;
                    } else {
                        int cellY5 = cellAndSpan2.getCellY();
                        while (true) {
                            if (cellY5 >= cellAndSpan2.getSpanY() + cellAndSpan2.getCellY()) {
                                z3 = false;
                            } else if (iArr3[cellY5] == cellAndSpan2.getCellX()) {
                                z3 = true;
                            } else {
                                cellY5++;
                            }
                        }
                    }
                    if (z3) {
                        gi.k.l(i0Var3, "v");
                        arrayList2.add(i0Var3);
                        v0Var.a();
                        CellAndSpan cellAndSpan4 = (CellAndSpan) arrayMap.get(i0Var3);
                        if (cellAndSpan4 != null) {
                            gridOccupancy.markCells(cellAndSpan4, false);
                        }
                    }
                    it4 = it;
                    arrayMap2 = arrayMap4;
                    i13 = i11;
                    i12 = i12;
                    rect4 = rect3;
                    w0Var4 = w0Var2;
                }
                it4 = it;
                arrayMap2 = arrayMap4;
                i13 = i11;
                i12 = i12;
                rect4 = rect3;
                w0Var4 = w0Var2;
            }
            int i20 = i12;
            int i21 = i13;
            ArrayMap arrayMap6 = arrayMap3;
            Rect rect6 = rect4;
            w0 w0Var5 = w0Var4;
            ArrayMap arrayMap7 = arrayMap2;
            i6--;
            Iterator it5 = arrayList2.iterator();
            while (it5.hasNext()) {
                ArrayMap arrayMap8 = arrayMap6;
                CellAndSpan cellAndSpan5 = (CellAndSpan) arrayMap8.get((lf.i0) it5.next());
                if (cellAndSpan5 != null) {
                    if (i10 == 1) {
                        cellAndSpan5.setCellX(cellAndSpan5.getCellX() - 1);
                    } else if (i10 == 2) {
                        cellAndSpan5.setCellY(cellAndSpan5.getCellY() - 1);
                    } else if (i10 == 4) {
                        cellAndSpan5.setCellX(cellAndSpan5.getCellX() + 1);
                    } else if (i10 != 8) {
                        cellAndSpan5.setCellY(cellAndSpan5.getCellY() + 1);
                    } else {
                        cellAndSpan5.setCellY(cellAndSpan5.getCellY() + 1);
                    }
                }
                arrayMap6 = arrayMap8;
            }
            v0Var.a();
            w0Var3 = w0Var;
            arrayMap2 = arrayMap7;
            i13 = i21;
            i12 = i20;
            rect4 = rect6;
            w0Var4 = w0Var5;
        }
        int i22 = i12;
        int i23 = i13;
        Rect rect7 = rect4;
        w0 w0Var6 = w0Var4;
        ArrayMap arrayMap9 = arrayMap2;
        if (v0Var.f19311k) {
            rect2 = rect7;
            w0Var6.a(arrayList2, rect2);
        } else {
            rect2 = rect7;
        }
        if (rect2.left < 0 || rect2.right > i22 || rect2.top < 0 || rect2.bottom > i23) {
            for (lf.i0 i0Var4 : arrayMap9.keySet()) {
                ArrayMap arrayMap10 = arrayMap9;
                Object obj2 = arrayMap10.get(i0Var4);
                gi.k.j(obj2);
                arrayMap.put(i0Var4, CellAndSpan.copy$default((CellAndSpan) obj2, 0, 0, 0, 0, 15, null));
                arrayMap9 = arrayMap10;
            }
            z2 = false;
        } else {
            z2 = true;
        }
        Iterator it6 = arrayList2.iterator();
        while (it6.hasNext()) {
            CellAndSpan cellAndSpan6 = (CellAndSpan) arrayMap.get((lf.i0) it6.next());
            gi.k.j(cellAndSpan6);
            gridOccupancy.markCells(cellAndSpan6, true);
        }
        return z2;
    }

    public final void j(Rect rect, lf.x xVar, int i6) {
        int iWidth = rect.width();
        int iHeight = rect.height();
        Rect rectD = d(rect.left, rect.top, rect.width(), rect.height());
        rect.left = rectD.left;
        rect.top = rectD.top;
        rect.right = rectD.right;
        rect.bottom = rectD.bottom;
        int iCenterX = (rect.centerX() - xVar.f17070a) / xVar.f17073d;
        int iCenterY = rect.centerY() - xVar.f17071b;
        int i10 = xVar.f17074e;
        int i11 = iCenterY / i10;
        int i12 = this.f19352m;
        if (iWidth == i12 || xVar.f17073d == i12) {
            iCenterX = 0;
        }
        int i13 = this.f19353n;
        if (iHeight == i13 || i10 == i13) {
            i11 = 0;
        }
        int[] iArr = this.f19357r;
        if (iCenterX == 0 && i11 == 0) {
            iArr[0] = 1;
            iArr[1] = 0;
        } else {
            e(iCenterX, i11, iArr);
        }
        int[] iArr2 = this.f19358s;
        if (i6 == 2) {
            iArr2[0] = iArr[0];
            iArr2[1] = iArr[1];
        } else {
            if (i6 != 3) {
                return;
            }
            iArr[0] = iArr2[0];
            iArr[1] = iArr2[1];
        }
    }
}
