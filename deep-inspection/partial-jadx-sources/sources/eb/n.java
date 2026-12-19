package eb;

import android.content.Intent;
import androidx.databinding.ObservableArrayList;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.NoSuchElementException;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f9478e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ o0 f9479h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(o0 o0Var, Continuation continuation) {
        super(2, continuation);
        this.f9479h = o0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        n nVar = new n(this.f9479h, continuation);
        nVar.f9478e = obj;
        return nVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((n) create((Intent) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        String stringExtra;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Intent intent = (Intent) this.f9478e;
        o0 o0Var = this.f9479h;
        boolean z2 = o0Var.n().f13072j0;
        mm.n nVar = mm.n.f17980a;
        if (!z2 || (stringExtra = intent.getStringExtra("android.intent.extra.SUBJECT")) == null) {
            return nVar;
        }
        j8.m0 m0VarM = o0Var.m();
        bb.g gVar = o0Var.f9503n;
        hb.i0 i0Var = (hb.i0) m0VarM.f15040k;
        ObservableArrayList observableArrayList = i0Var.f13073k;
        ArrayList arrayList = new ArrayList();
        Iterator<T> it = observableArrayList.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            String packageName = ((cb.n) next).c().getPackageName();
            gi.k.l(packageName, "item.getComponentName().packageName");
            if (packageName.length() > 0) {
                arrayList.add(next);
            }
        }
        ArrayList arrayList2 = new ArrayList(cn.n.u0(arrayList, 10));
        Iterator it2 = arrayList.iterator();
        while (it2.hasNext()) {
            arrayList2.add(j8.m0.c(((cb.n) it2.next()).c()));
        }
        if (arrayList2.contains(stringExtra)) {
            LogTagBuildersKt.info(m0VarM, "onFolderLockedAppChanged contains: " + stringExtra + " " + i0Var.d0());
            for (cb.n nVar2 : i0Var.f13073k) {
                String packageName2 = nVar2.c().getPackageName();
                gi.k.l(packageName2, "item.getComponentName().packageName");
                if ((packageName2.length() > 0) && gi.k.d(j8.m0.c(nVar2.c()), stringExtra)) {
                    BuildersKt__Builders_commonKt.launch$default((CoroutineScope) m0VarM.f15037h, null, null, new z0(nVar2, i0Var, gVar, null), 3, null);
                }
            }
            throw new NoSuchElementException("Collection contains no element matching the predicate.");
        }
        return nVar;
    }
}
