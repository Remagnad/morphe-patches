package lk;

import com.honeyspace.common.utils.BixbySearchUtils;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.samsung.app.honeyspace.edge.fromrecent.entity.FromRecentItem;
import java.util.ArrayList;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class q extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ String f17256e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ t f17257h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q(t tVar, String str, Continuation continuation) {
        super(2, continuation);
        this.f17256e = str;
        this.f17257h = tVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new q(this.f17257h, this.f17256e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((q) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        ArrayList arrayList = new ArrayList();
        String str = this.f17256e;
        boolean z2 = str.length() == 0;
        t tVar = this.f17257h;
        if (z2) {
            Iterator it = tVar.f17272r.iterator();
            while (it.hasNext()) {
                arrayList.add(((FromRecentItem) it.next()).copy(str));
            }
        } else {
            for (ComponentKey componentKey : nm.m.E0(BixbySearchUtils.INSTANCE.getSearchResult(tVar.f17261e, str))) {
                ArrayList arrayList2 = new ArrayList();
                for (FromRecentItem fromRecentItem : tVar.f17272r) {
                    if (gi.k.d(fromRecentItem.getComponent().getPackageName(), componentKey.getComponentName().getPackageName())) {
                        arrayList2.add(fromRecentItem.copy(str));
                    }
                }
                if (!arrayList2.isEmpty()) {
                    arrayList.addAll(arrayList2);
                }
            }
        }
        return arrayList;
    }
}
