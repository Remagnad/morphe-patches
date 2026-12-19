package kd;

import android.content.Context;
import android.support.v4.media.e;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Set;
import java.util.concurrent.CopyOnWriteArrayList;
import javax.inject.Inject;
import jc.q1;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.CoroutineScope;
import md.a0;
import md.v;
import mm.j;
import mm.n;
import nm.m;

/* JADX INFO: loaded from: classes2.dex */
public final class d implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f16457e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineScope f16458h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final v f16459i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f16460j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ld.b f16461k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final j f16462l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final CopyOnWriteArrayList f16463m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final CopyOnWriteArrayList f16464n;

    @Inject
    public d(@ApplicationContext Context context, CoroutineScope coroutineScope, v vVar, HoneyDataSource honeyDataSource) {
        k.m(context, "context");
        k.m(coroutineScope, "scope");
        k.m(vVar, "itemMaker");
        k.m(honeyDataSource, "honeyDataSource");
        this.f16457e = context;
        this.f16458h = coroutineScope;
        this.f16459i = vVar;
        this.f16460j = "SuggestedItemsFacade";
        this.f16461k = new ld.b(context, honeyDataSource, coroutineScope);
        this.f16462l = k.G(new hc.c(12, this));
        this.f16463m = new CopyOnWriteArrayList();
        this.f16464n = new CopyOnWriteArrayList();
    }

    /* JADX WARN: Code duplicated, block: B:32:0x00f2 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:33:0x00f3  */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object a(boolean z2, boolean z3, int i6, Continuation continuation) {
        a aVar;
        CopyOnWriteArrayList copyOnWriteArrayList;
        Object objC;
        int i10;
        CopyOnWriteArrayList copyOnWriteArrayList2;
        CopyOnWriteArrayList copyOnWriteArrayList3;
        Object objB;
        CopyOnWriteArrayList copyOnWriteArrayList4;
        if (continuation instanceof a) {
            aVar = (a) continuation;
            int i11 = aVar.f16445n;
            if ((i11 & Integer.MIN_VALUE) != 0) {
                aVar.f16445n = i11 - Integer.MIN_VALUE;
            } else {
                aVar = new a(this, continuation);
            }
        } else {
            aVar = new a(this, continuation);
        }
        Object obj = aVar.f16443l;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i12 = aVar.f16445n;
        n nVar = n.f17980a;
        if (i12 != 0) {
            if (i12 == 1) {
                boolean z9 = aVar.f16441j;
                int i13 = aVar.f16442k;
                boolean z10 = aVar.f16440i;
                copyOnWriteArrayList2 = aVar.f16439h;
                d dVar = (d) aVar.f16438e;
                uh.a.l0(obj);
                z3 = z9;
                this = dVar;
                objC = obj;
                i10 = i13;
                z2 = z10;
            } else {
                if (i12 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                copyOnWriteArrayList4 = (CopyOnWriteArrayList) aVar.f16438e;
                uh.a.l0(obj);
            }
            copyOnWriteArrayList4.addAll((Collection) obj);
            return nVar;
        }
        uh.a.l0(obj);
        CopyOnWriteArrayList copyOnWriteArrayList5 = this.f16463m;
        copyOnWriteArrayList5.clear();
        if (z3) {
            aVar.f16438e = this;
            aVar.f16439h = copyOnWriteArrayList5;
            aVar.f16440i = z2;
            aVar.f16442k = i6;
            aVar.f16441j = z3;
            aVar.f16445n = 1;
            ld.b bVar = this.f16461k;
            bVar.d(z2, true);
            Iterator it = m.Z0(bVar.a()).iterator();
            while (true) {
                boolean zHasNext = it.hasNext();
                copyOnWriteArrayList = this.f16464n;
                if (!zHasNext) {
                    break;
                }
                ComponentKey componentKey = (ComponentKey) it.next();
                LogTagBuildersKt.info(this, "filteredItem : " + componentKey);
                copyOnWriteArrayList.removeIf(new com.honeyspace.ui.common.widget.d(17, new a2.c(25, this, componentKey)));
            }
            objC = this.f16459i.c(copyOnWriteArrayList, i6, aVar);
            if (objC == coroutine_suspended) {
                return coroutine_suspended;
            }
            i10 = i6;
            copyOnWriteArrayList2 = copyOnWriteArrayList5;
        }
        copyOnWriteArrayList3 = this.f16463m;
        aVar.f16438e = copyOnWriteArrayList3;
        aVar.f16439h = null;
        aVar.f16445n = 2;
        objB = this.b(z2, z3, i6, aVar);
        if (objB == coroutine_suspended) {
            return coroutine_suspended;
        }
        obj = objB;
        copyOnWriteArrayList4 = copyOnWriteArrayList3;
        copyOnWriteArrayList4.addAll((Collection) obj);
        return nVar;
        copyOnWriteArrayList2.addAll((Collection) objC);
        LogTagBuildersKt.info(this, "after getFilteredDPSItems: " + this.f16463m.size() + " / max: " + i10);
        if (this.f16463m.size() >= i10) {
            return nVar;
        }
        i6 = i10;
        copyOnWriteArrayList3 = this.f16463m;
        aVar.f16438e = copyOnWriteArrayList3;
        aVar.f16439h = null;
        aVar.f16445n = 2;
        objB = this.b(z2, z3, i6, aVar);
        if (objB == coroutine_suspended) {
            return coroutine_suspended;
        }
        obj = objB;
        copyOnWriteArrayList4 = copyOnWriteArrayList3;
        copyOnWriteArrayList4.addAll((Collection) obj);
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object b(boolean z2, boolean z3, int i6, Continuation continuation) {
        b bVar;
        if (continuation instanceof b) {
            bVar = (b) continuation;
            int i10 = bVar.f16451l;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                bVar.f16451l = i10 - Integer.MIN_VALUE;
            } else {
                bVar = new b(this, continuation);
            }
        } else {
            bVar = new b(this, continuation);
        }
        Object objE = bVar.f16449j;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = bVar.f16451l;
        if (i11 != 0) {
            if (i11 == 1) {
                z3 = bVar.f16448i;
                z2 = bVar.f16447h;
                this = bVar.f16446e;
                uh.a.l0(objE);
            } else {
                if (i11 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(objE);
            }
        }
        uh.a.l0(objE);
        j jVar = this.f16462l;
        ((a0) jVar.getValue()).b(i6);
        bVar.f16446e = this;
        bVar.f16447h = z2;
        bVar.f16448i = z3;
        bVar.f16451l = 1;
        Object objD = ((a0) jVar.getValue()).d(bVar);
        if (objD != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
            objD = n.f17980a;
        }
        if (objD == coroutine_suspended) {
            return coroutine_suspended;
        }
        a0 a0Var = (a0) this.f16462l.getValue();
        ld.b bVar2 = this.f16461k;
        bVar2.d(z2, z3);
        Set setZ0 = m.Z0(bVar2.a());
        bVar2.getClass();
        Set setZ1 = m.Z0(new HashSet((HashSet) bVar2.f16848n.f16786i));
        bVar.f16446e = null;
        bVar.f16451l = 2;
        objE = a0Var.e(setZ0, setZ1, bVar);
        return objE == coroutine_suspended ? coroutine_suspended : objE;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object c(boolean z2, boolean z3, int i6, Continuation continuation) {
        c cVar;
        if (continuation instanceof c) {
            cVar = (c) continuation;
            int i10 = cVar.f16456k;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                cVar.f16456k = i10 - Integer.MIN_VALUE;
            } else {
                cVar = new c(this, continuation);
            }
        } else {
            cVar = new c(this, continuation);
        }
        Object obj = cVar.f16454i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = cVar.f16456k;
        int i12 = 1;
        if (i11 == 0) {
            uh.a.l0(obj);
            cVar.f16452e = this;
            cVar.f16453h = i6;
            cVar.f16456k = 1;
            if (a(z2, z3, i6, cVar) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            i6 = cVar.f16453h;
            this = cVar.f16452e;
            uh.a.l0(obj);
        }
        this.getClass();
        ArrayList<od.a> arrayList = new ArrayList();
        CopyOnWriteArrayList<od.a> copyOnWriteArrayList = this.f16463m;
        for (od.a aVar : copyOnWriteArrayList) {
            if (arrayList.size() == i6) {
                break;
            }
            arrayList.removeIf(new com.honeyspace.ui.common.widget.d(16, new q1(i12, aVar)));
            arrayList.add(aVar);
        }
        StringBuilder sbS = e.s("getFinalItems() : ", arrayList.size(), " / ", copyOnWriteArrayList.size(), ", ");
        sbS.append(i6);
        LogTagBuildersKt.info(this, sbS.toString());
        for (od.a aVar2 : arrayList) {
            CharSequence value = aVar2.f18927a.getLabel().getValue();
            LogTagBuildersKt.info(this, "getFinalItems : " + ((Object) value) + ", " + aVar2.f18927a.getComponent());
        }
        return arrayList;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f16460j;
    }
}
