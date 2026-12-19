package hb;

import androidx.databinding.ObservableArrayList;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.HideAppsSharedEventData;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.honeypots.folder.viewmodel.FolderViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class q0 implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f13142e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ FolderViewModel f13143h;

    public /* synthetic */ q0(FolderViewModel folderViewModel, int i6) {
        this.f13142e = i6;
        this.f13143h = folderViewModel;
    }

    @Override // kotlinx.coroutines.flow.FlowCollector
    public final Object emit(Object obj, Continuation continuation) {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f13142e;
        FolderViewModel folderViewModel = this.f13143h;
        switch (i6) {
            case 0:
                HideAppsSharedEventData hideAppsSharedEventData = (HideAppsSharedEventData) obj;
                if (!hideAppsSharedEventData.getHideItems().isEmpty()) {
                    for (ComponentKey componentKey : hideAppsSharedEventData.getHideItems()) {
                        ObservableArrayList observableArrayList = folderViewModel.f13071j;
                        ArrayList arrayList = new ArrayList();
                        Iterator<T> it = observableArrayList.iterator();
                        while (true) {
                            if (it.hasNext()) {
                                Object next = it.next();
                                IconItem iconItemD = ((cb.n) next).d();
                                if (iconItemD instanceof AppItem ? gi.k.d(((AppItem) iconItemD).getComponent(), componentKey) : false) {
                                    arrayList.add(next);
                                }
                            } else if (!arrayList.isEmpty()) {
                                Iterator it2 = arrayList.iterator();
                                while (true) {
                                    boolean z2 = true;
                                    if (it2.hasNext()) {
                                        cb.n nVar2 = (cb.n) it2.next();
                                        LogTagBuildersKt.info(folderViewModel, "hideApps: " + nVar2 + " " + folderViewModel.d0());
                                        folderViewModel.f13071j.remove(nVar2);
                                        gi.k.l(nVar2, ParserConstants.TAG_ITEM);
                                        HiddenType hiddenType = hideAppsSharedEventData.getHiddenType();
                                        boolean zP0 = folderViewModel.P0();
                                        ab.i iVar = folderViewModel.f6844x0;
                                        iVar.getClass();
                                        gi.k.m(hiddenType, SALogging.Constants.Detail.KEY_TYPE);
                                        int id2 = nVar2.d().getId();
                                        if (!zP0 || iVar.f335h.isHomeOnlySpace()) {
                                            z2 = false;
                                        }
                                        iVar.f341n.handleHidden(id2, hiddenType, z2);
                                    } else {
                                        folderViewModel.c1(true);
                                    }
                                }
                            }
                        }
                    }
                }
                break;
            default:
                List list = (List) obj;
                if (!list.isEmpty() && folderViewModel.f13063d0) {
                    folderViewModel.k1(list);
                }
                break;
        }
        return nVar;
    }
}
