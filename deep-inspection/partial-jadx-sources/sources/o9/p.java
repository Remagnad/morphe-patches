package o9;

import android.content.ComponentName;
import android.util.Log;
import c9.v0;
import c9.w0;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.performance.BinderChecker;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.source.entity.ComponentKey;
import f9.y1;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HoneySystemSource f18712a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final HoneyDataSource f18713b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final f9.f f18714c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final q f18715d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f18716e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final List f18717f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final MutableStateFlow f18718g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final mm.j f18719h;

    @Inject
    public p(HoneySystemSource honeySystemSource, HoneyDataSource honeyDataSource, f9.f fVar, q qVar) {
        gi.k.m(honeySystemSource, "honeySystemSource");
        gi.k.m(honeyDataSource, "honeyDataSource");
        gi.k.m(fVar, "appGridManager");
        gi.k.m(qVar, "rankManager");
        this.f18712a = honeySystemSource;
        this.f18713b = honeyDataSource;
        this.f18714c = fVar;
        this.f18715d = qVar;
        this.f18716e = "ResultDataManager";
        this.f18717f = Collections.synchronizedList(new ArrayList());
        this.f18718g = StateFlowKt.MutableStateFlow(nm.o.f18313e);
        this.f18719h = gi.k.G(y1.f10793o);
    }

    public static List a(ArrayList arrayList) {
        boolean z2;
        if (arrayList.isEmpty()) {
            z2 = false;
            break;
        }
        Iterator it = arrayList.iterator();
        while (true) {
            if (!it.hasNext()) {
                z2 = false;
                break;
            }
            if (gi.k.d(((w0) it.next()).f4268a, "SEARCH_PROGRESS")) {
                z2 = true;
                break;
            }
        }
        if (!z2) {
            return arrayList;
        }
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            if (!gi.k.d(((w0) obj).f4268a, "com.samsung.android.app.galaxyfinder/moreoptions")) {
                arrayList2.add(obj);
            }
        }
        return arrayList2;
    }

    public static void d(List list) {
        HashMap map = new HashMap();
        ArrayList<w0> arrayList = new ArrayList();
        for (Object obj : list) {
            if (!((w0) obj).f4272e.isEmpty()) {
                arrayList.add(obj);
            }
        }
        for (w0 w0Var : arrayList) {
            map.put(w0Var.f4268a, String.valueOf(w0Var.f4272e.size()));
        }
        i9.c.f14208e.b("802", map);
    }

    /* JADX WARN: Code duplicated, block: B:153:0x03b0 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:155:0x03b9  */
    /* JADX WARN: Code duplicated, block: B:159:0x03d5 A[Catch: all -> 0x04a9, TryCatch #0 {, blocks: (B:154:0x03b2, B:156:0x03ba, B:157:0x03cf, B:159:0x03d5, B:161:0x03e6, B:162:0x03ea, B:169:0x040a, B:172:0x0416, B:173:0x0421, B:174:0x0430, B:176:0x0436, B:178:0x0441, B:184:0x0451, B:185:0x0455, B:187:0x0484, B:192:0x0490, B:196:0x049e), top: B:205:0x03b2 }] */
    /* JADX WARN: Code duplicated, block: B:164:0x0401  */
    /* JADX WARN: Code duplicated, block: B:168:0x0408  */
    /* JADX WARN: Code duplicated, block: B:171:0x0414 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:176:0x0436 A[Catch: all -> 0x04a9, TryCatch #0 {, blocks: (B:154:0x03b2, B:156:0x03ba, B:157:0x03cf, B:159:0x03d5, B:161:0x03e6, B:162:0x03ea, B:169:0x040a, B:172:0x0416, B:173:0x0421, B:174:0x0430, B:176:0x0436, B:178:0x0441, B:184:0x0451, B:185:0x0455, B:187:0x0484, B:192:0x0490, B:196:0x049e), top: B:205:0x03b2 }] */
    /* JADX WARN: Code duplicated, block: B:178:0x0441 A[Catch: all -> 0x04a9, TryCatch #0 {, blocks: (B:154:0x03b2, B:156:0x03ba, B:157:0x03cf, B:159:0x03d5, B:161:0x03e6, B:162:0x03ea, B:169:0x040a, B:172:0x0416, B:173:0x0421, B:174:0x0430, B:176:0x0436, B:178:0x0441, B:184:0x0451, B:185:0x0455, B:187:0x0484, B:192:0x0490, B:196:0x049e), top: B:205:0x03b2 }] */
    /* JADX WARN: Code duplicated, block: B:182:0x044d  */
    /* JADX WARN: Code duplicated, block: B:187:0x0484 A[Catch: all -> 0x04a9, TryCatch #0 {, blocks: (B:154:0x03b2, B:156:0x03ba, B:157:0x03cf, B:159:0x03d5, B:161:0x03e6, B:162:0x03ea, B:169:0x040a, B:172:0x0416, B:173:0x0421, B:174:0x0430, B:176:0x0436, B:178:0x0441, B:184:0x0451, B:185:0x0455, B:187:0x0484, B:192:0x0490, B:196:0x049e), top: B:205:0x03b2 }] */
    /* JADX WARN: Code duplicated, block: B:190:0x048d  */
    /* JADX WARN: Code duplicated, block: B:192:0x0490 A[Catch: all -> 0x04a9, TryCatch #0 {, blocks: (B:154:0x03b2, B:156:0x03ba, B:157:0x03cf, B:159:0x03d5, B:161:0x03e6, B:162:0x03ea, B:169:0x040a, B:172:0x0416, B:173:0x0421, B:174:0x0430, B:176:0x0436, B:178:0x0441, B:184:0x0451, B:185:0x0455, B:187:0x0484, B:192:0x0490, B:196:0x049e), top: B:205:0x03b2 }] */
    /* JADX WARN: Code duplicated, block: B:194:0x049b  */
    /* JADX WARN: Code duplicated, block: B:205:0x03b2 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:207:0x03e6 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:210:0x03cf A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:212:0x0451 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:215:0x0430 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x001f  */
    public final Object b(w0 w0Var, boolean z2, List list, int i6, Continuation continuation) {
        o oVar;
        w0 w0Var2;
        boolean z3;
        p pVar;
        boolean z9;
        List list2;
        int i10;
        String str;
        w0 w0Var3;
        boolean z10;
        boolean z11;
        boolean z12;
        ComponentName componentNameUnflattenFromString;
        List list3;
        boolean z13;
        HashSet hashSet;
        ArrayList arrayList;
        boolean z14;
        ArrayList arrayListX0;
        ArrayList arrayList2;
        boolean z15;
        w0 w0Var4;
        boolean z16;
        Object obj;
        w0 w0Var5 = w0Var;
        if (continuation instanceof o) {
            oVar = (o) continuation;
            int i11 = oVar.f18711n;
            if ((i11 & Integer.MIN_VALUE) != 0) {
                oVar.f18711n = i11 - Integer.MIN_VALUE;
            } else {
                oVar = new o(this, continuation);
            }
        } else {
            oVar = new o(this, continuation);
        }
        Object obj2 = oVar.f18709l;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i12 = oVar.f18711n;
        if (i12 == 0) {
            uh.a.l0(obj2);
            w0Var2 = null;
            Log.d(this.f18716e, "emitResult: " + this + BinderChecker.LINE_PREFIX + z2 + " " + i6 + " " + (w0Var5 != null ? w0Var.g() : null) + " " + list);
            if (w0Var5 != null && (str = w0Var5.f4268a) != null) {
                q9.a aVar = gi.k.d(str, "SUGGESTED_APPS") ? new q9.a(this.f18712a, this.f18713b, this.f18714c) : null;
                if (aVar != null) {
                    oVar.f18704e = this;
                    oVar.f18705h = w0Var5;
                    oVar.f18706i = list;
                    oVar.f18707j = z2;
                    oVar.f18708k = i6;
                    oVar.f18711n = 1;
                    if (gi.k.d(w0Var5.f4268a, "SUGGESTED_APPS") && !(w0Var5 instanceof v0)) {
                        int i13 = aVar.f20839i.f10518q;
                        LogTagBuildersKt.info(aVar, "cellX : " + i13);
                        ArrayList<c9.i0> arrayList3 = w0Var5.f4272e;
                        ArrayList arrayList4 = new ArrayList(cn.n.u0(arrayList3, 10));
                        for (c9.i0 i0Var : arrayList3) {
                            gi.k.k(i0Var, "null cannot be cast to non-null type com.honeyspace.search.data.Content.AppContent");
                            arrayList4.add((c9.b) i0Var);
                        }
                        ArrayList arrayListX1 = nm.m.X0(arrayList4);
                        arrayList3.clear();
                        ArrayList arrayListB = aVar.b();
                        List<ItemData> hiddenAppList = aVar.f20838h.getHiddenAppList();
                        ArrayList arrayList5 = new ArrayList();
                        for (Object obj3 : hiddenAppList) {
                            ItemData itemData = (ItemData) obj3;
                            if (!(itemData.getHidden() == HiddenType.GAME || itemData.getHidden() == HiddenType.USER_AND_GAME)) {
                                arrayList5.add(obj3);
                            }
                        }
                        List<ComponentKey> activityList = aVar.f20837e.getPackageSource().getActivityList();
                        ArrayList arrayList6 = new ArrayList();
                        for (Object obj4 : activityList) {
                            ComponentKey componentKey = (ComponentKey) obj4;
                            if (arrayList5.isEmpty()) {
                                z12 = false;
                                break;
                            }
                            Iterator it = arrayList5.iterator();
                            while (true) {
                                if (!it.hasNext()) {
                                    z12 = false;
                                    break;
                                }
                                String component = ((ItemData) it.next()).getComponent();
                                if ((component == null || (componentNameUnflattenFromString = ComponentName.unflattenFromString(component)) == null) ? false : componentNameUnflattenFromString.equals(componentKey.getComponentName())) {
                                    z12 = true;
                                    break;
                                }
                            }
                            if (!z12) {
                                arrayList6.add(obj4);
                            }
                        }
                        List<ComponentKey> listR0 = nm.m.R0(arrayList6, new k0.i(11));
                        ArrayList arrayList7 = new ArrayList(cn.n.u0(listR0, 10));
                        for (ComponentKey componentKey2 : listR0) {
                            c9.b bVar = new c9.b();
                            String packageName = componentKey2.getComponentName().getPackageName();
                            gi.k.l(packageName, "it.componentName.packageName");
                            bVar.f4176m = packageName;
                            String className = componentKey2.getComponentName().getClassName();
                            gi.k.l(className, "it.componentName.className");
                            bVar.f4177n = className;
                            bVar.f4178o = componentKey2.getUserId();
                            bVar.f4180q = componentKey2.getFirstInstallTime();
                            bVar.f4181r = "Install";
                            arrayList7.add(bVar);
                        }
                        ArrayList arrayListX2 = nm.m.X0(arrayList7);
                        ArrayList arrayList8 = new ArrayList();
                        for (Object obj5 : arrayListX1) {
                            c9.b bVar2 = (c9.b) obj5;
                            if (arrayListX2.isEmpty()) {
                                z11 = false;
                                break;
                            }
                            Iterator it2 = arrayListX2.iterator();
                            while (true) {
                                if (!it2.hasNext()) {
                                    z11 = false;
                                    break;
                                }
                                if (bVar2.k((c9.b) it2.next())) {
                                    z11 = true;
                                    break;
                                }
                            }
                            if (z11) {
                                arrayList8.add(obj5);
                            }
                        }
                        arrayListX1.clear();
                        arrayListX1.addAll(arrayList8);
                        ArrayList arrayList9 = new ArrayList();
                        for (Object obj6 : arrayListB) {
                            c9.b bVar3 = (c9.b) obj6;
                            if (arrayListX2.isEmpty()) {
                                z10 = false;
                                break;
                            }
                            Iterator it3 = arrayListX2.iterator();
                            while (true) {
                                if (!it3.hasNext()) {
                                    z10 = false;
                                    break;
                                }
                                if (bVar3.k((c9.b) it3.next())) {
                                    z10 = true;
                                    break;
                                }
                            }
                            if (z10) {
                                arrayList9.add(obj6);
                            }
                        }
                        arrayListB.clear();
                        arrayListB.addAll(arrayList9);
                        Calendar calendar = Calendar.getInstance();
                        calendar.add(5, -7);
                        long timeInMillis = calendar.getTimeInMillis();
                        ArrayList arrayList10 = new ArrayList();
                        for (Object obj7 : arrayListX2) {
                            if (((c9.b) obj7).f4180q >= timeInMillis) {
                                arrayList10.add(obj7);
                            }
                        }
                        ArrayList<c9.b> arrayListX3 = nm.m.X0(nm.m.R0(arrayList10, new k0.i(13)));
                        for (c9.b bVar4 : arrayListX3) {
                            bVar4.getClass();
                            bVar4.f4181r = "Install_1";
                        }
                        Calendar calendar2 = Calendar.getInstance();
                        calendar2.add(2, -1);
                        long timeInMillis2 = calendar2.getTimeInMillis();
                        ArrayList arrayList11 = new ArrayList();
                        for (Object obj8 : arrayListX1) {
                            if (((c9.b) obj8).f4179p >= timeInMillis2) {
                                arrayList11.add(obj8);
                            }
                        }
                        ArrayList arrayListX4 = nm.m.X0(nm.m.R0(arrayList11, new k0.i(12)));
                        arrayListX3.removeAll(arrayListX1);
                        int i14 = i13 - (i13 == 4 ? 1 : i13 >= 5 ? 2 : 0);
                        int i15 = i13 == 4 ? 1 : i13 >= 5 ? 2 : 0;
                        ArrayList arrayList12 = new ArrayList();
                        z3 = true;
                        aVar.a(arrayList12, i14, arrayListX1, arrayListB, arrayListX2);
                        aVar.a(arrayList12, i15, arrayListX3, arrayListX1, arrayListB, arrayListX2);
                        aVar.a(arrayList12, i13, arrayListX4, arrayListB, arrayListX2);
                        arrayList3.addAll(arrayList12);
                    } else {
                        z3 = true;
                    }
                    if (w0Var5 == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    pVar = this;
                    z9 = z2;
                    list2 = list;
                    i10 = i6;
                    w0Var3 = w0Var5;
                    obj = w0Var5;
                } else {
                    z3 = true;
                    pVar = this;
                    z9 = z2;
                    list2 = list;
                    i10 = i6;
                    w0Var5 = w0Var5;
                }
                if (w0Var2 == null) {
                }
                list3 = pVar.f18717f;
                gi.k.l(list3, "_searchResults");
                synchronized (list3) {
                    if (w0Var2 != null) {
                        z13 = false;
                        pVar.f18717f.add(0, w0Var2);
                    } else {
                        z13 = false;
                    }
                    List list4 = pVar.f18717f;
                    gi.k.l(list4, "_searchResults");
                    hashSet = new HashSet();
                    arrayList = new ArrayList();
                    for (Object obj9 : list4) {
                        if (hashSet.add(((w0) obj9).f())) {
                            arrayList.add(obj9);
                        }
                    }
                    List listR1 = nm.m.R0(arrayList, new e0.g(6, pVar));
                    pVar.f18717f.clear();
                    pVar.f18717f.addAll(listR1);
                    if (i10 != 2 || i10 == 3) {
                        z14 = z3;
                    } else {
                        z14 = z13;
                    }
                    arrayListX0 = nm.m.X0(pVar.e(list2));
                    if (z9 && z14) {
                        arrayListX0.add((w0) pVar.f18719h.getValue());
                    }
                    List listA = a(arrayListX0);
                    arrayList2 = new ArrayList();
                    for (Object obj10 : (ArrayList) listA) {
                        w0Var4 = (w0) obj10;
                        if (!(w0Var4 instanceof v0) || w0Var4.f4272e.size() == 0) {
                            z16 = z3;
                        } else {
                            z16 = z13;
                        }
                        if (!z16) {
                            arrayList2.add(obj10);
                        }
                    }
                    Log.i(pVar.f18716e, "Results: keys=" + nm.m.M0(arrayList2, null, null, null, j8.j0.B, 31));
                    if (z9 || !arrayList2.isEmpty()) {
                        z15 = z13;
                    } else {
                        z15 = z3;
                    }
                    if (!z15) {
                        pVar.f18718g.setValue(nm.m.W0(arrayList2));
                    }
                    if (!z9 && i10 == 3) {
                        List list5 = pVar.f18717f;
                        gi.k.l(list5, "_searchResults");
                        d(list5);
                    }
                }
                return mm.n.f17980a;
            }
            z3 = true;
            pVar = this;
            z9 = z2;
            list2 = list;
            i10 = i6;
            w0Var2 = w0Var5;
            list3 = pVar.f18717f;
            gi.k.l(list3, "_searchResults");
            synchronized (list3) {
                if (w0Var2 != null) {
                    z13 = false;
                    pVar.f18717f.add(0, w0Var2);
                } else {
                    z13 = false;
                }
                List list6 = pVar.f18717f;
                gi.k.l(list6, "_searchResults");
                hashSet = new HashSet();
                arrayList = new ArrayList();
                while (r3.hasNext()) {
                    if (hashSet.add(((w0) obj9).f())) {
                        arrayList.add(obj9);
                    }
                }
                List listR2 = nm.m.R0(arrayList, new e0.g(6, pVar));
                pVar.f18717f.clear();
                pVar.f18717f.addAll(listR2);
                if (i10 != 2) {
                    z14 = z3;
                } else {
                    z14 = z3;
                }
                arrayListX0 = nm.m.X0(pVar.e(list2));
                if (z9) {
                    arrayListX0.add((w0) pVar.f18719h.getValue());
                }
                List listA2 = a(arrayListX0);
                arrayList2 = new ArrayList();
                while (r2.hasNext()) {
                    w0Var4 = (w0) obj10;
                    if (w0Var4 instanceof v0) {
                        z16 = z3;
                    } else {
                        z16 = z3;
                    }
                    if (!z16) {
                        arrayList2.add(obj10);
                    }
                }
                Log.i(pVar.f18716e, "Results: keys=" + nm.m.M0(arrayList2, null, null, null, j8.j0.B, 31));
                if (z9) {
                    z15 = z13;
                } else {
                    z15 = z13;
                }
                if (!z15) {
                    pVar.f18718g.setValue(nm.m.W0(arrayList2));
                }
                if (!z9) {
                    List list7 = pVar.f18717f;
                    gi.k.l(list7, "_searchResults");
                    d(list7);
                }
                return mm.n.f17980a;
            }
        }
        if (i12 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        int i16 = oVar.f18708k;
        boolean z17 = oVar.f18707j;
        list2 = oVar.f18706i;
        w0 w0Var6 = oVar.f18705h;
        pVar = oVar.f18704e;
        uh.a.l0(obj2);
        z3 = true;
        i10 = i16;
        z9 = z17;
        obj = obj2;
        w0Var3 = w0Var6;
        w0 w0Var7 = (w0) obj;
        w0Var5 = w0Var3;
        w0Var2 = w0Var7;
        if (w0Var2 == null) {
            w0Var2 = w0Var5;
        }
        list3 = pVar.f18717f;
        gi.k.l(list3, "_searchResults");
        synchronized (list3) {
            if (w0Var2 != null) {
                z13 = false;
                pVar.f18717f.add(0, w0Var2);
            } else {
                z13 = false;
            }
            List list8 = pVar.f18717f;
            gi.k.l(list8, "_searchResults");
            hashSet = new HashSet();
            arrayList = new ArrayList();
            while (r3.hasNext()) {
                if (hashSet.add(((w0) obj9).f())) {
                    arrayList.add(obj9);
                }
            }
            List listR3 = nm.m.R0(arrayList, new e0.g(6, pVar));
            pVar.f18717f.clear();
            pVar.f18717f.addAll(listR3);
            if (i10 != 2) {
                z14 = z3;
            } else {
                z14 = z3;
            }
            arrayListX0 = nm.m.X0(pVar.e(list2));
            if (z9) {
                arrayListX0.add((w0) pVar.f18719h.getValue());
            }
            List listA3 = a(arrayListX0);
            arrayList2 = new ArrayList();
            while (r2.hasNext()) {
                w0Var4 = (w0) obj10;
                if (w0Var4 instanceof v0) {
                    z16 = z3;
                } else {
                    z16 = z3;
                }
                if (!z16) {
                    arrayList2.add(obj10);
                }
            }
            Log.i(pVar.f18716e, "Results: keys=" + nm.m.M0(arrayList2, null, null, null, j8.j0.B, 31));
            if (z9) {
                z15 = z13;
            } else {
                z15 = z13;
            }
            if (!z15) {
                pVar.f18718g.setValue(nm.m.W0(arrayList2));
            }
            if (!z9) {
                List list9 = pVar.f18717f;
                gi.k.l(list9, "_searchResults");
                d(list9);
            }
            return mm.n.f17980a;
        }
    }

    public final void c(List list) {
        Object next;
        List list2 = this.f18717f;
        gi.k.l(list2, "_searchResults");
        synchronized (list2) {
            Iterator it = list.iterator();
            while (it.hasNext()) {
                String str = (String) it.next();
                List list3 = this.f18717f;
                gi.k.l(list3, "_searchResults");
                Iterator it2 = list3.iterator();
                do {
                    if (!it2.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it2.next();
                } while (!gi.k.d(((w0) next).f4268a, str));
                w0 w0Var = (w0) next;
                if (w0Var != null) {
                    List list4 = this.f18717f;
                    list4.set(list4.indexOf(w0Var), new v0(w0Var.f4268a, w0Var.f4269b));
                }
            }
        }
    }

    public final List e(List list) {
        Integer num;
        ArrayList arrayList = new ArrayList();
        Iterator it = list.iterator();
        while (true) {
            boolean z2 = false;
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            String str = (String) next;
            q qVar = this.f18715d;
            qVar.getClass();
            gi.k.m(str, "informantKey");
            if (!gi.k.d(str, "PREDICT_CONTENTS") && (num = (Integer) qVar.f18724e.get(str)) != null && num.intValue() < qVar.f18721b) {
                z2 = true;
            }
            if (z2) {
                arrayList.add(next);
            }
        }
        List list2 = this.f18717f;
        gi.k.l(list2, "_searchResults");
        ArrayList arrayList2 = new ArrayList(cn.n.u0(list2, 10));
        Iterator it2 = list2.iterator();
        while (it2.hasNext()) {
            arrayList2.add(((w0) it2.next()).f4268a);
        }
        Iterator it3 = arrayList.iterator();
        int i6 = 0;
        while (true) {
            if (!it3.hasNext()) {
                i6 = -1;
                break;
            }
            if (!arrayList2.contains((String) it3.next())) {
                break;
            }
            i6++;
        }
        if (i6 <= 0) {
            gi.k.l(list2, "_searchResults");
            return list2;
        }
        int iIndexOf = arrayList2.indexOf(arrayList.get(i6 - 1));
        String str2 = this.f18716e;
        Log.i(str2, "strictOrderPolicy: " + i6 + " strict=" + arrayList);
        Log.i(str2, "strictOrderPolicy: " + iIndexOf + " ret=" + arrayList2);
        return list2.subList(0, iIndexOf + 1);
    }
}
