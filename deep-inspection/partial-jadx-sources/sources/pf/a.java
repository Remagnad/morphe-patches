package pf;

import android.content.Context;
import android.graphics.Point;
import android.util.SparseIntArray;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.SpannableItem;
import com.honeyspace.ui.common.GridOccupancy;
import com.honeyspace.ui.common.widget.HoneyAppWidgetProviderInfo;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final mf.b f19990e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f19991h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final SparseIntArray f19992i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HashMap f19993j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HashMap f19994k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ArrayList f19995l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final Point f19996m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final v0.a f19997n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final v0.a f19998o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final v0.a f19999p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final v0.a f20000q;

    public a(ArrayList arrayList, Point point, mf.b bVar, um.a aVar) {
        HashMap map;
        gi.k.m(arrayList, "workspaceItems");
        gi.k.m(bVar, "repository");
        this.f19990e = bVar;
        this.f19991h = "HomeGridUpdater";
        this.f19992i = ((jf.q) bVar).n();
        HashMap map2 = new HashMap();
        this.f19993j = map2;
        this.f19994k = new HashMap();
        this.f19995l = new ArrayList();
        this.f19996m = new Point(-1, -1);
        new Point(-1, -1);
        int iQ = zn.a.Q(cn.n.u0(arrayList, 10));
        LinkedHashMap linkedHashMap = new LinkedHashMap(iQ < 16 ? 16 : iQ);
        for (Object obj : arrayList) {
            linkedHashMap.put(Integer.valueOf(((lf.i0) obj).getId()), obj);
        }
        map2.putAll(linkedHashMap);
        if (aVar != null && (map = (HashMap) aVar.mo181invoke()) != null) {
            this.f19994k.putAll(map);
        }
        Point point2 = new Point(point);
        this.f19996m = point2;
        Point point3 = new Point(point2);
        LogTagBuildersKt.info(this, "init gridUpdater, " + e() + ", originalGrid = " + point2 + ", currentGrid = " + point3);
        this.f19997n = new v0.a(3);
        this.f19998o = new v0.a(4);
        this.f19999p = new v0.a(5);
        this.f20000q = new v0.a(6);
    }

    public static void a(int[] iArr, GridOccupancy gridOccupancy, int i6, int i10, int i11, int i12, int i13, int i14, int i15, int i16) {
        boolean z2;
        boolean z3;
        int i17 = i6;
        if (i17 > i11 - 1) {
            i17 -= i15;
        }
        int i18 = i17;
        int i19 = i10 > i12 + (-1) ? i10 - i16 : i10;
        if (i18 > i11 || i19 > i12) {
            z2 = false;
        } else {
            iArr[0] = -1;
            iArr[1] = -1;
            int i20 = i19;
            while (true) {
                if (i20 < 0 || i20 + i14 > i12) {
                    z2 = false;
                } else if (i20 == i19) {
                    int i21 = i18;
                    while (true) {
                        if (i21 < 0) {
                            continue;
                            i20--;
                        } else if (i21 + i13 > i11 || !b(iArr, gridOccupancy, i21, i20, i13, i14)) {
                            i21--;
                        } else {
                            z2 = true;
                        }
                    }
                } else {
                    int i22 = 0;
                    while (true) {
                        if (i22 + i13 > i11) {
                            continue;
                            i20--;
                        } else if (b(iArr, gridOccupancy, i22, i20, i13, i14)) {
                            z2 = true;
                        } else {
                            i22++;
                        }
                    }
                }
            }
        }
        if (z2) {
            return;
        }
        if (i18 > i11 || i19 > i12) {
            z3 = false;
            break;
        }
        iArr[0] = -1;
        iArr[1] = -1;
        int i23 = i19;
        loop2: while (true) {
            if (i23 + i14 > i12) {
                z3 = false;
                break;
            }
            for (int i24 = 0; i24 + i13 <= i11; i24++) {
                if ((i23 != i19 || i24 >= i18) && b(iArr, gridOccupancy, i24, i23, i13, i14)) {
                    z3 = true;
                    break loop2;
                }
            }
            i23++;
        }
        if (z3) {
            return;
        }
        iArr[0] = -1;
        iArr[1] = -1;
    }

    public static boolean b(int[] iArr, GridOccupancy gridOccupancy, int i6, int i10, int i11, int i12) {
        boolean z2 = !gridOccupancy.getCells()[i6][i10];
        int i13 = i11 + i6;
        loop0: for (int i14 = i6; i14 < i13; i14++) {
            int i15 = i10 + i12;
            for (int i16 = i10; i16 < i15; i16++) {
                z2 = z2 && !gridOccupancy.getCells()[i14][i16];
                if (!z2) {
                    z2 = false;
                    break loop0;
                }
            }
        }
        if (!z2) {
            return false;
        }
        iArr[0] = i6;
        iArr[1] = i10;
        return true;
    }

    public static Point c(lf.i0 i0Var) {
        return i0Var instanceof SpannableItem ? new Point(i0Var.getSpanX(), i0Var.getSpanY()) : new Point(1, 1);
    }

    /* JADX WARN: Code duplicated, block: B:125:0x02a8  */
    /* JADX WARN: Code duplicated, block: B:207:0x03c1  */
    /* JADX WARN: Multi-variable type inference failed */
    public final ArrayList d(Context context, Point point, boolean z2) {
        ArrayList arrayList;
        ArrayList arrayList2;
        Iterator it;
        int i6;
        int i10;
        boolean z3;
        ArrayList arrayList3;
        int i11;
        int i12;
        HoneyAppWidgetProviderInfo honeyAppWidgetProviderInfo;
        GridOccupancy gridOccupancy;
        int i13;
        gi.k.m(context, "context");
        Point point2 = this.f19996m;
        boolean zD = gi.k.d(point2, point);
        HashMap map = this.f19993j;
        if (zD) {
            return new ArrayList(map.values());
        }
        ArrayList arrayList4 = this.f19995l;
        arrayList4.clear();
        Collection<lf.i0> collectionValues = map.values();
        gi.k.l(collectionValues, "originalWorkspaceItems.values");
        for (lf.i0 i0VarA : collectionValues) {
            if (z2) {
                i0VarA = i0VarA.a();
            } else {
                gi.k.l(i0VarA, "it");
            }
            arrayList4.add(i0VarA);
        }
        Point point3 = new Point(Math.abs(point2.x - point.x), Math.abs(point2.y - point.y));
        Point point4 = new Point(point3.x, point3.y);
        point4.offset(-1, -1);
        Point point5 = new Point(point4);
        List listW0 = nm.m.W0(arrayList4);
        ArrayList arrayList5 = new ArrayList(cn.n.u0(listW0, 10));
        Iterator it2 = listW0.iterator();
        while (it2.hasNext()) {
            arrayList5.add(Integer.valueOf(((lf.i0) it2.next()).c()));
        }
        Iterator it3 = nm.m.R0(nm.m.E0(arrayList5), new e0.g(9, this)).iterator();
        while (it3.hasNext()) {
            int iIntValue = ((Number) it3.next()).intValue();
            ArrayList arrayList6 = new ArrayList();
            ArrayList arrayList7 = new ArrayList();
            GridOccupancy gridOccupancy2 = new GridOccupancy(point.x, point.y);
            ArrayList arrayList8 = new ArrayList();
            Iterator it4 = arrayList4.iterator();
            while (true) {
                if (!it4.hasNext()) {
                    break;
                }
                Object next = it4.next();
                if (((lf.i0) next).c() == iIntValue) {
                    arrayList8.add(next);
                }
            }
            ArrayList arrayList9 = new ArrayList(arrayList8);
            ArrayList arrayList10 = new ArrayList();
            Iterator it5 = arrayList9.iterator();
            int i14 = 0;
            int i15 = 0;
            int i16 = 0;
            int i17 = 0;
            while (it5.hasNext()) {
                lf.i0 i0Var = (lf.i0) it5.next();
                Iterator it6 = it5;
                int iD = i0Var.d();
                Iterator it7 = it3;
                int iE = i0Var.e();
                int i18 = iIntValue;
                Point pointC = c(i0Var);
                ArrayList arrayList11 = arrayList4;
                int i19 = pointC.x;
                int i20 = pointC.y;
                ArrayList arrayList12 = arrayList7;
                int i21 = point.x;
                ArrayList arrayList13 = arrayList6;
                if (i19 > i21) {
                    i19 = i21;
                }
                int i22 = point.y;
                if (i20 > i22) {
                    i20 = i22;
                }
                if (iD >= i21 || iE >= i22) {
                    gridOccupancy = gridOccupancy2;
                } else {
                    gridOccupancy = gridOccupancy2;
                    if (iD + i19 <= i21 && iE + i20 <= i22) {
                        i14 += i19 * i20;
                    }
                }
                int i23 = point5.x;
                if (iD <= i23 || iE >= i22) {
                    i13 = i14;
                } else {
                    i13 = i14;
                    if (iE + i20 <= i22) {
                        i15 = (i19 * i20) + i15;
                    }
                }
                if (iD < i21 && iE > point5.y && iD + i19 <= i21) {
                    i16 = (i19 * i20) + i16;
                }
                if (iD > i23 && iE > point5.y) {
                    i17 = (i19 * i20) + i17;
                }
                i14 = i13;
                it5 = it6;
                it3 = it7;
                iIntValue = i18;
                arrayList4 = arrayList11;
                arrayList7 = arrayList12;
                arrayList6 = arrayList13;
                gridOccupancy2 = gridOccupancy;
            }
            int i24 = iIntValue;
            ArrayList arrayList14 = arrayList6;
            GridOccupancy gridOccupancy3 = gridOccupancy2;
            ArrayList arrayList15 = arrayList7;
            ArrayList arrayList16 = arrayList4;
            Iterator it8 = it3;
            arrayList10.add(Integer.valueOf(i14));
            arrayList10.add(Integer.valueOf(i15));
            arrayList10.add(Integer.valueOf(i16));
            arrayList10.add(Integer.valueOf(i17));
            int iIndexOf = arrayList10.indexOf(Collections.max(arrayList10));
            Iterator it9 = arrayList9.iterator();
            while (it9.hasNext()) {
                lf.i0 i0Var2 = (lf.i0) it9.next();
                Point point6 = new Point(i0Var2.d(), i0Var2.e());
                if (i0Var2 instanceof SpannableItem) {
                    SpannableItem spannableItem = (SpannableItem) i0Var2;
                    int spanX = spannableItem.getSpanX();
                    int i25 = point.x;
                    if (spanX > i25) {
                        spannableItem.setSpanX(i25);
                        if (iIndexOf == 1 || iIndexOf == 3) {
                            point6.x += point3.x;
                        }
                    }
                    int spanY = spannableItem.getSpanY();
                    int i26 = point.y;
                    if (spanY > i26) {
                        spannableItem.setSpanY(i26);
                        if (iIndexOf == 2 || iIndexOf == 3) {
                            point6.y += point3.y;
                        }
                    }
                    if (z2) {
                        int i27 = point.x;
                        int i28 = point.y;
                        if (spannableItem.getSpanX() == point2.x || spannableItem.getSpanY() == point2.y) {
                            HashMap map2 = this.f19994k;
                            if (map2.size() == 0 || !(spannableItem instanceof lf.h0) || (honeyAppWidgetProviderInfo = (HoneyAppWidgetProviderInfo) map2.get(Integer.valueOf(((lf.h0) spannableItem).f16951n))) == null) {
                                it = it9;
                            } else {
                                honeyAppWidgetProviderInfo.updateMaxSpan(context, point2.x, point2.y);
                                it = it9;
                                if (honeyAppWidgetProviderInfo.isSpanExpandPossible(new Point(i27, i28), i27 != point2.x, i28 != point2.y)) {
                                    int spanX2 = spannableItem.getSpanX();
                                    int i29 = point2.x;
                                    boolean z9 = spanX2 == i29 && honeyAppWidgetProviderInfo.canResizeWidgetHorizontally(i27, i29);
                                    int spanY2 = spannableItem.getSpanY();
                                    int i30 = point2.y;
                                    boolean z10 = spanY2 == i30 && honeyAppWidgetProviderInfo.canResizeWidgetVertically(i28, i30);
                                    if (z9) {
                                        spannableItem.setSpanX(i27);
                                    }
                                    if (z10) {
                                        spannableItem.setSpanY(i28);
                                    }
                                }
                            }
                        } else {
                            it = it9;
                        }
                    } else {
                        it = it9;
                    }
                } else {
                    it = it9;
                }
                Point pointC2 = c(i0Var2);
                int iD2 = i0Var2.d();
                int iE2 = i0Var2.e();
                Point point7 = new Point(point5.x, point5.y);
                point7.offset(1, 1);
                int i31 = pointC2.x;
                int i32 = pointC2.y;
                int i33 = point.x;
                if (i31 > i33) {
                    if (iIndexOf == 1 || iIndexOf == 3) {
                        iD2 += point7.x;
                    }
                    i6 = i33;
                } else {
                    i6 = i31;
                }
                int i34 = point.y;
                if (i32 > i34) {
                    if (iIndexOf == 2 || iIndexOf == 3) {
                        iE2 += point7.y;
                    }
                    i10 = i34;
                } else {
                    i10 = i32;
                }
                if (iIndexOf != 0) {
                    if (iIndexOf == 1) {
                        int i35 = point7.x;
                        if (iD2 > i35 - 1 && iE2 + i10 <= i34) {
                            gridOccupancy3.markCells(iD2 - i35, iE2, i6, i10, true);
                        }
                    } else if (iIndexOf != 2) {
                        if (iIndexOf != 3) {
                            LogTagBuildersKt.info(this, "Wrong grid position");
                        } else {
                            int i36 = point7.x;
                            if (iD2 > i36 - 1) {
                                int i37 = point7.y;
                                if (iE2 > i37 - 1) {
                                    gridOccupancy3.markCells(iD2 - i36, iE2 - i37, i6, i10, true);
                                }
                            }
                        }
                    } else if (iD2 + i6 <= i33) {
                        int i38 = point7.y;
                        if (iE2 > i38 - 1) {
                            gridOccupancy3.markCells(iD2, iE2 - i38, i6, i10, true);
                        }
                    }
                } else if (iD2 + i6 <= i33 && iE2 + i10 <= i34) {
                    gridOccupancy3.markCells(iD2, iE2, i6, i10, true);
                }
                Point pointC3 = c(i0Var2);
                if (iIndexOf != 0) {
                    if (iIndexOf == 1) {
                        int i39 = point6.x;
                        if (i39 <= point5.x || point6.y + pointC3.y > point.y) {
                            z3 = true;
                        } else {
                            point6.x = i39 - point3.x;
                            z3 = false;
                        }
                    } else if (iIndexOf != 2) {
                        if (iIndexOf != 3) {
                            LogTagBuildersKt.info(this, "Wrong grid position");
                        } else {
                            int i40 = point6.x;
                            if (i40 <= point5.x || (i12 = point6.y) <= point5.y) {
                                z3 = true;
                            } else {
                                point6.x = i40 - point3.x;
                                point6.y = i12 - point3.y;
                            }
                        }
                        z3 = false;
                    } else if (point6.x + pointC3.x > point.x || (i11 = point6.y) <= point5.y) {
                        z3 = true;
                    } else {
                        point6.y = i11 - point3.y;
                        z3 = false;
                    }
                } else if (point6.x + pointC3.x > point.x || point6.y + pointC3.y > point.y) {
                    z3 = true;
                } else {
                    z3 = false;
                }
                if (z3) {
                    arrayList3 = arrayList14;
                    arrayList3.add(i0Var2);
                } else {
                    arrayList3 = arrayList14;
                    i0Var2.g(point6.x);
                    i0Var2.h(point6.y);
                }
                arrayList14 = arrayList3;
                it9 = it;
            }
            ArrayList<lf.i0> arrayList17 = arrayList14;
            if (iIndexOf == -1) {
                arrayList4 = arrayList16;
                arrayList = arrayList15;
            } else if (arrayList17.isEmpty()) {
                arrayList4 = arrayList16;
                arrayList = arrayList15;
            } else {
                if (iIndexOf == 0) {
                    nm.m.R0(arrayList17, this.f19998o);
                } else if (iIndexOf == 1) {
                    nm.m.R0(arrayList17, this.f19997n);
                } else if (iIndexOf == 2) {
                    nm.m.R0(arrayList17, this.f20000q);
                } else if (iIndexOf == 3) {
                    nm.m.R0(arrayList17, this.f19999p);
                }
                Iterator it10 = arrayList17.iterator();
                while (it10.hasNext()) {
                    lf.i0 i0Var3 = (lf.i0) it10.next();
                    int[] iArr = new int[2];
                    Point pointC4 = c(i0Var3);
                    Iterator it11 = it10;
                    a(iArr, gridOccupancy3, i0Var3.d(), i0Var3.e(), point.x, point.y, pointC4.x, pointC4.y, point3.x, point3.y);
                    int i41 = iArr[0];
                    if (i41 == -1 || iArr[1] == -1) {
                        arrayList2 = arrayList15;
                        arrayList2.add(i0Var3);
                    } else {
                        i0Var3.g(i41);
                        i0Var3.h(iArr[1]);
                        gridOccupancy3.markCells(i0Var3.d(), i0Var3.e(), pointC4.x, pointC4.y, true);
                        arrayList2 = arrayList15;
                    }
                    arrayList15 = arrayList2;
                    it10 = it11;
                }
                arrayList = arrayList15;
                for (lf.i0 i0Var4 : arrayList17) {
                    ArrayList arrayList18 = arrayList16;
                    if (arrayList18.indexOf(i0Var4) == -1) {
                        LogTagBuildersKt.info(this, "outside item's index is not found");
                    } else {
                        arrayList18.set(arrayList18.indexOf(i0Var4), i0Var4);
                    }
                    arrayList16 = arrayList18;
                }
                arrayList4 = arrayList16;
            }
            int iT = ((jf.q) this.f19990e).t(i24, false);
            if (arrayList.size() != 0) {
                f(1 + iT, point, point3, arrayList, z2);
            }
            it3 = it8;
        }
        return arrayList4;
    }

    public final String e() {
        return android.support.v4.media.e.m("items.count = ", this.f19993j.size(), ", widgetInfo.count = ", this.f19994k.size());
    }

    public final int f(int i6, Point point, Point point2, ArrayList arrayList, boolean z2) {
        int i10;
        Point point3 = point;
        mf.b bVar = this.f19990e;
        if (z2) {
            LogTagBuildersKt.info(this, "Insert page rank : " + i6 + " for grid change");
            ((jf.q) bVar).w(i6, "for grid change");
        }
        ArrayList arrayList2 = new ArrayList();
        GridOccupancy gridOccupancy = new GridOccupancy(point3.x, point3.y);
        Iterator it = arrayList.iterator();
        int i11 = 0;
        int i12 = 0;
        int i13 = 1;
        while (it.hasNext()) {
            lf.i0 i0Var = (lf.i0) it.next();
            gi.k.l(i0Var, ParserConstants.TAG_ITEM);
            Point pointC = c(i0Var);
            i0Var.f(((jf.q) bVar).s(i6, false));
            int i14 = pointC.x;
            int i15 = i11 + i14;
            int i16 = point3.x;
            if (i15 > i16) {
                i12 += i13;
                i10 = 0;
            } else {
                i10 = i11;
                i12 = i12;
            }
            int i17 = pointC.y;
            int i18 = i12 + i17;
            int i19 = point3.y;
            if (i18 > i19) {
                arrayList2.add(i0Var);
                i11 = i10;
            } else {
                int[] iArr = new int[2];
                GridOccupancy gridOccupancy2 = gridOccupancy;
                a(iArr, gridOccupancy, i10, i12, i16, i19, i14, i17, point2.x, point2.y);
                int i20 = iArr[0];
                if (i20 != -1 && iArr[1] != -1) {
                    i0Var.g(i20);
                    i0Var.h(iArr[1]);
                    gridOccupancy2.markCells(i0Var.d(), i0Var.e(), pointC.x, pointC.y, true);
                }
                i11 = i10 + pointC.x;
                i13 = pointC.y;
                point3 = point;
                gridOccupancy = gridOccupancy2;
            }
        }
        return arrayList2.isEmpty() ^ true ? f(i6 + 1, point, point2, arrayList2, z2) : i6;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f19991h;
    }
}
