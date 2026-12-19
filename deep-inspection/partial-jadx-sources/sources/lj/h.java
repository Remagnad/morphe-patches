package lj;

import com.honeyspace.sdk.source.entity.ComponentKey;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.Item;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import ti.w;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f17152e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ m f17153h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ComponentKey f17154i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(m mVar, ComponentKey componentKey, Continuation continuation) {
        super(2, continuation);
        this.f17153h = mVar;
        this.f17154i = componentKey;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new h(this.f17153h, this.f17154i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((h) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        boolean z2;
        Object objE;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17152e;
        ComponentKey componentKey = this.f17154i;
        m mVar = this.f17153h;
        if (i6 == 0) {
            uh.a.l0(obj);
            w wVar = mVar.f17181j;
            String strFlattenToShortString = componentKey.getComponentName().flattenToShortString();
            gi.k.l(strFlattenToShortString, "component.componentName.flattenToShortString()");
            Item item = mVar.f17182k.getItem(new ui.i(0, 0, 0, strFlattenToShortString, componentKey.getUserId(), (String) null, 0, 0, (String) null, 971));
            z2 = true;
            this.f17152e = 1;
            objE = wVar.e(item, this);
            if (objE == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            objE = obj;
            z2 = true;
        }
        if (((Boolean) objE).booleanValue()) {
            ArrayList arrayList = new ArrayList();
            arrayList.add(componentKey);
            m.c(mVar, arrayList, z2);
        }
        return mVar.f17187p;
    }
}
