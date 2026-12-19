package of;

import android.content.ComponentName;
import android.os.UserHandle;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.LocateAppEventData;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.Set;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class g4 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f19079e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b5 f19080h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g4(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f19080h = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        g4 g4Var = new g4(this.f19080h, continuation);
        g4Var.f19079e = obj;
        return g4Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        g4 g4Var = (g4) create((LocateAppEventData) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        g4Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object next;
        AppItem appItem;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        LocateAppEventData locateAppEventData = (LocateAppEventData) this.f19079e;
        WorkspaceViewModel workspaceViewModelK = this.f19080h.k();
        ComponentName componentName = locateAppEventData.getComponentName();
        UserHandle user = locateAppEventData.getUser();
        workspaceViewModelK.getClass();
        gi.k.m(componentName, ExternalMethodEvent.COMPONENT_NAME);
        gi.k.m(user, "user");
        if (workspaceViewModelK.U1) {
            LogTagBuildersKt.info(workspaceViewModelK, "locateApp() componentName: " + componentName + ", user: " + user);
            for (lf.i0 i0Var : workspaceViewModelK.f7578e0) {
                boolean z2 = i0Var instanceof lf.b0;
                HoneyScreenManager honeyScreenManager = workspaceViewModelK.f7628x;
                if (z2) {
                    lf.b0 b0Var = (lf.b0) i0Var;
                    if (gi.k.d(b0Var.f16896m.getComponent().getComponentName(), componentName) && gi.k.d(b0Var.f16896m.getComponent().getUser(), user)) {
                        honeyScreenManager.gotoScreen(HomeScreen.Normal.INSTANCE);
                        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(workspaceViewModelK), null, null, new pf.z1(workspaceViewModelK, i0Var, null), 3, null);
                        pf.n nVar = workspaceViewModelK.T1;
                        gi.k.l(i0Var, ParserConstants.TAG_ITEM);
                        nVar.c(i0Var, null);
                        break;
                    }
                } else if (i0Var instanceof lf.d0) {
                    Set<IconItem> setKeySet = ((lf.d0) i0Var).f16911m.getChildren().keySet();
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
                    AppItem appItem2 = (AppItem) next;
                    if (appItem2 != null) {
                        honeyScreenManager.gotoScreen(HomeScreen.Normal.INSTANCE);
                        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(workspaceViewModelK), null, null, new pf.a2(workspaceViewModelK, i0Var, null), 3, null);
                        pf.n nVar2 = workspaceViewModelK.T1;
                        gi.k.l(i0Var, ParserConstants.TAG_ITEM);
                        nVar2.c(i0Var, appItem2);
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
