package xa;

import androidx.picker.widget.SeslAppPickerSelectLayout;
import com.honeyspace.sdk.source.entity.LocateAppEventData;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f25264e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ l f25265h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(l lVar, Continuation continuation) {
        super(2, continuation);
        this.f25265h = lVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        g gVar = new g(this.f25265h, continuation);
        gVar.f25264e = obj;
        return gVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        g gVar = (g) create((LocateAppEventData) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        gVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        LocateAppEventData locateAppEventData = (LocateAppEventData) this.f25264e;
        String packageName = locateAppEventData.getComponentName().getPackageName();
        gi.k.l(packageName, "it.componentName.packageName");
        String className = locateAppEventData.getComponentName().getClassName();
        gi.k.l(className, "it.componentName.className");
        n2.c cVar = new n2.c(packageName, locateAppEventData.getUser().semGetIdentifier(), className);
        SeslAppPickerSelectLayout seslAppPickerSelectLayout = this.f25265h.f25279m;
        if (seslAppPickerSelectLayout != null) {
            seslAppPickerSelectLayout.m(cVar);
            return n.f17980a;
        }
        gi.k.Z("appPickerView");
        throw null;
    }
}
