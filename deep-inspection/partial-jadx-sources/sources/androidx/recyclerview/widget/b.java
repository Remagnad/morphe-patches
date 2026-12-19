package androidx.recyclerview.widget;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final c1 f3118d;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final e0.f f3115a = new e0.f(30, 1);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayList f3116b = new ArrayList();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ArrayList f3117c = new ArrayList();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f3120f = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final y0 f3119e = new y0(this);

    public b(c1 c1Var) {
        this.f3118d = c1Var;
    }

    public final boolean a(int i6) {
        ArrayList arrayList = this.f3117c;
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            a aVar = (a) arrayList.get(i10);
            int i11 = aVar.f3098a;
            if (i11 == 8) {
                if (f(aVar.f3101d, i10 + 1) == i6) {
                    return true;
                }
            } else if (i11 == 1) {
                int i12 = aVar.f3099b;
                int i13 = aVar.f3101d + i12;
                while (i12 < i13) {
                    if (f(i12, i10 + 1) == i6) {
                        return true;
                    }
                    i12++;
                }
            } else {
                continue;
            }
        }
        return false;
    }

    public final void b() {
        ArrayList arrayList = this.f3117c;
        int size = arrayList.size();
        for (int i6 = 0; i6 < size; i6++) {
            this.f3118d.a((a) arrayList.get(i6));
        }
        l(arrayList);
        this.f3120f = 0;
    }

    public final void c() {
        b();
        ArrayList arrayList = this.f3116b;
        int size = arrayList.size();
        for (int i6 = 0; i6 < size; i6++) {
            a aVar = (a) arrayList.get(i6);
            int i10 = aVar.f3098a;
            c1 c1Var = this.f3118d;
            if (i10 == 1) {
                c1Var.a(aVar);
                int i11 = aVar.f3099b;
                int i12 = aVar.f3101d;
                RecyclerView recyclerView = c1Var.f3157a;
                recyclerView.offsetPositionRecordsForInsert(i11, i12);
                recyclerView.mItemsAddedOrRemoved = true;
            } else if (i10 == 2) {
                c1Var.a(aVar);
                int i13 = aVar.f3099b;
                int i14 = aVar.f3101d;
                RecyclerView recyclerView2 = c1Var.f3157a;
                recyclerView2.offsetPositionRecordsForRemove(i13, i14, true);
                recyclerView2.mItemsAddedOrRemoved = true;
                recyclerView2.mState.f3365c += i14;
            } else if (i10 == 4) {
                c1Var.a(aVar);
                int i15 = aVar.f3099b;
                int i16 = aVar.f3101d;
                Object obj = aVar.f3100c;
                RecyclerView recyclerView3 = c1Var.f3157a;
                recyclerView3.viewRangeUpdate(i15, i16, obj);
                recyclerView3.mItemsChanged = true;
            } else if (i10 == 8) {
                c1Var.a(aVar);
                int i17 = aVar.f3099b;
                int i18 = aVar.f3101d;
                RecyclerView recyclerView4 = c1Var.f3157a;
                recyclerView4.offsetPositionRecordsForMove(i17, i18);
                recyclerView4.mItemsAddedOrRemoved = true;
            }
        }
        l(arrayList);
        this.f3120f = 0;
    }

    public final void d(a aVar) {
        int i6;
        int i10 = aVar.f3098a;
        if (i10 == 1 || i10 == 8) {
            throw new IllegalArgumentException("should not dispatch add or move for pre layout");
        }
        int iM = m(aVar.f3099b, i10);
        int i11 = aVar.f3099b;
        int i12 = aVar.f3098a;
        if (i12 == 2) {
            i6 = 0;
        } else {
            if (i12 != 4) {
                throw new IllegalArgumentException("op should be remove or update." + aVar);
            }
            i6 = 1;
        }
        int i13 = 1;
        for (int i14 = 1; i14 < aVar.f3101d; i14++) {
            int iM2 = m((i6 * i14) + aVar.f3099b, aVar.f3098a);
            int i15 = aVar.f3098a;
            if (i15 == 2 ? iM2 == iM : i15 == 4 && iM2 == iM + 1) {
                i13++;
            } else {
                a aVarH = h(i15, iM, i13, aVar.f3100c);
                e(aVarH, i11);
                k(aVarH);
                if (aVar.f3098a == 4) {
                    i11 += i13;
                }
                i13 = 1;
                iM = iM2;
            }
        }
        Object obj = aVar.f3100c;
        k(aVar);
        if (i13 > 0) {
            a aVarH2 = h(aVar.f3098a, iM, i13, obj);
            e(aVarH2, i11);
            k(aVarH2);
        }
    }

    public final void e(a aVar, int i6) {
        c1 c1Var = this.f3118d;
        c1Var.a(aVar);
        int i10 = aVar.f3098a;
        RecyclerView recyclerView = c1Var.f3157a;
        if (i10 != 2) {
            if (i10 != 4) {
                throw new IllegalArgumentException("only remove and update ops can be dispatched in first pass");
            }
            recyclerView.viewRangeUpdate(i6, aVar.f3101d, aVar.f3100c);
            recyclerView.mItemsChanged = true;
            return;
        }
        int i11 = aVar.f3101d;
        recyclerView.offsetPositionRecordsForRemove(i6, i11, true);
        recyclerView.mItemsAddedOrRemoved = true;
        recyclerView.mState.f3365c += i11;
    }

    public final int f(int i6, int i10) {
        ArrayList arrayList = this.f3117c;
        int size = arrayList.size();
        while (i10 < size) {
            a aVar = (a) arrayList.get(i10);
            int i11 = aVar.f3098a;
            if (i11 == 8) {
                int i12 = aVar.f3099b;
                if (i12 == i6) {
                    i6 = aVar.f3101d;
                } else {
                    if (i12 < i6) {
                        i6--;
                    }
                    if (aVar.f3101d <= i6) {
                        i6++;
                    }
                }
            } else {
                int i13 = aVar.f3099b;
                if (i13 > i6) {
                    continue;
                } else if (i11 == 2) {
                    int i14 = aVar.f3101d;
                    if (i6 < i13 + i14) {
                        return -1;
                    }
                    i6 -= i14;
                } else if (i11 == 1) {
                    i6 += aVar.f3101d;
                }
            }
            i10++;
        }
        return i6;
    }

    public final boolean g() {
        return this.f3116b.size() > 0;
    }

    public final a h(int i6, int i10, int i11, Object obj) {
        a aVar = (a) this.f3115a.a();
        if (aVar == null) {
            return new a(i6, i10, i11, obj);
        }
        aVar.f3098a = i6;
        aVar.f3099b = i10;
        aVar.f3101d = i11;
        aVar.f3100c = obj;
        return aVar;
    }

    public final void i(a aVar) {
        this.f3117c.add(aVar);
        int i6 = aVar.f3098a;
        c1 c1Var = this.f3118d;
        if (i6 == 1) {
            int i10 = aVar.f3099b;
            int i11 = aVar.f3101d;
            RecyclerView recyclerView = c1Var.f3157a;
            recyclerView.offsetPositionRecordsForInsert(i10, i11);
            recyclerView.mItemsAddedOrRemoved = true;
            return;
        }
        if (i6 == 2) {
            int i12 = aVar.f3099b;
            int i13 = aVar.f3101d;
            RecyclerView recyclerView2 = c1Var.f3157a;
            recyclerView2.offsetPositionRecordsForRemove(i12, i13, false);
            recyclerView2.mItemsAddedOrRemoved = true;
            return;
        }
        if (i6 == 4) {
            int i14 = aVar.f3099b;
            int i15 = aVar.f3101d;
            Object obj = aVar.f3100c;
            RecyclerView recyclerView3 = c1Var.f3157a;
            recyclerView3.viewRangeUpdate(i14, i15, obj);
            recyclerView3.mItemsChanged = true;
            return;
        }
        if (i6 != 8) {
            throw new IllegalArgumentException("Unknown update op type for " + aVar);
        }
        int i16 = aVar.f3099b;
        int i17 = aVar.f3101d;
        RecyclerView recyclerView4 = c1Var.f3157a;
        recyclerView4.offsetPositionRecordsForMove(i16, i17);
        recyclerView4.mItemsAddedOrRemoved = true;
    }

    /* JADX WARN: Code duplicated, block: B:196:0x00a1 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:214:0x0009 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:30:0x006c  */
    /* JADX WARN: Code duplicated, block: B:31:0x0071  */
    /* JADX WARN: Code duplicated, block: B:33:0x0076  */
    /* JADX WARN: Code duplicated, block: B:36:0x008e  */
    /* JADX WARN: Code duplicated, block: B:37:0x0092  */
    /* JADX WARN: Code duplicated, block: B:39:0x009c  */
    public final void j() {
        int i6;
        byte b3;
        int i10;
        int i11;
        boolean z2;
        byte b10;
        a aVarH;
        int i12;
        int i13;
        int i14;
        boolean z3;
        boolean z9;
        ArrayList arrayList = this.f3116b;
        y0 y0Var = this.f3119e;
        y0Var.getClass();
        while (true) {
            int size = arrayList.size() - 1;
            boolean z10 = false;
            while (true) {
                i6 = 8;
                b3 = -1;
                if (size < 0) {
                    size = -1;
                    break;
                }
                if (((a) arrayList.get(size)).f3098a != 8) {
                    z10 = true;
                } else if (z10) {
                    break;
                }
                size--;
            }
            a aVarH2 = null;
            i10 = 2;
            if (size == -1) {
                break;
            }
            int i15 = size + 1;
            a aVar = (a) arrayList.get(size);
            a aVar2 = (a) arrayList.get(i15);
            int i16 = aVar2.f3098a;
            if (i16 != 1) {
                Object obj = y0Var.f3551e;
                if (i16 == 2) {
                    int i17 = aVar.f3099b;
                    int i18 = aVar.f3101d;
                    if (i17 < i18) {
                        if (aVar2.f3099b == i17 && aVar2.f3101d == i18 - i17) {
                            z9 = true;
                            z3 = false;
                        } else {
                            z9 = false;
                            z3 = z9;
                        }
                    } else if (aVar2.f3099b == i18 + 1 && aVar2.f3101d == i17 - i18) {
                        z9 = true;
                        z3 = z9;
                    } else {
                        z3 = true;
                        z9 = false;
                    }
                    int i19 = aVar2.f3099b;
                    if (i18 < i19) {
                        aVar2.f3099b = i19 - 1;
                    } else {
                        int i20 = aVar2.f3101d;
                        if (i18 < i19 + i20) {
                            aVar2.f3101d = i20 - 1;
                            aVar.f3098a = 2;
                            aVar.f3101d = 1;
                            if (aVar2.f3101d == 0) {
                                arrayList.remove(i15);
                                ((b) obj).k(aVar2);
                            }
                        }
                    }
                    int i21 = aVar.f3099b;
                    int i22 = aVar2.f3099b;
                    if (i21 <= i22) {
                        aVar2.f3099b = i22 + 1;
                    } else {
                        int i23 = i22 + aVar2.f3101d;
                        if (i21 < i23) {
                            aVarH2 = ((b) obj).h(2, i21 + 1, i23 - i21, null);
                            aVar2.f3101d = aVar.f3099b - aVar2.f3099b;
                        }
                    }
                    if (z9) {
                        arrayList.set(size, aVar2);
                        arrayList.remove(i15);
                        ((b) obj).k(aVar);
                    } else {
                        if (z3) {
                            if (aVarH2 != null) {
                                int i24 = aVar.f3099b;
                                if (i24 > aVarH2.f3099b) {
                                    aVar.f3099b = i24 - aVarH2.f3101d;
                                }
                                int i25 = aVar.f3101d;
                                if (i25 > aVarH2.f3099b) {
                                    aVar.f3101d = i25 - aVarH2.f3101d;
                                }
                            }
                            int i26 = aVar.f3099b;
                            if (i26 > aVar2.f3099b) {
                                aVar.f3099b = i26 - aVar2.f3101d;
                            }
                            int i27 = aVar.f3101d;
                            if (i27 > aVar2.f3099b) {
                                aVar.f3101d = i27 - aVar2.f3101d;
                            }
                        } else {
                            if (aVarH2 != null) {
                                int i28 = aVar.f3099b;
                                if (i28 >= aVarH2.f3099b) {
                                    aVar.f3099b = i28 - aVarH2.f3101d;
                                }
                                int i29 = aVar.f3101d;
                                if (i29 >= aVarH2.f3099b) {
                                    aVar.f3101d = i29 - aVarH2.f3101d;
                                }
                            }
                            int i30 = aVar.f3099b;
                            if (i30 >= aVar2.f3099b) {
                                aVar.f3099b = i30 - aVar2.f3101d;
                            }
                            int i31 = aVar.f3101d;
                            if (i31 >= aVar2.f3099b) {
                                aVar.f3101d = i31 - aVar2.f3101d;
                            }
                        }
                        arrayList.set(size, aVar2);
                        if (aVar.f3099b != aVar.f3101d) {
                            arrayList.set(i15, aVar);
                        } else {
                            arrayList.remove(i15);
                        }
                        if (aVarH2 != null) {
                            arrayList.add(size, aVarH2);
                        }
                    }
                } else if (i16 == 4) {
                    int i32 = aVar.f3101d;
                    int i33 = aVar2.f3099b;
                    if (i32 < i33) {
                        aVar2.f3099b = i33 - 1;
                    } else {
                        int i34 = aVar2.f3101d;
                        if (i32 < i33 + i34) {
                            aVar2.f3101d = i34 - 1;
                            aVarH = ((b) obj).h(4, aVar.f3099b, 1, aVar2.f3100c);
                        }
                        i12 = aVar.f3099b;
                        i13 = aVar2.f3099b;
                        if (i12 <= i13) {
                            aVar2.f3099b = i13 + 1;
                        } else {
                            i14 = i13 + aVar2.f3101d;
                            if (i12 < i14) {
                                int i35 = i14 - i12;
                                aVarH2 = ((b) obj).h(4, i12 + 1, i35, aVar2.f3100c);
                                aVar2.f3101d -= i35;
                            }
                        }
                        arrayList.set(i15, aVar);
                        if (aVar2.f3101d > 0) {
                            arrayList.set(size, aVar2);
                        } else {
                            arrayList.remove(size);
                            ((b) obj).k(aVar2);
                        }
                        if (aVarH != null) {
                            arrayList.add(size, aVarH);
                        }
                        if (aVarH2 != null) {
                            arrayList.add(size, aVarH2);
                        }
                    }
                    aVarH = null;
                    i12 = aVar.f3099b;
                    i13 = aVar2.f3099b;
                    if (i12 <= i13) {
                        aVar2.f3099b = i13 + 1;
                    } else {
                        i14 = i13 + aVar2.f3101d;
                        if (i12 < i14) {
                            int i36 = i14 - i12;
                            aVarH2 = ((b) obj).h(4, i12 + 1, i36, aVar2.f3100c);
                            aVar2.f3101d -= i36;
                        }
                    }
                    arrayList.set(i15, aVar);
                    if (aVar2.f3101d > 0) {
                        arrayList.set(size, aVar2);
                    } else {
                        arrayList.remove(size);
                        ((b) obj).k(aVar2);
                    }
                    if (aVarH != null) {
                        arrayList.add(size, aVarH);
                    }
                    if (aVarH2 != null) {
                        arrayList.add(size, aVarH2);
                    }
                }
            } else {
                int i37 = aVar.f3101d;
                int i38 = aVar2.f3099b;
                int i39 = i37 < i38 ? -1 : 0;
                int i40 = aVar.f3099b;
                if (i40 < i38) {
                    i39++;
                }
                if (i38 <= i40) {
                    aVar.f3099b = i40 + aVar2.f3101d;
                }
                int i41 = aVar2.f3099b;
                if (i41 <= i37) {
                    aVar.f3101d = i37 + aVar2.f3101d;
                }
                aVar2.f3099b = i41 + i39;
                arrayList.set(size, aVar2);
                arrayList.set(i15, aVar);
            }
        }
        int size2 = arrayList.size();
        int i42 = 0;
        while (i42 < size2) {
            a aVarH3 = (a) arrayList.get(i42);
            int i43 = aVarH3.f3098a;
            if (i43 != 1) {
                c1 c1Var = this.f3118d;
                if (i43 == i10) {
                    int i44 = aVarH3.f3099b;
                    int i45 = aVarH3.f3101d + i44;
                    int i46 = i44;
                    int i47 = 0;
                    byte b11 = -1;
                    while (i46 < i45) {
                        RecyclerView recyclerView = c1Var.f3157a;
                        t2 t2VarFindViewHolderForPosition = recyclerView.findViewHolderForPosition(i46, true);
                        if (t2VarFindViewHolderForPosition == null || recyclerView.mChildHelper.j(t2VarFindViewHolderForPosition.itemView)) {
                            t2VarFindViewHolderForPosition = null;
                        }
                        if (t2VarFindViewHolderForPosition != null || a(i46)) {
                            if (b11 == 0) {
                                d(h(2, i44, i47, null));
                                z2 = true;
                            } else {
                                z2 = false;
                            }
                            b10 = 1;
                        } else {
                            if (b11 == 1) {
                                i(h(2, i44, i47, null));
                                z2 = true;
                            } else {
                                z2 = false;
                            }
                            b10 = 0;
                        }
                        if (z2) {
                            i46 -= i47;
                            i45 -= i47;
                            i47 = 1;
                        } else {
                            i47++;
                        }
                        i46++;
                        b11 = b10;
                    }
                    if (i47 != aVarH3.f3101d) {
                        k(aVarH3);
                        i11 = 2;
                        aVarH3 = h(2, i44, i47, null);
                    } else {
                        i11 = 2;
                    }
                    if (b11 == 0) {
                        d(aVarH3);
                    } else {
                        i(aVarH3);
                    }
                } else if (i43 != 4) {
                    if (i43 == i6) {
                        i(aVarH3);
                    }
                    i11 = i10;
                } else {
                    int i48 = aVarH3.f3099b;
                    int i49 = aVarH3.f3101d + i48;
                    byte b12 = b3;
                    int i50 = i48;
                    int i51 = 0;
                    while (i48 < i49) {
                        RecyclerView recyclerView2 = c1Var.f3157a;
                        t2 t2VarFindViewHolderForPosition2 = recyclerView2.findViewHolderForPosition(i48, true);
                        if (t2VarFindViewHolderForPosition2 == null || recyclerView2.mChildHelper.j(t2VarFindViewHolderForPosition2.itemView)) {
                            t2VarFindViewHolderForPosition2 = null;
                        }
                        if (t2VarFindViewHolderForPosition2 != null || a(i48)) {
                            if (b12 == 0) {
                                d(h(4, i50, i51, aVarH3.f3100c));
                                i50 = i48;
                                i51 = 0;
                            }
                            b12 = 1;
                        } else {
                            if (b12 == 1) {
                                i(h(4, i50, i51, aVarH3.f3100c));
                                i50 = i48;
                                i51 = 0;
                            }
                            b12 = 0;
                        }
                        i51++;
                        i48++;
                    }
                    if (i51 != aVarH3.f3101d) {
                        Object obj2 = aVarH3.f3100c;
                        k(aVarH3);
                        aVarH3 = h(4, i50, i51, obj2);
                    }
                    if (b12 == 0) {
                        d(aVarH3);
                    } else {
                        i(aVarH3);
                    }
                    i11 = 2;
                }
            } else {
                i11 = i10;
                i(aVarH3);
            }
            i42++;
            i10 = i11;
            i6 = 8;
            b3 = -1;
        }
        arrayList.clear();
    }

    public final void k(a aVar) {
        aVar.f3100c = null;
        this.f3115a.b(aVar);
    }

    public final void l(ArrayList arrayList) {
        int size = arrayList.size();
        for (int i6 = 0; i6 < size; i6++) {
            k((a) arrayList.get(i6));
        }
        arrayList.clear();
    }

    public final int m(int i6, int i10) {
        int i11;
        int i12;
        ArrayList arrayList = this.f3117c;
        for (int size = arrayList.size() - 1; size >= 0; size--) {
            a aVar = (a) arrayList.get(size);
            int i13 = aVar.f3098a;
            if (i13 == 8) {
                int i14 = aVar.f3099b;
                int i15 = aVar.f3101d;
                if (i14 < i15) {
                    i12 = i14;
                    i11 = i15;
                } else {
                    i11 = i14;
                    i12 = i15;
                }
                if (i6 < i12 || i6 > i11) {
                    if (i6 < i14) {
                        if (i10 == 1) {
                            aVar.f3099b = i14 + 1;
                            aVar.f3101d = i15 + 1;
                        } else if (i10 == 2) {
                            aVar.f3099b = i14 - 1;
                            aVar.f3101d = i15 - 1;
                        }
                    }
                } else if (i12 == i14) {
                    if (i10 == 1) {
                        aVar.f3101d = i15 + 1;
                    } else if (i10 == 2) {
                        aVar.f3101d = i15 - 1;
                    }
                    i6++;
                } else {
                    if (i10 == 1) {
                        aVar.f3099b = i14 + 1;
                    } else if (i10 == 2) {
                        aVar.f3099b = i14 - 1;
                    }
                    i6--;
                }
            } else {
                int i16 = aVar.f3099b;
                if (i16 <= i6) {
                    if (i13 == 1) {
                        i6 -= aVar.f3101d;
                    } else if (i13 == 2) {
                        i6 += aVar.f3101d;
                    }
                } else if (i10 == 1) {
                    aVar.f3099b = i16 + 1;
                } else if (i10 == 2) {
                    aVar.f3099b = i16 - 1;
                }
            }
        }
        for (int size2 = arrayList.size() - 1; size2 >= 0; size2--) {
            a aVar2 = (a) arrayList.get(size2);
            if (aVar2.f3098a == 8) {
                int i17 = aVar2.f3101d;
                if (i17 == aVar2.f3099b || i17 < 0) {
                    arrayList.remove(size2);
                    k(aVar2);
                }
            } else if (aVar2.f3101d <= 0) {
                arrayList.remove(size2);
                k(aVar2);
            }
        }
        return i6;
    }
}
