package l9;

import android.content.Context;
import android.support.v4.media.e;
import android.util.SparseArray;
import android.util.SparseIntArray;
import androidx.databinding.ObservableArrayList;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.PendingItem;
import com.honeyspace.sdk.source.entity.SpannableItem;
import com.honeyspace.ui.common.CellAndSpan;
import com.honeyspace.ui.common.GridOccupancy;
import gi.k;
import j8.j0;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import jf.q;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.JobKt;
import lf.g0;
import lf.h0;
import lf.i0;
import mm.n;
import nm.m;
import o9.k0;
import o9.s;
import o9.u;

/* JADX INFO: loaded from: classes.dex */
public final class d implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f16784e = 1;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f16785h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Object f16786i;

    public d(Context context) {
        k.m(context, "context");
        this.f16785h = "MaskedApps";
        this.f16786i = new HashSet();
    }

    public static boolean a(int i6, int i10, int i11, int i12, int i13, int i14, boolean[][] zArr, boolean z2, int[] iArr) {
        int i15;
        boolean z3 = !zArr[i6][i10];
        if (z3 && z2) {
            int i16 = i11 + i6;
            if (i16 > i13 || (i15 = i12 + i10) > i14) {
                z3 = false;
            } else {
                z3 = true;
                loop0: for (int i17 = i6; i17 < i16 && i17 < i13; i17++) {
                    for (int i18 = i10; i18 < i15 && i18 < i14; i18++) {
                        z3 = z3 && !zArr[i17][i18];
                        if (!z3) {
                            break loop0;
                        }
                    }
                }
            }
        }
        if (!z3) {
            return false;
        }
        iArr[0] = i6;
        iArr[1] = i10;
        return true;
    }

    public static boolean b(LinkedList linkedList, boolean[][] zArr, int[] iArr, int i6, int i10, int i11, int i12, int i13, int i14, boolean[][] zArr2) {
        boolean z2 = i11 > 1 || i12 > 1;
        if (i6 >= 0 && i6 < i13 && i10 >= 0 && i10 < i14 && !zArr[i6][i10]) {
            if (a(i6, i10, i11, i12, i13, i14, zArr2, z2, iArr)) {
                return true;
            }
            linkedList.add(Integer.valueOf(i6));
            linkedList.add(Integer.valueOf(i10));
            zArr[i6][i10] = true;
        }
        return false;
    }

    public static boolean d(ArrayList arrayList, int[] iArr, int i6, int i10, int i11, int i12) {
        GridOccupancy gridOccupancy = new GridOccupancy(i6, i10);
        if (arrayList != null) {
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                i0 i0Var = (i0) it.next();
                if (i0Var instanceof h0 ? true : i0Var instanceof g0) {
                    gridOccupancy.markCells(new CellAndSpan(i0Var.d(), i0Var.e(), i0Var.getSpanX(), i0Var.getSpanY()), true);
                } else {
                    gridOccupancy.markCells(new CellAndSpan(i0Var.d(), i0Var.e(), 0, 0, 12, null), true);
                }
            }
        }
        return gridOccupancy.findVacantCell(iArr, i11, i12);
    }

    public static GridOccupancy f(ObservableArrayList observableArrayList, int i6, int i10, int i11) {
        GridOccupancy gridOccupancy = new GridOccupancy(i10, i11);
        if (observableArrayList != null) {
            ArrayList<i0> arrayList = new ArrayList();
            Iterator<T> it = observableArrayList.iterator();
            while (true) {
                if (!it.hasNext()) {
                    break;
                }
                Object next = it.next();
                if (((i0) next).c() == i6) {
                    arrayList.add(next);
                }
            }
            for (i0 i0Var : arrayList) {
                if (i0Var instanceof h0 ? true : i0Var instanceof g0) {
                    gridOccupancy.markCells(new CellAndSpan(i0Var.d(), i0Var.e(), i0Var.getSpanX(), i0Var.getSpanY()), true);
                } else {
                    gridOccupancy.markCells(new CellAndSpan(i0Var.d(), i0Var.e(), 0, 0, 12, null), true);
                }
            }
        }
        return gridOccupancy;
    }

    public final synchronized boolean c(int[] iArr, int i6, int i10, int i11, int i12, int i13, int i14, boolean[][] zArr) {
        k.m(zArr, "occupied");
        if (i6 < 0 || i6 >= i13 || i10 < 0 || i10 >= i14) {
            return false;
        }
        if ((zArr.length == i13 && zArr[0].length == i14) ? false : true) {
            return false;
        }
        boolean[][] zArr2 = new boolean[i13][];
        for (int i15 = 0; i15 < i13; i15++) {
            boolean[] zArr3 = new boolean[i14];
            for (int i16 = 0; i16 < i14; i16++) {
                zArr3[i16] = false;
            }
            zArr2[i15] = zArr3;
        }
        LinkedList linkedList = new LinkedList();
        if (b(linkedList, zArr2, iArr, i6, i10, i11, i12, i13, i14, zArr)) {
            return true;
        }
        while (!linkedList.isEmpty()) {
            Integer num = (Integer) linkedList.poll();
            Integer num2 = (Integer) linkedList.poll();
            int iIntValue = num.intValue() - 1;
            k.l(num2, "frontY");
            if (b(linkedList, zArr2, iArr, iIntValue, num2.intValue(), i11, i12, i13, i14, zArr)) {
                return true;
            }
            if (b(linkedList, zArr2, iArr, num.intValue() + 1, num2.intValue(), i11, i12, i13, i14, zArr)) {
                return true;
            }
            if (b(linkedList, zArr2, iArr, num.intValue(), num2.intValue() - 1, i11, i12, i13, i14, zArr)) {
                return true;
            }
            if (b(linkedList, zArr2, iArr, num.intValue(), num2.intValue() + 1, i11, i12, i13, i14, zArr)) {
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:17:0x006d  */
    /* JADX WARN: Code duplicated, block: B:46:0x00f6  */
    /* JADX WARN: Code duplicated, block: B:48:0x0125  */
    /* JADX WARN: Code duplicated, block: B:50:0x0135  */
    /* JADX WARN: Code duplicated, block: B:51:0x0137  */
    public final int[] e(ObservableArrayList observableArrayList, SparseIntArray sparseIntArray, BaseItem baseItem, int i6, int i10, int i11, boolean z2) {
        int spanY;
        int spanX;
        boolean z3;
        int i12;
        int i13;
        int i14;
        char c3;
        int id2;
        int size = i6;
        k.m(observableArrayList, "itemList");
        k.m(baseItem, ParserConstants.TAG_ITEM);
        q qVar = (q) ((mf.b) this.f16785h);
        SparseIntArray sparseIntArrayN = qVar.n();
        SparseArray sparseArray = new SparseArray();
        Iterator<T> it = observableArrayList.iterator();
        while (it.hasNext()) {
            i0 i0Var = (i0) it.next();
            int iC = i0Var.c();
            ArrayList arrayList = (ArrayList) sparseArray.get(iC);
            if (arrayList == null) {
                arrayList = new ArrayList();
                sparseArray.put(iC, arrayList);
            }
            arrayList.add(i0Var);
        }
        if (baseItem instanceof SpannableItem) {
            SpannableItem spannableItem = (SpannableItem) baseItem;
            spanX = spannableItem.getSpanX();
            spanY = spannableItem.getSpanY();
        } else if (baseItem instanceof PendingItem) {
            PendingItem pendingItem = (PendingItem) baseItem;
            if (pendingItem.isShortcut()) {
                spanY = 1;
                spanX = 1;
            } else {
                spanX = pendingItem.getSpanX();
                spanY = pendingItem.getSpanY();
            }
        } else {
            spanY = 1;
            spanX = 1;
        }
        int[] iArr = new int[2];
        if (spanX <= 0 || spanY <= 0 || spanX > i10 || spanY > i11) {
            LogTagBuildersKt.errorInfo(this, "Can't find space to add the widget");
            return new int[]{0, -1, -1};
        }
        int size2 = sparseIntArrayN.size();
        int i15 = 0;
        while (true) {
            if (i15 >= size2) {
                z3 = false;
                i12 = 0;
                i13 = 0;
                break;
            }
            int iKeyAt = sparseIntArrayN.keyAt(i15);
            int iValueAt = sparseIntArrayN.valueAt(i15);
            if (iKeyAt != size && d((ArrayList) sparseArray.get(iValueAt), iArr, i10, i11, spanX, spanY)) {
                i13 = iKeyAt;
                i12 = iValueAt;
                z3 = true;
                break;
            }
            i15++;
            size2 = size2;
        }
        if (!z2 && size > -1 && !z3) {
            int i16 = sparseIntArrayN.get(size);
            i14 = -1;
            if (d((ArrayList) sparseArray.get(i16), iArr, i10, i11, spanX, spanY)) {
                z3 = true;
                i12 = i16;
            }
            if (z3) {
                c3 = 1;
                id2 = i12;
            } else {
                LogTagBuildersKt.info(this, "Still no position found. Add a new screen to the end");
                size = sparseIntArrayN.size();
                id2 = qVar.w(size, "find position").getId();
                sparseIntArrayN.put(size, id2);
                sparseIntArray.put(size, id2);
                if (!d((ArrayList) sparseArray.get(id2), iArr, i10, i11, spanX, spanY)) {
                    LogTagBuildersKt.errorInfo(this, "Can't find space to add the item");
                    return new int[]{id2, i14, i14};
                }
                c3 = 1;
            }
            int i17 = iArr[0];
            int i18 = iArr[c3];
            StringBuilder sbS = e.s("findSpaceForItem : screenRank = ", size, ", position = ", id2, ", ");
            sbS.append(i17);
            sbS.append(", ");
            sbS.append(i18);
            LogTagBuildersKt.info(this, sbS.toString());
            return new int[]{id2, iArr[0], iArr[1]};
        }
        i14 = -1;
        size = i13;
        if (z3) {
            LogTagBuildersKt.info(this, "Still no position found. Add a new screen to the end");
            size = sparseIntArrayN.size();
            id2 = qVar.w(size, "find position").getId();
            sparseIntArrayN.put(size, id2);
            sparseIntArray.put(size, id2);
            if (!d((ArrayList) sparseArray.get(id2), iArr, i10, i11, spanX, spanY)) {
                LogTagBuildersKt.errorInfo(this, "Can't find space to add the item");
                return new int[]{id2, i14, i14};
            }
            c3 = 1;
        } else {
            c3 = 1;
            id2 = i12;
        }
        int i19 = iArr[0];
        int i110 = iArr[c3];
        StringBuilder sbS2 = e.s("findSpaceForItem : screenRank = ", size, ", position = ", id2, ", ");
        sbS2.append(i19);
        sbS2.append(", ");
        sbS2.append(i110);
        LogTagBuildersKt.info(this, sbS2.toString());
        return new int[]{id2, iArr[0], iArr[1]};
    }

    /* JADX WARN: Code duplicated, block: B:112:0x02a4 A[LOOP:0: B:110:0x029e->B:112:0x02a4, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:118:0x02c5  */
    /* JADX WARN: Code duplicated, block: B:120:0x02c8 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:7:0x0019  */
    /* JADX WARN: Type inference failed for: r2v10, types: [java.util.List, o9.u] */
    /* JADX WARN: Type inference failed for: r2v13 */
    /* JADX WARN: Type inference failed for: r2v9 */
    public final Object g(u uVar, Continuation continuation) {
        c cVar;
        ArrayList arrayList;
        List list;
        List list2;
        Object next;
        boolean z2;
        boolean z3;
        boolean z9;
        ?? r10;
        u uVar2;
        List list3;
        Iterator it;
        Object objA;
        u uVar3 = uVar;
        if (continuation instanceof c) {
            cVar = (c) continuation;
            int i6 = cVar.f16783m;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                cVar.f16783m = i6 - Integer.MIN_VALUE;
            } else {
                cVar = new c(this, continuation);
            }
        } else {
            cVar = new c(this, continuation);
        }
        Object obj = cVar.f16781k;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = cVar.f16783m;
        n nVar = n.f17980a;
        if (i10 != 0) {
            if (i10 == 1) {
                ArrayList arrayList2 = cVar.f16780j;
                List list4 = cVar.f16779i;
                list = cVar.f16778h;
                u uVar4 = cVar.f16777e;
                uh.a.l0(obj);
                arrayList = arrayList2;
                list2 = list4;
                uVar3 = uVar4;
            } else if (i10 == 2) {
                list2 = cVar.f16779i;
                list3 = cVar.f16778h;
                uVar2 = cVar.f16777e;
                uh.a.l0(obj);
                r10 = 0;
                ArrayList arrayListP0 = m.P0(list2, list3);
                cVar.f16777e = r10;
                cVar.f16778h = r10;
                cVar.f16779i = r10;
                cVar.f16783m = 3;
                uVar2.getClass();
                String strConcat = "onChanged: ".concat(m.M0(arrayListP0, ",", null, null, j0.D, 30));
                k0 k0Var = uVar2.f18733a;
                LogTagBuildersKt.info(k0Var, strConcat);
                it = arrayListP0.iterator();
                while (it.hasNext()) {
                    ((a) it.next()).f16768b = false;
                }
                if (JobKt.isActive(cVar.getContext()) || (objA = k0.a(k0Var, arrayListP0, k0Var.f18691p, cVar)) != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                    objA = nVar;
                }
                if (objA == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i10 != 3) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return nVar;
        }
        uh.a.l0(obj);
        List list5 = (List) this.f16785h;
        LogTagBuildersKt.info(this, "mergedDiff: b=".concat(m.M0(list5, null, null, null, j0.f15028z, 31)));
        List<a> list6 = (List) this.f16786i;
        LogTagBuildersKt.info(this, "mergedDiff: n=".concat(m.M0(list6, null, null, null, j0.A, 31)));
        ArrayList arrayList3 = new ArrayList();
        for (Object obj2 : list5) {
            a aVar = (a) obj2;
            if (!(list6 instanceof Collection) || !list6.isEmpty()) {
                Iterator it2 = list6.iterator();
                while (true) {
                    if (!it2.hasNext()) {
                        z9 = false;
                        break;
                    }
                    a aVar2 = (a) it2.next();
                    if (k.d(aVar2.f16767a.f11732e, aVar.f16767a.f11732e) && (!k.d(aVar2.f16767a.b(), aVar.f16767a.b()) || !aVar.f16768b)) {
                        z9 = true;
                        break;
                    }
                }
            } else {
                z9 = false;
                break;
            }
            if (z9) {
                arrayList3.add(obj2);
            }
        }
        ArrayList arrayList4 = new ArrayList();
        for (Object obj3 : list6) {
            a aVar3 = (a) obj3;
            if (!(list5 instanceof Collection) || !list5.isEmpty()) {
                Iterator it3 = list5.iterator();
                while (true) {
                    if (!it3.hasNext()) {
                        z3 = false;
                        break;
                    }
                    if (k.d(((a) it3.next()).f16767a.f11732e, aVar3.f16767a.f11732e)) {
                        z3 = true;
                        break;
                    }
                }
            } else {
                z3 = false;
                break;
            }
            if (!z3) {
                arrayList4.add(obj3);
            }
        }
        arrayList = new ArrayList();
        for (Object obj4 : list5) {
            a aVar4 = (a) obj4;
            if (!(list6 instanceof Collection) || !list6.isEmpty()) {
                Iterator it4 = list6.iterator();
                while (true) {
                    if (!it4.hasNext()) {
                        z2 = false;
                        break;
                    }
                    if (k.d(((a) it4.next()).f16767a.f11732e, aVar4.f16767a.f11732e)) {
                        z2 = true;
                        break;
                    }
                }
            } else {
                z2 = false;
                break;
            }
            if (!z2) {
                arrayList.add(obj4);
            }
        }
        ArrayList arrayList5 = new ArrayList(cn.n.u0(list6, 10));
        for (a aVar5 : list6) {
            Iterator it5 = list5.iterator();
            do {
                if (!it5.hasNext()) {
                    next = null;
                    break;
                }
                next = it5.next();
            } while (!k.d(((a) next).f16767a.f11732e, aVar5.f16767a.f11732e));
            a aVar6 = (a) next;
            if (aVar6 != null) {
                String strB = aVar5.f16767a.b();
                k.m(strB, "query");
                aVar6.f16767a.h(strB);
                aVar5 = aVar6;
            }
            arrayList5.add(aVar5);
        }
        cVar.f16777e = uVar3;
        cVar.f16778h = arrayList3;
        cVar.f16779i = arrayList4;
        cVar.f16780j = arrayList;
        cVar.f16783m = 1;
        uVar.getClass();
        String strConcat2 = "onMerged: ".concat(m.M0(arrayList5, null, null, null, j0.C, 31));
        k0 k0Var2 = uVar3.f18733a;
        LogTagBuildersKt.info(k0Var2, strConcat2);
        k0Var2.f18689n = arrayList5;
        ArrayList arrayList6 = new ArrayList(cn.n.u0(arrayList5, 10));
        Iterator it6 = arrayList5.iterator();
        while (it6.hasNext()) {
            arrayList6.add(((a) it6.next()).f16767a.e());
        }
        k0Var2.f18690o = m.R0(cn.n.v0(arrayList6), new s(k0Var2, 0));
        if (nVar == coroutine_suspended) {
            return coroutine_suspended;
        }
        list = arrayList3;
        list2 = arrayList4;
        cVar.f16777e = uVar3;
        cVar.f16778h = list;
        cVar.f16779i = list2;
        r10 = 0;
        cVar.f16780j = null;
        cVar.f16783m = 2;
        if (uVar3.a(arrayList, cVar) == coroutine_suspended) {
            return coroutine_suspended;
        }
        List list7 = list;
        uVar2 = uVar3;
        list3 = list7;
        ArrayList arrayListP1 = m.P0(list2, list3);
        cVar.f16777e = r10;
        cVar.f16778h = r10;
        cVar.f16779i = r10;
        cVar.f16783m = 3;
        uVar2.getClass();
        String strConcat3 = "onChanged: ".concat(m.M0(arrayListP1, ",", null, null, j0.D, 30));
        k0 k0Var3 = uVar2.f18733a;
        LogTagBuildersKt.info(k0Var3, strConcat3);
        it = arrayListP1.iterator();
        while (it.hasNext()) {
            ((a) it.next()).f16768b = false;
        }
        if (JobKt.isActive(cVar.getContext())) {
            objA = nVar;
        } else {
            objA = nVar;
        }
        if (objA == coroutine_suspended) {
            return coroutine_suspended;
        }
        return nVar;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        switch (this.f16784e) {
            case 0:
                return "WorkerDiffUtils";
            case 1:
                return (String) this.f16785h;
            default:
                return (String) this.f16786i;
        }
    }

    public d(List list, ArrayList arrayList) {
        k.m(list, "prevWorkers");
        this.f16785h = list;
        this.f16786i = arrayList;
    }

    public d(mf.b bVar) {
        k.m(bVar, "repository");
        this.f16785h = bVar;
        this.f16786i = "WorkspacePositionCheckHelper";
    }
}
