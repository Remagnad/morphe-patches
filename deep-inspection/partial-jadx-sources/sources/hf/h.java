package hf;

import android.content.Context;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.utils.BixbySearchUtils;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.ui.common.widget.ShortcutData;
import com.honeyspace.ui.common.widget.WidgetData;
import com.honeyspace.ui.common.widget.WidgetListData;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ WidgetListViewModel f13660e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ String f13661h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(WidgetListViewModel widgetListViewModel, String str, Continuation continuation) {
        super(2, continuation);
        this.f13660e = widgetListViewModel;
        this.f13661h = str;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new h(this.f13660e, this.f13661h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        h hVar = (h) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        hVar.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:127:0x0205 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:129:0x01c6 A[SYNTHETIC] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Context context;
        boolean z2;
        boolean z3;
        boolean z9;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        WidgetListViewModel widgetListViewModel = this.f13660e;
        widgetListViewModel.H = -1;
        String str = this.f13661h;
        boolean z10 = str.length() == 0;
        MutableLiveData mutableLiveData = widgetListViewModel.w;
        um.c cVar = widgetListViewModel.J;
        ArrayList<WidgetListData> arrayList = widgetListViewModel.f7440u;
        if (z10) {
            ArrayList arrayList2 = new ArrayList();
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                arrayList2.add(WidgetListData.copy$default((WidgetListData) it.next(), null, null, null, null, null, 0, 63, null));
            }
            cVar.invoke(arrayList2);
            mutableLiveData.postValue(arrayList2);
        } else {
            ArrayList arrayList3 = new ArrayList();
            for (WidgetListData widgetListData : arrayList) {
                if (WidgetListViewModel.a(widgetListData.getLabel(), str)) {
                    WidgetListData widgetListDataCopy$default = WidgetListData.copy$default(widgetListData, null, null, null, null, null, 0, 63, null);
                    if (widgetListDataCopy$default.getType() == 0) {
                        widgetListDataCopy$default.setType(1);
                    }
                    arrayList3.add(widgetListDataCopy$default);
                }
            }
            ArrayList arrayList4 = new ArrayList();
            for (Object obj2 : arrayList) {
                if (!WidgetListViewModel.a(((WidgetListData) obj2).getLabel(), str)) {
                    arrayList4.add(obj2);
                }
            }
            Iterator it2 = arrayList4.iterator();
            while (true) {
                boolean zHasNext = it2.hasNext();
                context = widgetListViewModel.f7426e;
                if (!zHasNext) {
                    break;
                }
                WidgetListData widgetListData2 = (WidgetListData) it2.next();
                for (WidgetData widgetData : widgetListData2.getWidgetData()) {
                    if (widgetData.getLabel().length() == 0) {
                        String strLoadLabel = widgetData.getProviderInfo().loadLabel(context.getPackageManager());
                        gi.k.l(strLoadLabel, "widgetData.providerInfo.…l(context.packageManager)");
                        widgetData.setLabel(strLoadLabel);
                    }
                }
                ArrayList<WidgetData> widgetData2 = widgetListData2.getWidgetData();
                if (!(widgetData2 instanceof Collection) || !widgetData2.isEmpty()) {
                    Iterator<T> it3 = widgetData2.iterator();
                    while (true) {
                        if (!it3.hasNext()) {
                            z3 = false;
                            break;
                        }
                        if (WidgetListViewModel.a(((WidgetData) it3.next()).getLabel(), str)) {
                            z3 = true;
                            break;
                        }
                    }
                } else {
                    z3 = false;
                    break;
                }
                if (!z3) {
                    ArrayList<ShortcutData> shortcutData = widgetListData2.getShortcutData();
                    if (!(shortcutData instanceof Collection) || !shortcutData.isEmpty()) {
                        Iterator<T> it4 = shortcutData.iterator();
                        while (true) {
                            if (!it4.hasNext()) {
                                z9 = false;
                                break;
                            }
                            if (WidgetListViewModel.a(((ShortcutData) it4.next()).getLabel(), str)) {
                                z9 = true;
                                break;
                            }
                        }
                    } else {
                        z9 = false;
                        break;
                    }
                    if (z9) {
                    }
                }
                WidgetListData widgetListDataCopy$default2 = WidgetListData.copy$default(widgetListData2, null, null, null, null, null, 0, 63, null);
                widgetListDataCopy$default2.setWidgetData(new ArrayList<>(widgetListData2.getWidgetData()));
                widgetListDataCopy$default2.setShortcutData(new ArrayList<>(widgetListData2.getShortcutData()));
                widgetListDataCopy$default2.getWidgetData().removeIf(new bf.c(1, new l(widgetListViewModel, str, 0)));
                widgetListDataCopy$default2.getShortcutData().removeIf(new bf.c(2, new l(widgetListViewModel, str, 1)));
                if (widgetListDataCopy$default2.getType() == 0) {
                    widgetListDataCopy$default2.setType(2);
                }
                arrayList3.add(widgetListDataCopy$default2);
            }
            if (arrayList3.isEmpty()) {
                try {
                    List<ComponentKey> searchResult = BixbySearchUtils.INSTANCE.getSearchResult(context, str);
                    ArrayList arrayList5 = new ArrayList();
                    for (Object obj3 : arrayList) {
                        WidgetListData widgetListData3 = (WidgetListData) obj3;
                        if (!(searchResult instanceof Collection) || !searchResult.isEmpty()) {
                            Iterator<T> it5 = searchResult.iterator();
                            while (true) {
                                if (it5.hasNext()) {
                                    if (gi.k.d(((ComponentKey) it5.next()).getPackageName(), widgetListData3.getComponentKey().getPackageName())) {
                                        z2 = true;
                                        break;
                                    }
                                }
                            }
                            if (z2) {
                                arrayList5.add(obj3);
                            }
                        }
                        z2 = false;
                        if (z2) {
                            arrayList5.add(obj3);
                        }
                    }
                    arrayList3.addAll(arrayList5);
                } catch (Exception unused) {
                    throw new IllegalArgumentException(HoneySpaceConstants.MSG_NOT_SUPPORT_FINDER_SEARCH);
                }
            }
            nm.k.w0(arrayList3, new com.honeyspace.ui.common.widget.c(4, new n8.b(9, widgetListViewModel)));
            mutableLiveData.postValue(arrayList3);
            cVar.invoke(arrayList3);
        }
        return mm.n.f17980a;
    }
}
