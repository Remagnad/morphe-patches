package hf;

import androidx.lifecycle.MutableLiveData;
import com.honeyspace.ui.common.Outcome;
import com.honeyspace.ui.common.data.WidgetListOption;
import com.honeyspace.ui.common.widget.WidgetData;
import com.honeyspace.ui.common.widget.WidgetListData;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f13665e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WidgetListViewModel f13666h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(WidgetListViewModel widgetListViewModel, Continuation continuation) {
        super(2, continuation);
        this.f13666h = widgetListViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        k kVar = new k(this.f13666h, continuation);
        kVar.f13665e = obj;
        return kVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        k kVar = (k) create((Outcome) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        kVar.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        WidgetListData widgetListData;
        ArrayList arrayList;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Outcome outcome = (Outcome) this.f13665e;
        boolean z2 = outcome instanceof Outcome.Start;
        WidgetListViewModel widgetListViewModel = this.f13666h;
        if (z2) {
            widgetListViewModel.f7436q.setValue(Boxing.boxBoolean(true));
        } else if (outcome instanceof Outcome.Success) {
            ArrayList arrayList2 = (ArrayList) widgetListViewModel.w.getValue();
            if (arrayList2 != null) {
                ArrayList arrayList3 = new ArrayList();
                for (Object obj2 : arrayList2) {
                    WidgetData widgetData = (WidgetData) nm.m.I0(((WidgetListData) obj2).getWidgetData());
                    if (!(widgetData != null ? widgetListViewModel.f7441v.contains(widgetData.getComponentName()) : false)) {
                        arrayList3.add(obj2);
                    }
                }
                Boxing.boxBoolean(widgetListViewModel.f7440u.addAll(arrayList2));
            }
            widgetListViewModel.f7436q.setValue(Boxing.boxBoolean(false));
            WidgetListOption widgetListOption = widgetListViewModel.f7434o;
            if (widgetListOption != null && widgetListOption.getSearchModeText() != null) {
                MutableLiveData mutableLiveData = widgetListViewModel.f7443y;
                WidgetListOption widgetListOption2 = widgetListViewModel.f7434o;
                mutableLiveData.postValue(widgetListOption2 != null ? widgetListOption2.getSearchModeText() : null);
                WidgetListOption widgetListOption3 = widgetListViewModel.f7434o;
                if (widgetListOption3 != null) {
                    widgetListOption3.setSearchModeText(null);
                }
            }
        } else if ((outcome instanceof Outcome.Progress) && (widgetListData = (WidgetListData) ((Outcome.Progress) outcome).getData()) != null) {
            widgetListViewModel.getClass();
            WidgetData widgetData2 = (WidgetData) nm.m.I0(widgetListData.getWidgetData());
            if (!(widgetData2 != null ? widgetListViewModel.f7441v.contains(widgetData2.getComponentName()) : false) && (arrayList = (ArrayList) widgetListViewModel.w.getValue()) != null) {
                Boxing.boxBoolean(arrayList.add(widgetListData));
            }
        }
        return mm.n.f17980a;
    }
}
