package ti;

import android.content.ComponentName;
import android.database.Cursor;
import android.os.CancellationSignal;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.samsung.app.honeyspace.edge.appsedge.data.db.AppsEdgeDatabase;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.ItemFactory;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.ComponentItem;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.FolderItem;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.Item;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.PairItem;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.RestoreItem;
import f3.l0;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class w implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ui.b f23222e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ItemFactory f23223h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final AppsEdgeDatabase f23224i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f23225j;

    @Inject
    public w(ui.b bVar, ItemFactory itemFactory, AppsEdgeDatabase appsEdgeDatabase) {
        gi.k.m(bVar, "itemDao");
        gi.k.m(itemFactory, "itemFactory");
        gi.k.m(appsEdgeDatabase, "database");
        this.f23222e = bVar;
        this.f23223h = itemFactory;
        this.f23224i = appsEdgeDatabase;
        this.f23225j = "AppsEdge.DBHelper";
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public static final Object a(w wVar, Continuation continuation) {
        q qVar;
        wVar.getClass();
        if (continuation instanceof q) {
            qVar = (q) continuation;
            int i6 = qVar.f23188j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                qVar.f23188j = i6 - Integer.MIN_VALUE;
            } else {
                qVar = new q(wVar, continuation);
            }
        } else {
            qVar = new q(wVar, continuation);
        }
        Object objD = qVar.f23186h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = qVar.f23188j;
        if (i10 != 0) {
            if (i10 == 1) {
                wVar = qVar.f23185e;
                uh.a.l0(objD);
            } else {
                if (i10 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(objD);
            }
            return mm.n.f17980a;
        }
        uh.a.l0(objD);
        LogTagBuildersKt.info(wVar, "rearrangePosition");
        qVar.f23185e = wVar;
        qVar.f23188j = 1;
        objD = ((ui.h) wVar.f23222e).d(qVar);
        if (objD == coroutine_suspended) {
            return coroutine_suspended;
        }
        ArrayList arrayList = new ArrayList();
        int i11 = 0;
        for (Object obj : (List) objD) {
            int i12 = i11 + 1;
            if (i11 < 0) {
                uh.a.k0();
                throw null;
            }
            ui.i iVar = (ui.i) obj;
            if (iVar.f24126d != i11) {
                iVar.f24126d = i11;
                arrayList.add(iVar);
            }
            i11 = i12;
        }
        ui.b bVar = wVar.f23222e;
        qVar.f23185e = null;
        qVar.f23188j = 2;
        ui.h hVar = (ui.h) bVar;
        hVar.getClass();
        if (tm.a.w0(hVar.f24117a, new ui.c(hVar, arrayList), qVar) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mm.n.f17980a;
    }

    /* JADX WARN: Code duplicated, block: B:34:0x00b3  */
    /* JADX WARN: Code duplicated, block: B:36:0x00cb  */
    /* JADX WARN: Code duplicated, block: B:37:0x00cd  */
    /* JADX WARN: Code duplicated, block: B:44:0x00d9  */
    /* JADX WARN: Code duplicated, block: B:47:0x00e9  */
    /* JADX WARN: Code duplicated, block: B:50:0x00ff  */
    /* JADX WARN: Code duplicated, block: B:53:0x0109  */
    /* JADX WARN: Code duplicated, block: B:56:0x0134  */
    /* JADX WARN: Code duplicated, block: B:60:0x0154  */
    /* JADX WARN: Code duplicated, block: B:63:0x0163  */
    /* JADX WARN: Code duplicated, block: B:65:0x016b  */
    /* JADX WARN: Code duplicated, block: B:68:0x0183 A[LOOP:0: B:61:0x015d->B:68:0x0183, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:73:0x0185 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:74:0x018a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:77:0x00d4 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x001c  */
    /* JADX WARN: Code duplicated, block: B:80:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:81:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:82:? A[RETURN, SYNTHETIC] */
    public static final Object b(w wVar, ui.i iVar, Continuation continuation) {
        r rVar;
        int i6;
        ArrayList arrayListX0;
        an.b it;
        Object next;
        Integer num;
        w wVar2;
        Iterator it2;
        Object objA;
        w wVar3;
        ArrayList arrayList;
        boolean z2;
        ui.i iVar2;
        ui.b bVar;
        ui.i iVar3;
        ui.i iVar4;
        w wVar4;
        int i10;
        ui.h hVar;
        Object next2;
        int i11;
        ui.i iVar5;
        ui.b bVar2;
        w wVar5 = wVar;
        ui.i iVar6 = iVar;
        wVar.getClass();
        if (continuation instanceof r) {
            rVar = (r) continuation;
            int i12 = rVar.f23195m;
            if ((i12 & Integer.MIN_VALUE) != 0) {
                rVar.f23195m = i12 - Integer.MIN_VALUE;
            } else {
                rVar = new r(wVar5, continuation);
            }
        } else {
            rVar = new r(wVar5, continuation);
        }
        Object objB = rVar.f23193k;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i13 = rVar.f23195m;
        mm.n nVar = mm.n.f17980a;
        int i14 = 0;
        if (i13 == 0) {
            uh.a.l0(objB);
            if (iVar6.f24123a > 0 && (i6 = iVar6.f24124b) != -1) {
                rVar.f23189e = wVar5;
                rVar.f23190h = iVar6;
                rVar.f23195m = 1;
                objB = ((ui.h) wVar5.f23222e).b(i6, rVar);
                if (objB == coroutine_suspended) {
                    return coroutine_suspended;
                }
                arrayListX0 = nm.m.X0((Collection) objB);
                it = uh.a.C(arrayListX0).iterator();
                do {
                    if (it.f538i) {
                        next = null;
                        break;
                    }
                    next = it.next();
                    if (((ui.i) arrayListX0.get(((Number) next).intValue())).f24123a == iVar6.f24123a) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                } while (!z2);
                num = (Integer) next;
                if (num != null) {
                }
                if (arrayListX0.size() == 1) {
                    ui.b bVar3 = wVar5.f23222e;
                    int i15 = iVar6.f24124b;
                    rVar.f23189e = wVar5;
                    rVar.f23190h = iVar6;
                    rVar.f23191i = arrayListX0;
                    rVar.f23195m = 2;
                    objA = ((ui.h) bVar3).a(i15, rVar);
                    if (objA == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    wVar3 = wVar5;
                    arrayList = arrayListX0;
                    objB = objA;
                    iVar2 = (ui.i) objB;
                    if (iVar2 != null) {
                        ((ui.i) arrayList.get(0)).f24124b = -1;
                        ((ui.i) arrayList.get(0)).f24126d = iVar2.f24126d;
                        bVar = wVar3.f23222e;
                        iVar3 = (ui.i) arrayList.get(0);
                        rVar.f23189e = wVar3;
                        rVar.f23190h = iVar6;
                        rVar.f23191i = null;
                        rVar.f23195m = 3;
                        if (((ui.h) bVar).h(iVar3, rVar) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        iVar4 = iVar6;
                        wVar4 = wVar3;
                        ui.b bVar4 = wVar4.f23222e;
                        i10 = iVar4.f24124b;
                        rVar.f23189e = null;
                        rVar.f23190h = null;
                        rVar.f23195m = 4;
                        hVar = (ui.h) bVar4;
                        hVar.getClass();
                        if (gi.k.w(hVar.f24117a, new ui.d(i10, i14, hVar), rVar) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                } else {
                    wVar2 = wVar5;
                    it2 = arrayListX0.iterator();
                    while (it2.hasNext()) {
                        next2 = it2.next();
                        i11 = i14 + 1;
                        if (i14 < 0) {
                            uh.a.k0();
                            throw null;
                        }
                        iVar5 = (ui.i) next2;
                        iVar5.f24126d = i14;
                        bVar2 = wVar2.f23222e;
                        rVar.f23189e = wVar2;
                        rVar.f23190h = it2;
                        rVar.f23192j = i11;
                        rVar.f23195m = 5;
                        if (((ui.h) bVar2).h(iVar5, rVar) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        i14 = i11;
                    }
                }
            }
        } else if (i13 == 1) {
            ui.i iVar7 = (ui.i) rVar.f23190h;
            w wVar6 = rVar.f23189e;
            uh.a.l0(objB);
            iVar6 = iVar7;
            wVar5 = wVar6;
            arrayListX0 = nm.m.X0((Collection) objB);
            it = uh.a.C(arrayListX0).iterator();
            do {
                if (it.f538i) {
                    next = null;
                    break;
                }
                next = it.next();
                if (((ui.i) arrayListX0.get(((Number) next).intValue())).f24123a == iVar6.f24123a) {
                    z2 = true;
                } else {
                    z2 = false;
                }
            } while (!z2);
            num = (Integer) next;
            if (num != null) {
            }
            if (arrayListX0.size() == 1) {
                ui.b bVar5 = wVar5.f23222e;
                int i16 = iVar6.f24124b;
                rVar.f23189e = wVar5;
                rVar.f23190h = iVar6;
                rVar.f23191i = arrayListX0;
                rVar.f23195m = 2;
                objA = ((ui.h) bVar5).a(i16, rVar);
                if (objA == coroutine_suspended) {
                    return coroutine_suspended;
                }
                wVar3 = wVar5;
                arrayList = arrayListX0;
                objB = objA;
                iVar2 = (ui.i) objB;
                if (iVar2 != null) {
                    ((ui.i) arrayList.get(0)).f24124b = -1;
                    ((ui.i) arrayList.get(0)).f24126d = iVar2.f24126d;
                    bVar = wVar3.f23222e;
                    iVar3 = (ui.i) arrayList.get(0);
                    rVar.f23189e = wVar3;
                    rVar.f23190h = iVar6;
                    rVar.f23191i = null;
                    rVar.f23195m = 3;
                    if (((ui.h) bVar).h(iVar3, rVar) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    iVar4 = iVar6;
                    wVar4 = wVar3;
                    ui.b bVar6 = wVar4.f23222e;
                    i10 = iVar4.f24124b;
                    rVar.f23189e = null;
                    rVar.f23190h = null;
                    rVar.f23195m = 4;
                    hVar = (ui.h) bVar6;
                    hVar.getClass();
                    if (gi.k.w(hVar.f24117a, new ui.d(i10, i14, hVar), rVar) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else {
                wVar2 = wVar5;
                it2 = arrayListX0.iterator();
                while (it2.hasNext()) {
                    next2 = it2.next();
                    i11 = i14 + 1;
                    if (i14 < 0) {
                        uh.a.k0();
                        throw null;
                    }
                    iVar5 = (ui.i) next2;
                    iVar5.f24126d = i14;
                    bVar2 = wVar2.f23222e;
                    rVar.f23189e = wVar2;
                    rVar.f23190h = it2;
                    rVar.f23192j = i11;
                    rVar.f23195m = 5;
                    if (((ui.h) bVar2).h(iVar5, rVar) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    i14 = i11;
                }
            }
        } else if (i13 == 2) {
            arrayList = rVar.f23191i;
            iVar6 = (ui.i) rVar.f23190h;
            wVar3 = rVar.f23189e;
            uh.a.l0(objB);
            iVar2 = (ui.i) objB;
            if (iVar2 != null) {
                ((ui.i) arrayList.get(0)).f24124b = -1;
                ((ui.i) arrayList.get(0)).f24126d = iVar2.f24126d;
                bVar = wVar3.f23222e;
                iVar3 = (ui.i) arrayList.get(0);
                rVar.f23189e = wVar3;
                rVar.f23190h = iVar6;
                rVar.f23191i = null;
                rVar.f23195m = 3;
                if (((ui.h) bVar).h(iVar3, rVar) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                iVar4 = iVar6;
                wVar4 = wVar3;
                ui.b bVar7 = wVar4.f23222e;
                i10 = iVar4.f24124b;
                rVar.f23189e = null;
                rVar.f23190h = null;
                rVar.f23195m = 4;
                hVar = (ui.h) bVar7;
                hVar.getClass();
                if (gi.k.w(hVar.f24117a, new ui.d(i10, i14, hVar), rVar) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else if (i13 == 3) {
            iVar4 = (ui.i) rVar.f23190h;
            wVar4 = rVar.f23189e;
            uh.a.l0(objB);
            ui.b bVar8 = wVar4.f23222e;
            i10 = iVar4.f24124b;
            rVar.f23189e = null;
            rVar.f23190h = null;
            rVar.f23195m = 4;
            hVar = (ui.h) bVar8;
            hVar.getClass();
            if (gi.k.w(hVar.f24117a, new ui.d(i10, i14, hVar), rVar) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else if (i13 == 4) {
            uh.a.l0(objB);
        } else {
            if (i13 != 5) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            i14 = rVar.f23192j;
            it2 = (Iterator) rVar.f23190h;
            wVar2 = rVar.f23189e;
            uh.a.l0(objB);
            while (it2.hasNext()) {
                next2 = it2.next();
                i11 = i14 + 1;
                if (i14 < 0) {
                    uh.a.k0();
                    throw null;
                }
                iVar5 = (ui.i) next2;
                iVar5.f24126d = i14;
                bVar2 = wVar2.f23222e;
                rVar.f23189e = wVar2;
                rVar.f23190h = it2;
                rVar.f23192j = i11;
                rVar.f23195m = 5;
                if (((ui.h) bVar2).h(iVar5, rVar) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                i14 = i11;
            }
        }
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object c(int i6, Item item, Continuation continuation) {
        d dVar;
        Iterator<Item> it;
        w wVar;
        int i10;
        long j10;
        if (continuation instanceof d) {
            dVar = (d) continuation;
            int i11 = dVar.f23099m;
            if ((i11 & Integer.MIN_VALUE) != 0) {
                dVar.f23099m = i11 - Integer.MIN_VALUE;
            } else {
                dVar = new d(this, continuation);
            }
        } else {
            dVar = new d(this, continuation);
        }
        Object objG = dVar.f23097k;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i12 = dVar.f23099m;
        mm.n nVar = mm.n.f17980a;
        if (i12 != 0) {
            if (i12 == 1) {
                uh.a.l0(objG);
            }
            if (i12 == 2) {
                item = (Item) dVar.f23094h;
                this = dVar.f23093e;
                uh.a.l0(objG);
                long jLongValue = ((Number) objG).longValue();
                it = ((FolderItem) item).getItemList().iterator();
                wVar = this;
                i10 = 0;
                j10 = jLongValue;
            } else if (i12 == 3) {
                i10 = dVar.f23096j;
                j10 = dVar.f23095i;
                it = (Iterator) dVar.f23094h;
                wVar = dVar.f23093e;
                uh.a.l0(objG);
            } else {
                if (i12 != 4) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(objG);
            }
            return nVar;
        }
        uh.a.l0(objG);
        LogTagBuildersKt.info(this, "addItem : pos=" + i6 + " item=" + item);
        boolean z2 = item instanceof ComponentItem ? true : item instanceof RestoreItem;
        ui.b bVar = this.f23222e;
        if (z2) {
            item.getData().f24126d = i6;
            ui.i data = item.getData();
            dVar.f23099m = 1;
            return ((ui.h) bVar).g(data, dVar) == coroutine_suspended ? coroutine_suspended : nVar;
        }
        if (item instanceof FolderItem) {
            item.getData().f24126d = i6;
            ui.i data2 = item.getData();
            dVar.f23093e = this;
            dVar.f23094h = item;
            dVar.f23099m = 2;
            objG = ((ui.h) bVar).g(data2, dVar);
            if (objG == coroutine_suspended) {
                return coroutine_suspended;
            }
            long jLongValue2 = ((Number) objG).longValue();
            it = ((FolderItem) item).getItemList().iterator();
            wVar = this;
            i10 = 0;
            j10 = jLongValue2;
        } else {
            if (!(item instanceof PairItem) || item.getKey() == null) {
                return nVar;
            }
            item.getData().f24126d = i6;
            item.getData().f24132j = item.getKey();
            ui.i data3 = item.getData();
            dVar.f23099m = 4;
            if (((ui.h) bVar).g(data3, dVar) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return nVar;
        while (it.hasNext()) {
            int i13 = i10 + 1;
            Item next = it.next();
            next.getData().f24124b = (int) j10;
            next.getData().f24126d = i10;
            ui.b bVar2 = wVar.f23222e;
            ui.i data4 = next.getData();
            dVar.f23093e = wVar;
            dVar.f23094h = it;
            dVar.f23095i = j10;
            dVar.f23096j = i13;
            dVar.f23099m = 3;
            if (((ui.h) bVar2).g(data4, dVar) == coroutine_suspended) {
                return coroutine_suspended;
            }
            i10 = i13;
        }
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object d(Item item, Continuation continuation) {
        c cVar;
        if (continuation instanceof c) {
            cVar = (c) continuation;
            int i6 = cVar.f23091k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                cVar.f23091k = i6 - Integer.MIN_VALUE;
            } else {
                cVar = new c(this, continuation);
            }
        } else {
            cVar = new c(this, continuation);
        }
        Object objV = cVar.f23089i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = cVar.f23091k;
        if (i10 != 0) {
            if (i10 == 1) {
                this = cVar.f23088h;
                item = cVar.f23087e;
                uh.a.l0(objV);
            } else {
                if (i10 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(objV);
            }
            return mm.n.f17980a;
        }
        uh.a.l0(objV);
        cVar.f23087e = item;
        cVar.f23088h = this;
        cVar.f23091k = 1;
        ui.h hVar = (ui.h) this.f23222e;
        hVar.getClass();
        l0 l0VarY = l0.Y(0, "SELECT COUNT(position) FROM item WHERE container_id == -1");
        objV = gi.k.v(hVar.f24117a, new CancellationSignal(), new ui.e(hVar, l0VarY, 7), cVar);
        if (objV == coroutine_suspended) {
            return coroutine_suspended;
        }
        int iIntValue = ((Number) objV).intValue();
        cVar.f23087e = null;
        cVar.f23088h = null;
        cVar.f23091k = 2;
        if (this.c(iIntValue, item, cVar) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mm.n.f17980a;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object e(Item item, Continuation continuation) {
        e eVar;
        if (continuation instanceof e) {
            eVar = (e) continuation;
            int i6 = eVar.f23107i;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                eVar.f23107i = i6 - Integer.MIN_VALUE;
            } else {
                eVar = new e(this, continuation);
            }
        } else {
            eVar = new e(this, continuation);
        }
        Object obj = eVar.f23105e;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = eVar.f23107i;
        if (i10 == 0) {
            uh.a.l0(obj);
            LogTagBuildersKt.info(this, "addItemAfterCheck : item=" + item);
            String str = item.getData().f24127e;
            int i11 = item.getData().f24128f;
            ui.h hVar = (ui.h) this.f23222e;
            hVar.getClass();
            l0 l0VarY = l0.Y(2, "SELECT EXISTS(SELECT * FROM item WHERE component_name = ? AND user_id = ?)");
            if (str == null) {
                l0VarY.L(1);
            } else {
                l0VarY.i(1, str);
            }
            l0VarY.x(2, i11);
            f3.d0 d0Var = hVar.f24117a;
            d0Var.b();
            Cursor cursorT = zn.a.T(d0Var, l0VarY);
            try {
                boolean z2 = cursorT.moveToFirst() && cursorT.getInt(0) != 0;
                cursorT.close();
                l0VarY.Z();
                if (z2) {
                    LogTagBuildersKt.info(this, "already exist : item=" + item);
                    return Boxing.boxBoolean(false);
                }
                eVar.f23107i = 1;
                if (d(item, eVar) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } catch (Throwable th2) {
                cursorT.close();
                l0VarY.Z();
                throw th2;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return Boxing.boxBoolean(true);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object f(int i6, int i10, ui.i iVar, Continuation continuation) {
        g gVar;
        kotlin.jvm.internal.x xVar;
        if (continuation instanceof g) {
            gVar = (g) continuation;
            int i11 = gVar.f23124j;
            if ((i11 & Integer.MIN_VALUE) != 0) {
                gVar.f23124j = i11 - Integer.MIN_VALUE;
            } else {
                gVar = new g(this, continuation);
            }
        } else {
            gVar = new g(this, continuation);
        }
        Object obj = gVar.f23122h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i12 = gVar.f23124j;
        if (i12 == 0) {
            uh.a.l0(obj);
            LogTagBuildersKt.info(this, "createFolder : " + i6 + " -> " + i10 + " item=" + iVar);
            if (i6 == i10) {
                return Boxing.boxInt(-1);
            }
            kotlin.jvm.internal.x xVar2 = new kotlin.jvm.internal.x();
            xVar2.f16617e = -1;
            h hVar = new h(i6, i10, xVar2, this, iVar, null);
            gVar.f23121e = xVar2;
            gVar.f23124j = 1;
            if (tm.a.w0(this.f23224i, hVar, gVar) == coroutine_suspended) {
                return coroutine_suspended;
            }
            xVar = xVar2;
        } else {
            if (i12 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            xVar = gVar.f23121e;
            uh.a.l0(obj);
        }
        return Boxing.boxInt(xVar.f16617e);
    }

    public final Object g(Continuation continuation) {
        LogTagBuildersKt.info(this, "deleteAllItems");
        ui.h hVar = (ui.h) this.f23222e;
        hVar.getClass();
        Object objW = gi.k.w(hVar.f24117a, new w8.k(1, hVar), continuation);
        return objW == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objW : mm.n.f17980a;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f23225j;
    }

    public final Object h(int i6, Continuation continuation) {
        LogTagBuildersKt.info(this, "deleteItem : id=" + i6);
        return tm.a.w0(this.f23224i, new i(this, i6, null), continuation);
    }

    public final Object i(int i6, Continuation continuation) {
        LogTagBuildersKt.info(this, "deleteItemInFolder : id=" + i6);
        return tm.a.w0(this.f23224i, new j(this, i6, null), continuation);
    }

    public final ArrayList j() {
        LogTagBuildersKt.debug(this, "getAllItems");
        ui.h hVar = (ui.h) this.f23222e;
        hVar.getClass();
        l0 l0VarY = l0.Y(0, "SELECT * FROM item ORDER BY position");
        f3.d0 d0Var = hVar.f24117a;
        d0Var.b();
        Cursor cursorT = zn.a.T(d0Var, l0VarY);
        try {
            int iU = xn.s.u(cursorT, "id");
            int iU2 = xn.s.u(cursorT, "container_id");
            int iU3 = xn.s.u(cursorT, SALogging.Constants.Detail.KEY_TYPE);
            int iU4 = xn.s.u(cursorT, SALoggingUtils.SA_POSITION);
            int iU5 = xn.s.u(cursorT, "component_name");
            int iU6 = xn.s.u(cursorT, "user_id");
            int iU7 = xn.s.u(cursorT, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
            int iU8 = xn.s.u(cursorT, "color_index");
            int iU9 = xn.s.u(cursorT, ParserConstants.ATTR_OPTIONS);
            int iU10 = xn.s.u(cursorT, "intent");
            ArrayList arrayList = new ArrayList(cursorT.getCount());
            while (cursorT.moveToNext()) {
                arrayList.add(new ui.i(cursorT.getInt(iU), cursorT.getInt(iU2), cursorT.getInt(iU3), cursorT.getInt(iU4), cursorT.isNull(iU5) ? null : cursorT.getString(iU5), cursorT.getInt(iU6), cursorT.isNull(iU7) ? null : cursorT.getString(iU7), cursorT.getInt(iU8), cursorT.getInt(iU9), cursorT.isNull(iU10) ? null : cursorT.getString(iU10)));
            }
            return arrayList;
        } finally {
            cursorT.close();
            l0VarY.Z();
        }
    }

    public final Object k(Continuation continuation) {
        LogTagBuildersKt.debug(this, "getAllItemsFlow");
        ui.h hVar = (ui.h) this.f23222e;
        hVar.getClass();
        l0 l0VarY = l0.Y(0, "SELECT * FROM item ORDER BY position");
        return gi.k.v(hVar.f24117a, new CancellationSignal(), new ui.e(hVar, l0VarY, 5), continuation);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object l(Continuation continuation) {
        k kVar;
        if (continuation instanceof k) {
            kVar = (k) continuation;
            int i6 = kVar.f23155j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                kVar.f23155j = i6 - Integer.MIN_VALUE;
            } else {
                kVar = new k(this, continuation);
            }
        } else {
            kVar = new k(this, continuation);
        }
        Object objV = kVar.f23153h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = kVar.f23155j;
        if (i10 == 0) {
            uh.a.l0(objV);
            LogTagBuildersKt.debug(this, "getComponentItems");
            kVar.f23152e = this;
            kVar.f23155j = 1;
            ui.h hVar = (ui.h) this.f23222e;
            hVar.getClass();
            l0 l0VarY = l0.Y(0, "SELECT * FROM item WHERE type == 0");
            objV = gi.k.v(hVar.f24117a, new CancellationSignal(), new ui.e(hVar, l0VarY, 2), kVar);
            if (objV == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            this = kVar.f23152e;
            uh.a.l0(objV);
        }
        Iterable iterable = (Iterable) objV;
        ArrayList arrayList = new ArrayList(cn.n.u0(iterable, 10));
        Iterator it = iterable.iterator();
        while (it.hasNext()) {
            arrayList.add(this.f23223h.getItem((ui.i) it.next()));
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:30:0x0088  */
    /* JADX WARN: Code duplicated, block: B:38:0x0092 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:40:0x0082 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object m(int i6, Continuation continuation) {
        l lVar;
        List arrayList;
        Object objA;
        w wVar;
        List list;
        if (continuation instanceof l) {
            lVar = (l) continuation;
            int i10 = lVar.f23160k;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                lVar.f23160k = i10 - Integer.MIN_VALUE;
            } else {
                lVar = new l(this, continuation);
            }
        } else {
            lVar = new l(this, continuation);
        }
        Object obj = lVar.f23158i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = lVar.f23160k;
        if (i11 != 0) {
            if (i11 == 1) {
                List list2 = lVar.f23157h;
                w wVar2 = lVar.f23156e;
                uh.a.l0(obj);
                arrayList = list2;
                this = wVar2;
                objA = obj;
            } else {
                if (i11 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                list = lVar.f23157h;
                wVar = lVar.f23156e;
                uh.a.l0(obj);
            }
            for (ui.i iVar : (Iterable) obj) {
                if (iVar.f24125c == 0) {
                    list.add(wVar.f23223h.getItem(iVar));
                }
            }
            return list;
        }
        uh.a.l0(obj);
        arrayList = new ArrayList();
        lVar.f23156e = this;
        lVar.f23157h = arrayList;
        lVar.f23160k = 1;
        objA = ((ui.h) this.f23222e).a(i6, lVar);
        if (objA == coroutine_suspended) {
            return coroutine_suspended;
        }
        ui.i iVar2 = (ui.i) objA;
        if (iVar2 == null) {
            return arrayList;
        }
        int i12 = iVar2.f24125c;
        if (i12 != 2) {
            if (i12 != 0) {
                return arrayList;
            }
            arrayList.add(this.f23223h.getItem(iVar2));
            return arrayList;
        }
        ui.b bVar = this.f23222e;
        int i13 = iVar2.f24123a;
        lVar.f23156e = this;
        lVar.f23157h = arrayList;
        lVar.f23160k = 2;
        Object objB = ((ui.h) bVar).b(i13, lVar);
        if (objB == coroutine_suspended) {
            return coroutine_suspended;
        }
        wVar = this;
        list = arrayList;
        obj = objB;
        while (r8.hasNext()) {
            if (iVar.f24125c == 0) {
                list.add(wVar.f23223h.getItem(iVar));
            }
        }
        return list;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object n(Continuation continuation) {
        m mVar;
        if (continuation instanceof m) {
            mVar = (m) continuation;
            int i6 = mVar.f23164j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                mVar.f23164j = i6 - Integer.MIN_VALUE;
            } else {
                mVar = new m(this, continuation);
            }
        } else {
            mVar = new m(this, continuation);
        }
        Object objV = mVar.f23162h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = mVar.f23164j;
        if (i10 == 0) {
            uh.a.l0(objV);
            mVar.f23161e = this;
            mVar.f23164j = 1;
            ui.h hVar = (ui.h) this.f23222e;
            hVar.getClass();
            l0 l0VarY = l0.Y(0, "SELECT * FROM item WHERE type == 4");
            objV = gi.k.v(hVar.f24117a, new CancellationSignal(), new ui.e(hVar, l0VarY, 3), mVar);
            if (objV == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            this = mVar.f23161e;
            uh.a.l0(objV);
        }
        Iterable iterable = (Iterable) objV;
        ArrayList arrayList = new ArrayList(cn.n.u0(iterable, 10));
        Iterator it = iterable.iterator();
        while (it.hasNext()) {
            arrayList.add(this.f23223h.getItem((ui.i) it.next()));
        }
        return arrayList;
    }

    public final Object o(List list, Continuation continuation) {
        LogTagBuildersKt.info(this, "insertAllItems");
        ui.h hVar = (ui.h) this.f23222e;
        hVar.getClass();
        Object objW = gi.k.w(hVar.f24117a, new w8.g(3, hVar, list), continuation);
        return objW == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objW : mm.n.f17980a;
    }

    public final Object p(ui.i iVar, List list, SuspendLambda suspendLambda) {
        boolean z2 = list == null || list.isEmpty();
        mm.n nVar = mm.n.f17980a;
        if (z2) {
            return nVar;
        }
        Object objW0 = tm.a.w0(this.f23224i, new n(this, iVar, list, null), suspendLambda);
        return objW0 == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objW0 : nVar;
    }

    public final Object q(ui.i iVar, Continuation continuation) {
        LogTagBuildersKt.info(this, "insertItem : item=" + iVar);
        Object objW0 = tm.a.w0(this.f23224i, new o(this, iVar, null), continuation);
        return objW0 == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objW0 : mm.n.f17980a;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object r(int i6, int i10, Continuation continuation) {
        p pVar;
        if (continuation instanceof p) {
            pVar = (p) continuation;
            int i11 = pVar.f23184l;
            if ((i11 & Integer.MIN_VALUE) != 0) {
                pVar.f23184l = i11 - Integer.MIN_VALUE;
            } else {
                pVar = new p(this, continuation);
            }
        } else {
            pVar = new p(this, continuation);
        }
        Object objD = pVar.f23182j;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i12 = pVar.f23184l;
        mm.n nVar = mm.n.f17980a;
        if (i12 != 0) {
            if (i12 == 1) {
                i10 = pVar.f23181i;
                i6 = pVar.f23180h;
                this = pVar.f23179e;
                uh.a.l0(objD);
            } else {
                if (i12 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(objD);
            }
            return nVar;
        }
        uh.a.l0(objD);
        LogTagBuildersKt.info(this, "moveItem : " + i6 + " -> " + i10);
        if (i6 == i10) {
            return nVar;
        }
        pVar.f23179e = this;
        pVar.f23180h = i6;
        pVar.f23181i = i10;
        pVar.f23184l = 1;
        objD = ((ui.h) this.f23222e).d(pVar);
        if (objD == coroutine_suspended) {
            return coroutine_suspended;
        }
        ArrayList arrayListX0 = nm.m.X0((Collection) objD);
        if (i6 < arrayListX0.size() && i10 < arrayListX0.size()) {
            ui.i iVar = (ui.i) arrayListX0.get(i6);
            if (i6 > i10) {
                arrayListX0.remove(i6);
                arrayListX0.add(i10, iVar);
            } else {
                arrayListX0.add(Math.min(i10 + 1, arrayListX0.size()), iVar);
                arrayListX0.remove(i6);
            }
            int i13 = 0;
            for (Object obj : arrayListX0) {
                int i14 = i13 + 1;
                if (i13 < 0) {
                    uh.a.k0();
                    throw null;
                }
                ((ui.i) obj).f24126d = i13;
                i13 = i14;
            }
            ui.b bVar = this.f23222e;
            pVar.f23179e = null;
            pVar.f23184l = 2;
            ui.h hVar = (ui.h) bVar;
            hVar.getClass();
            if (tm.a.w0(hVar.f24117a, new ui.c(hVar, arrayListX0), pVar) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return nVar;
    }

    public final Object s(ui.i iVar, Continuation continuation) {
        Object objH = ((ui.h) this.f23222e).h(iVar, continuation);
        return objH == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objH : mm.n.f17980a;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object t(int i6, int i10, int i11, Continuation continuation) {
        s sVar;
        if (continuation instanceof s) {
            sVar = (s) continuation;
            int i12 = sVar.f23201l;
            if ((i12 & Integer.MIN_VALUE) != 0) {
                sVar.f23201l = i12 - Integer.MIN_VALUE;
            } else {
                sVar = new s(this, continuation);
            }
        } else {
            sVar = new s(this, continuation);
        }
        Object objE = sVar.f23199j;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i13 = sVar.f23201l;
        if (i13 != 0) {
            if (i13 == 1) {
                i11 = sVar.f23198i;
                i10 = sVar.f23197h;
                this = sVar.f23196e;
                uh.a.l0(objE);
            } else {
                if (i13 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(objE);
            }
            return mm.n.f17980a;
        }
        uh.a.l0(objE);
        LogTagBuildersKt.info(this, "updateFolderColor : color=" + i10);
        sVar.f23196e = this;
        sVar.f23197h = i10;
        sVar.f23198i = i11;
        sVar.f23201l = 1;
        objE = ((ui.h) this.f23222e).e(i6, sVar);
        if (objE == coroutine_suspended) {
            return coroutine_suspended;
        }
        ui.i iVar = (ui.i) objE;
        if (iVar != null) {
            iVar.f24130h = i10;
            iVar.f24131i = i11;
            ui.b bVar = this.f23222e;
            sVar.f23196e = null;
            sVar.f23201l = 2;
            if (((ui.h) bVar).h(iVar, sVar) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return mm.n.f17980a;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object u(int i6, int i10, int i11, ComponentName componentName, Continuation continuation) {
        t tVar;
        if (continuation instanceof t) {
            tVar = (t) continuation;
            int i12 = tVar.f23208m;
            if ((i12 & Integer.MIN_VALUE) != 0) {
                tVar.f23208m = i12 - Integer.MIN_VALUE;
            } else {
                tVar = new t(this, continuation);
            }
        } else {
            tVar = new t(this, continuation);
        }
        Object objF = tVar.f23206k;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i13 = tVar.f23208m;
        mm.n nVar = mm.n.f17980a;
        if (i13 != 0) {
            if (i13 == 1) {
                i11 = tVar.f23205j;
                i10 = tVar.f23204i;
                componentName = tVar.f23203h;
                this = tVar.f23202e;
                uh.a.l0(objF);
            } else {
                if (i13 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(objF);
            }
        }
        uh.a.l0(objF);
        LogTagBuildersKt.info(this, "updateFolderItem: id=" + i6 + " folderId=" + i10 + " pos=" + i11 + " component=" + componentName);
        tVar.f23202e = this;
        tVar.f23203h = componentName;
        tVar.f23204i = i10;
        tVar.f23205j = i11;
        tVar.f23208m = 1;
        objF = ((ui.h) this.f23222e).f(i6, i10, tVar);
        if (objF == coroutine_suspended) {
            return coroutine_suspended;
        }
        ui.i iVar = (ui.i) objF;
        if (iVar == null) {
            return nVar;
        }
        iVar.f24126d = i11;
        iVar.f24124b = i10;
        if (iVar.f24125c == 0) {
            String strFlattenToShortString = componentName.flattenToShortString();
            gi.k.l(strFlattenToShortString, "component.flattenToShortString()");
            iVar.f24127e = strFlattenToShortString;
        }
        ui.b bVar = this.f23222e;
        tVar.f23202e = null;
        tVar.f23203h = null;
        tVar.f23208m = 2;
        return ((ui.h) bVar).h(iVar, tVar) == coroutine_suspended ? coroutine_suspended : nVar;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object v(int i6, String str, Continuation continuation) {
        v vVar;
        if (continuation instanceof v) {
            vVar = (v) continuation;
            int i10 = vVar.f23221k;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                vVar.f23221k = i10 - Integer.MIN_VALUE;
            } else {
                vVar = new v(this, continuation);
            }
        } else {
            vVar = new v(this, continuation);
        }
        Object objE = vVar.f23219i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = vVar.f23221k;
        if (i11 != 0) {
            if (i11 == 1) {
                str = vVar.f23218h;
                this = vVar.f23217e;
                uh.a.l0(objE);
            } else {
                if (i11 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(objE);
            }
            return mm.n.f17980a;
        }
        uh.a.l0(objE);
        LogTagBuildersKt.info(this, "updateFolderTitle : name=" + str);
        vVar.f23217e = this;
        vVar.f23218h = str;
        vVar.f23221k = 1;
        objE = ((ui.h) this.f23222e).e(i6, vVar);
        if (objE == coroutine_suspended) {
            return coroutine_suspended;
        }
        ui.i iVar = (ui.i) objE;
        if (iVar != null) {
            gi.k.m(str, "<set-?>");
            iVar.f24129g = str;
            ui.b bVar = this.f23222e;
            vVar.f23217e = null;
            vVar.f23218h = null;
            vVar.f23221k = 2;
            if (((ui.h) bVar).h(iVar, vVar) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return mm.n.f17980a;
    }
}
