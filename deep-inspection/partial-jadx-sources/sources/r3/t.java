package r3;

import android.animation.Animator;
import android.util.SparseArray;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.WindowId;
import androidx.appcompat.widget.d4;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class t implements ViewTreeObserver.OnPreDrawListener, View.OnAttachStateChangeListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final r f21177e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ViewGroup f21178h;

    public t(ViewGroup viewGroup, r rVar) {
        this.f21177e = rVar;
        this.f21178h = viewGroup;
    }

    /* JADX WARN: Code duplicated, block: B:102:0x0213  */
    /* JADX WARN: Code duplicated, block: B:104:0x0221  */
    /* JADX WARN: Code duplicated, block: B:108:0x0240  */
    /* JADX WARN: Code duplicated, block: B:143:0x01e8 A[EDGE_INSN: B:143:0x01e8->B:92:0x01e8 BREAK  A[LOOP:1: B:19:0x0087->B:91:0x01e0], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:14:0x004e  */
    /* JADX WARN: Code duplicated, block: B:17:0x0058 A[LOOP:0: B:15:0x0052->B:17:0x0058, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:181:0x0209 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:184:0x022b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:21:0x008c  */
    /* JADX WARN: Code duplicated, block: B:23:0x0090  */
    /* JADX WARN: Code duplicated, block: B:25:0x0093  */
    /* JADX WARN: Code duplicated, block: B:27:0x0096  */
    /* JADX WARN: Code duplicated, block: B:30:0x009d  */
    /* JADX WARN: Code duplicated, block: B:32:0x00ac  */
    /* JADX WARN: Code duplicated, block: B:47:0x00f6  */
    /* JADX WARN: Code duplicated, block: B:49:0x00ff  */
    /* JADX WARN: Code duplicated, block: B:51:0x0110  */
    /* JADX WARN: Code duplicated, block: B:64:0x0153  */
    /* JADX WARN: Code duplicated, block: B:66:0x0164  */
    /* JADX WARN: Code duplicated, block: B:79:0x01a7  */
    /* JADX WARN: Code duplicated, block: B:82:0x01b1  */
    /* JADX WARN: Code duplicated, block: B:95:0x01f1  */
    /* JADX WARN: Code duplicated, block: B:97:0x01ff  */
    @Override // android.view.ViewTreeObserver.OnPreDrawListener
    public final boolean onPreDraw() {
        ArrayList arrayList;
        r rVar;
        int i6;
        w8.h0 h0Var;
        w8.h0 h0Var2;
        androidx.collection.b bVar;
        androidx.collection.b bVar2;
        int i10;
        int[] iArr;
        int i11;
        int i12;
        androidx.collection.b bVarP;
        int i13;
        Animator animator;
        p pVar;
        View view;
        x xVar;
        x xVar2;
        int i14;
        ViewGroup viewGroup;
        int size;
        View view2;
        x xVar3;
        androidx.collection.b bVar3;
        int size2;
        int i15;
        View view3;
        View view4;
        SparseArray sparseArray;
        int size3;
        int i16;
        View view5;
        View view6;
        androidx.collection.d dVar;
        int iF;
        int i17;
        View view7;
        ViewGroup viewGroup2;
        Iterator it;
        ViewGroup viewGroup3 = this.f21178h;
        viewGroup3.getViewTreeObserver().removeOnPreDrawListener(this);
        viewGroup3.removeOnAttachStateChangeListener(this);
        int i18 = 1;
        if (!u.f21181c.remove(viewGroup3)) {
            return true;
        }
        androidx.collection.b bVarB = u.b();
        ArrayList arrayList2 = (ArrayList) bVarB.get(viewGroup3);
        if (arrayList2 != null) {
            arrayList = arrayList2.size() > 0 ? new ArrayList(arrayList2) : null;
            rVar = this.f21177e;
            arrayList2.add(rVar);
            rVar.a(new g(1, this, bVarB));
            i6 = 0;
            rVar.i(viewGroup3, false);
            if (arrayList != null) {
                it = arrayList.iterator();
                while (it.hasNext()) {
                    ((r) it.next()).y(viewGroup3);
                }
            }
            rVar.f21168q = new ArrayList();
            rVar.f21169r = new ArrayList();
            h0Var = rVar.f21164m;
            h0Var2 = rVar.f21165n;
            bVar = new androidx.collection.b((androidx.collection.b) h0Var.f24860a);
            bVar2 = new androidx.collection.b((androidx.collection.b) h0Var2.f24860a);
            i10 = 0;
            while (true) {
                iArr = rVar.f21167p;
                if (i10 < iArr.length) {
                    break;
                }
                i14 = iArr[i10];
                if (i14 != i18) {
                    viewGroup = viewGroup3;
                    size = bVar.size();
                    while (true) {
                        size--;
                        if (size >= 0) {
                            view2 = (View) bVar.keyAt(size);
                            if (view2 == null && rVar.t(view2) && (xVar3 = (x) bVar2.remove(view2)) != null && rVar.t(xVar3.f21184b)) {
                                rVar.f21168q.add((x) bVar.removeAt(size));
                                rVar.f21169r.add(xVar3);
                            }
                        }
                    }
                } else if (i14 != 2) {
                    viewGroup = viewGroup3;
                    bVar3 = (androidx.collection.b) h0Var.f24863d;
                    androidx.collection.b bVar4 = (androidx.collection.b) h0Var2.f24863d;
                    size2 = bVar3.size();
                    for (i15 = 0; i15 < size2; i15++) {
                        view3 = (View) bVar3.valueAt(i15);
                        if (view3 == null && rVar.t(view3) && (view4 = (View) bVar4.get(bVar3.keyAt(i15))) != null && rVar.t(view4)) {
                            x xVar4 = (x) bVar.get(view3);
                            x xVar5 = (x) bVar2.get(view4);
                            if (xVar4 != null && xVar5 != null) {
                                rVar.f21168q.add(xVar4);
                                rVar.f21169r.add(xVar5);
                                bVar.remove(view3);
                                bVar2.remove(view4);
                            }
                        }
                    }
                } else if (i14 != 3) {
                    if (i14 == 4) {
                        dVar = (androidx.collection.d) h0Var.f24862c;
                        androidx.collection.d dVar2 = (androidx.collection.d) h0Var2.f24862c;
                        iF = dVar.f();
                        i17 = i6;
                        while (i17 < iF) {
                            view7 = (View) dVar.g(i17);
                            if (view7 == null && rVar.t(view7)) {
                                if (dVar.f1411e) {
                                    dVar.c();
                                }
                                viewGroup2 = viewGroup3;
                                View view8 = (View) dVar2.d(null, dVar.f1412h[i17]);
                                if (view8 != null && rVar.t(view8)) {
                                    x xVar6 = (x) bVar.get(view7);
                                    x xVar7 = (x) bVar2.get(view8);
                                    if (xVar6 != null && xVar7 != null) {
                                        rVar.f21168q.add(xVar6);
                                        rVar.f21169r.add(xVar7);
                                        bVar.remove(view7);
                                        bVar2.remove(view8);
                                    }
                                }
                            } else {
                                viewGroup2 = viewGroup3;
                            }
                            i17++;
                            viewGroup3 = viewGroup2;
                        }
                    }
                    viewGroup = viewGroup3;
                } else {
                    viewGroup = viewGroup3;
                    sparseArray = (SparseArray) h0Var.f24861b;
                    SparseArray sparseArray2 = (SparseArray) h0Var2.f24861b;
                    size3 = sparseArray.size();
                    for (i16 = 0; i16 < size3; i16++) {
                        view5 = (View) sparseArray.valueAt(i16);
                        if (view5 == null && rVar.t(view5) && (view6 = (View) sparseArray2.get(sparseArray.keyAt(i16))) != null && rVar.t(view6)) {
                            x xVar8 = (x) bVar.get(view5);
                            x xVar9 = (x) bVar2.get(view6);
                            if (xVar8 != null && xVar9 != null) {
                                rVar.f21168q.add(xVar8);
                                rVar.f21169r.add(xVar9);
                                bVar.remove(view5);
                                bVar2.remove(view6);
                            }
                        }
                    }
                }
                i10++;
                viewGroup3 = viewGroup;
                i6 = 0;
                i18 = 1;
            }
            ViewGroup viewGroup4 = viewGroup3;
            for (i11 = 0; i11 < bVar.size(); i11++) {
                xVar2 = (x) bVar.valueAt(i11);
                if (rVar.t(xVar2.f21184b)) {
                    rVar.f21168q.add(xVar2);
                    rVar.f21169r.add(null);
                }
            }
            for (i12 = 0; i12 < bVar2.size(); i12++) {
                xVar = (x) bVar2.valueAt(i12);
                if (rVar.t(xVar.f21184b)) {
                    rVar.f21169r.add(xVar);
                    rVar.f21168q.add(null);
                }
            }
            bVarP = r.p();
            int size4 = bVarP.size();
            d4 d4Var = y.f21186a;
            WindowId windowId = viewGroup4.getWindowId();
            for (i13 = size4 - 1; i13 >= 0; i13--) {
                animator = (Animator) bVarP.keyAt(i13);
                if (animator == null && (pVar = (p) bVarP.get(animator)) != null && (view = pVar.f21153a) != null) {
                    i0 i0Var = pVar.f21156d;
                    if ((i0Var instanceof h0) && ((h0) i0Var).f21139a.equals(windowId)) {
                        x xVarR = rVar.r(view, true);
                        x xVarO = rVar.o(view, true);
                        if (xVarR == null && xVarO == null) {
                            xVarO = (x) ((androidx.collection.b) rVar.f21165n.f24860a).get(view);
                        }
                        if (!(xVarR == null && xVarO == null) && pVar.f21157e.s(pVar.f21155c, xVarO)) {
                            if (animator.isRunning() || animator.isStarted()) {
                                animator.cancel();
                            } else {
                                bVarP.remove(animator);
                            }
                        }
                    }
                }
            }
            rVar.m(viewGroup4, rVar.f21164m, rVar.f21165n, rVar.f21168q, rVar.f21169r);
            rVar.z();
            return true;
        }
        arrayList2 = new ArrayList();
        bVarB.put(viewGroup3, arrayList2);
        rVar = this.f21177e;
        arrayList2.add(rVar);
        rVar.a(new g(1, this, bVarB));
        i6 = 0;
        rVar.i(viewGroup3, false);
        if (arrayList != null) {
            it = arrayList.iterator();
            while (it.hasNext()) {
                ((r) it.next()).y(viewGroup3);
            }
        }
        rVar.f21168q = new ArrayList();
        rVar.f21169r = new ArrayList();
        h0Var = rVar.f21164m;
        h0Var2 = rVar.f21165n;
        bVar = new androidx.collection.b((androidx.collection.b) h0Var.f24860a);
        bVar2 = new androidx.collection.b((androidx.collection.b) h0Var2.f24860a);
        i10 = 0;
        while (true) {
            iArr = rVar.f21167p;
            if (i10 < iArr.length) {
                break;
                break;
            }
            i14 = iArr[i10];
            if (i14 != i18) {
                viewGroup = viewGroup3;
                size = bVar.size();
                while (true) {
                    size--;
                    if (size >= 0) {
                        view2 = (View) bVar.keyAt(size);
                        if (view2 == null) {
                        }
                    }
                }
            } else if (i14 != 2) {
                viewGroup = viewGroup3;
                bVar3 = (androidx.collection.b) h0Var.f24863d;
                androidx.collection.b bVar5 = (androidx.collection.b) h0Var2.f24863d;
                size2 = bVar3.size();
                while (i15 < size2) {
                    view3 = (View) bVar3.valueAt(i15);
                    if (view3 == null) {
                    }
                }
            } else if (i14 != 3) {
                if (i14 == 4) {
                    dVar = (androidx.collection.d) h0Var.f24862c;
                    androidx.collection.d dVar3 = (androidx.collection.d) h0Var2.f24862c;
                    iF = dVar.f();
                    i17 = i6;
                    while (i17 < iF) {
                        view7 = (View) dVar.g(i17);
                        if (view7 == null) {
                            viewGroup2 = viewGroup3;
                        } else {
                            viewGroup2 = viewGroup3;
                        }
                        i17++;
                        viewGroup3 = viewGroup2;
                    }
                }
                viewGroup = viewGroup3;
            } else {
                viewGroup = viewGroup3;
                sparseArray = (SparseArray) h0Var.f24861b;
                SparseArray sparseArray3 = (SparseArray) h0Var2.f24861b;
                size3 = sparseArray.size();
                while (i16 < size3) {
                    view5 = (View) sparseArray.valueAt(i16);
                    if (view5 == null) {
                    }
                }
            }
            i10++;
            viewGroup3 = viewGroup;
            i6 = 0;
            i18 = 1;
        }
        ViewGroup viewGroup5 = viewGroup3;
        while (i11 < bVar.size()) {
            xVar2 = (x) bVar.valueAt(i11);
            if (rVar.t(xVar2.f21184b)) {
                rVar.f21168q.add(xVar2);
                rVar.f21169r.add(null);
            }
        }
        while (i12 < bVar2.size()) {
            xVar = (x) bVar2.valueAt(i12);
            if (rVar.t(xVar.f21184b)) {
                rVar.f21169r.add(xVar);
                rVar.f21168q.add(null);
            }
        }
        bVarP = r.p();
        int size5 = bVarP.size();
        d4 d4Var2 = y.f21186a;
        WindowId windowId2 = viewGroup5.getWindowId();
        while (i13 >= 0) {
            animator = (Animator) bVarP.keyAt(i13);
            if (animator == null) {
            }
        }
        rVar.m(viewGroup5, rVar.f21164m, rVar.f21165n, rVar.f21168q, rVar.f21169r);
        rVar.z();
        return true;
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewAttachedToWindow(View view) {
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewDetachedFromWindow(View view) {
        ViewGroup viewGroup = this.f21178h;
        viewGroup.getViewTreeObserver().removeOnPreDrawListener(this);
        viewGroup.removeOnAttachStateChangeListener(this);
        u.f21181c.remove(viewGroup);
        ArrayList arrayList = (ArrayList) u.b().get(viewGroup);
        if (arrayList != null && arrayList.size() > 0) {
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                ((r) it.next()).y(viewGroup);
            }
        }
        this.f21177e.j(true);
    }
}
