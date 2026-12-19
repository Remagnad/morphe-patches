package ka;

import android.content.ComponentName;
import android.os.UserHandle;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.LocateAppEventData;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.Set;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class w0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f16390e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y1 f16391h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w0(y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16391h = y1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        w0 w0Var = new w0(this.f16391h, continuation);
        w0Var.f16390e = obj;
        return w0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        w0 w0Var = (w0) create((LocateAppEventData) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        w0Var.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object next;
        AppItem appItem;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        LocateAppEventData locateAppEventData = (LocateAppEventData) this.f16390e;
        y1 y1Var = this.f16391h;
        ApplistViewModel applistViewModelH = y1Var.h();
        ComponentName componentName = locateAppEventData.getComponentName();
        UserHandle user = locateAppEventData.getUser();
        applistViewModelH.getClass();
        gi.k.m(componentName, ExternalMethodEvent.COMPONENT_NAME);
        gi.k.m(user, "user");
        LogTagBuildersKt.info(applistViewModelH, "locateApp() componentName: " + componentName + ", user: " + user);
        if ((ApplistViewModel.W(user) && applistViewModelH.T0) || (!ApplistViewModel.W(user) && !applistViewModelH.T0)) {
            applistViewModelH.u();
        }
        for (ha.e eVar : applistViewModelH.N()) {
            boolean z2 = eVar instanceof ha.c;
            HoneyScreenManager honeyScreenManager = applistViewModelH.f6671n;
            if (z2) {
                ha.c cVar = (ha.c) eVar;
                if (gi.k.d(cVar.f12930e.getComponent().getComponentName(), componentName)) {
                    AppItem appItem2 = cVar.f12930e;
                    if (gi.k.d(appItem2.getComponent().getUser(), user)) {
                        honeyScreenManager.gotoScreen(AppScreen.Normal.INSTANCE);
                        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(applistViewModelH), null, null, new ma.v(applistViewModelH, eVar, null), 3, null);
                        applistViewModelH.f6655h0.k(eVar, null);
                        applistViewModelH.f6651f1 = appItem2.getId();
                    }
                }
            } else if (eVar instanceof ha.d) {
                Set<IconItem> setKeySet = ((ha.d) eVar).f12936e.getChildren().keySet();
                ArrayList arrayList = new ArrayList();
                for (Object obj2 : setKeySet) {
                    if (obj2 instanceof AppItem) {
                        arrayList.add(obj2);
                    }
                }
                Iterator it = arrayList.iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                    appItem = (AppItem) next;
                } while (!(gi.k.d(appItem.getComponent().getComponentName(), componentName) && gi.k.d(appItem.getComponent().getUser(), user)));
                AppItem appItem3 = (AppItem) next;
                if (appItem3 != null) {
                    honeyScreenManager.gotoScreen(AppScreen.Normal.INSTANCE);
                    BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(applistViewModelH), null, null, new ma.w(applistViewModelH, eVar, null), 3, null);
                    applistViewModelH.f6655h0.k(eVar, appItem3);
                }
            }
        }
        if (((Boolean) y1Var.h().N0.getValue()).booleanValue()) {
            y1Var.n(y1Var.h().T0 ? "Work" : "Personal");
        }
        return mm.n.f17980a;
    }
}
