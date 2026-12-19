package hc;

import android.content.ComponentName;
import android.os.UserHandle;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.LocateAppEventData;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import java.util.ArrayList;
import java.util.Set;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class g1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f13286e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ q1 f13287h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g1(q1 q1Var, Continuation continuation) {
        super(2, continuation);
        this.f13287h = q1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        g1 g1Var = new g1(this.f13287h, continuation);
        g1Var.f13286e = obj;
        return g1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        g1 g1Var = (g1) create((LocateAppEventData) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        g1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        LocateAppEventData locateAppEventData = (LocateAppEventData) this.f13286e;
        HotseatViewModel hotseatViewModelK = this.f13287h.k();
        ComponentName componentName = locateAppEventData.getComponentName();
        UserHandle user = locateAppEventData.getUser();
        hotseatViewModelK.getClass();
        gi.k.m(componentName, ExternalMethodEvent.COMPONENT_NAME);
        gi.k.m(user, "user");
        if (hotseatViewModelK.f7000o.isHomeOnlySpace()) {
            LogTagBuildersKt.info(hotseatViewModelK, "locateApp() componentName: " + componentName + ", user: " + user);
            for (fc.i iVar : hotseatViewModelK.P) {
                boolean z2 = iVar instanceof fc.c;
                Object obj2 = null;
                HoneyScreenManager honeyScreenManager = hotseatViewModelK.w;
                if (z2) {
                    fc.c cVar = (fc.c) iVar;
                    if (gi.k.d(cVar.f10975j.getComponent().getComponentName(), componentName) && gi.k.d(cVar.f10975j.getComponent().getUser(), user)) {
                        honeyScreenManager.gotoScreen(HomeScreen.Normal.INSTANCE);
                        hotseatViewModelK.A0.d(iVar, null);
                        break;
                    }
                } else if (iVar instanceof fc.f) {
                    Set<IconItem> setKeySet = ((fc.f) iVar).f10981j.getChildren().keySet();
                    ArrayList arrayList = new ArrayList();
                    for (Object obj3 : setKeySet) {
                        if (obj3 instanceof AppItem) {
                            arrayList.add(obj3);
                        }
                    }
                    for (Object obj4 : arrayList) {
                        AppItem appItem = (AppItem) obj4;
                        if (gi.k.d(appItem.getComponent().getComponentName(), componentName) && gi.k.d(appItem.getComponent().getUser(), user)) {
                            obj2 = obj4;
                            break;
                        }
                    }
                    AppItem appItem2 = (AppItem) obj2;
                    if (appItem2 != null) {
                        honeyScreenManager.gotoScreen(HomeScreen.Normal.INSTANCE);
                        hotseatViewModelK.A0.d(iVar, appItem2);
                        break;
                    }
                } else {
                    continue;
                }
            }
        }
        return mm.n.f17980a;
    }
}
