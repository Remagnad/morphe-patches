package s9;

import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;

/* JADX INFO: loaded from: classes.dex */
public final class b1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final List f22107a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final List f22108b;

    public b1(List list, List list2) {
        gi.k.m(list, "prevResults");
        gi.k.m(list2, "nextResults");
        this.f22107a = list;
        this.f22108b = list2;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0019  */
    /* JADX WARN: Code duplicated, block: B:86:0x0176  */
    /* JADX WARN: Code duplicated, block: B:88:0x0185 A[RETURN] */
    public final Object a(y0 y0Var, Continuation continuation) {
        a1 a1Var;
        List list;
        boolean z2;
        boolean z3;
        boolean z9;
        List list2;
        y0 y0Var2;
        ArrayList arrayList;
        y0 y0Var3;
        List list3;
        y0 y0Var4 = y0Var;
        if (continuation instanceof a1) {
            a1Var = (a1) continuation;
            int i6 = a1Var.f22096l;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                a1Var.f22096l = i6 - Integer.MIN_VALUE;
            } else {
                a1Var = new a1(this, continuation);
            }
        } else {
            a1Var = new a1(this, continuation);
        }
        Object obj = a1Var.f22094j;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = a1Var.f22096l;
        mm.n nVar = mm.n.f17980a;
        if (i10 != 0) {
            if (i10 == 1) {
                ArrayList arrayList2 = a1Var.f22093i;
                List list4 = a1Var.f22092h;
                y0 y0Var5 = a1Var.f22091e;
                uh.a.l0(obj);
                list2 = list4;
                y0Var2 = y0Var5;
                arrayList = arrayList2;
            } else if (i10 == 2) {
                List list5 = a1Var.f22092h;
                y0 y0Var6 = a1Var.f22091e;
                uh.a.l0(obj);
                list3 = list5;
                y0Var3 = y0Var6;
                if (!list3.isEmpty()) {
                    a1Var.f22091e = null;
                    a1Var.f22092h = null;
                    a1Var.f22093i = null;
                    a1Var.f22096l = 3;
                    if (y0Var3.a(list3) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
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
        ArrayList arrayList3 = new ArrayList();
        List list6 = this.f22108b;
        Iterator it = list6.iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            list = this.f22107a;
            if (!zHasNext) {
                break;
            }
            Object next = it.next();
            c9.w0 w0Var = (c9.w0) next;
            if (!(list instanceof Collection) || !list.isEmpty()) {
                Iterator it2 = list.iterator();
                while (true) {
                    if (!it2.hasNext()) {
                        z9 = false;
                        break;
                    }
                    c9.w0 w0Var2 = (c9.w0) it2.next();
                    if (gi.k.d(w0Var2.f(), w0Var.f()) && !gi.k.d(w0Var2, w0Var)) {
                        z9 = true;
                        break;
                    }
                }
            } else {
                z9 = false;
                break;
            }
            if (z9) {
                arrayList3.add(next);
            }
        }
        ArrayList arrayList4 = new ArrayList();
        for (Object obj2 : list6) {
            c9.w0 w0Var3 = (c9.w0) obj2;
            if (!(list instanceof Collection) || !list.isEmpty()) {
                Iterator it3 = list.iterator();
                while (true) {
                    if (!it3.hasNext()) {
                        z3 = false;
                        break;
                    }
                    if (gi.k.d(((c9.w0) it3.next()).f(), w0Var3.f())) {
                        z3 = true;
                        break;
                    }
                }
            } else {
                z3 = false;
                break;
            }
            if (!z3) {
                arrayList4.add(obj2);
            }
        }
        ArrayList arrayList5 = new ArrayList();
        for (Object obj3 : list) {
            c9.w0 w0Var4 = (c9.w0) obj3;
            if (list6.isEmpty()) {
                z2 = false;
                break;
            }
            Iterator it4 = list6.iterator();
            while (true) {
                if (!it4.hasNext()) {
                    z2 = false;
                    break;
                }
                if (gi.k.d(((c9.w0) it4.next()).f(), w0Var4.f())) {
                    z2 = true;
                    break;
                }
            }
            if (!z2) {
                arrayList5.add(obj3);
            }
        }
        arrayList = arrayList4;
        y0Var2 = y0Var4;
        list2 = arrayList3;
        if (!arrayList5.isEmpty()) {
            a1Var.f22091e = y0Var4;
            a1Var.f22092h = arrayList3;
            a1Var.f22093i = arrayList4;
            a1Var.f22096l = 1;
            ArrayList arrayListB = y0Var4.b(arrayList5);
            arrayList = arrayList4;
            y0Var2 = y0Var4;
            list2 = arrayList3;
            if (arrayListB == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        list3 = arrayList;
        y0Var3 = y0Var2;
        if (!list2.isEmpty()) {
            a1Var.f22091e = y0Var2;
            a1Var.f22092h = arrayList;
            a1Var.f22093i = null;
            a1Var.f22096l = 2;
            Object objC = y0Var2.c(list2, a1Var);
            list3 = arrayList;
            y0Var3 = y0Var2;
            if (objC == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        if (!list3.isEmpty()) {
            a1Var.f22091e = null;
            a1Var.f22092h = null;
            a1Var.f22093i = null;
            a1Var.f22096l = 3;
            if (y0Var3.a(list3) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return nVar;
    }
}
