package g1;

import android.content.Context;
import android.content.Intent;
import android.view.View;
import androidx.picker.loader.select.SelectableItem;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderPalette;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskListContainerView;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import ie.q1;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlinx.coroutines.channels.Channel;
import kotlinx.coroutines.channels.ChannelResult;

/* JADX INFO: loaded from: classes.dex */
public final class l extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f11508e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f11509h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f11510i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f11511j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ l(Object obj, Object obj2, int i6, Object obj3) {
        super(1);
        this.f11508e = i6;
        this.f11509h = obj;
        this.f11510i = obj2;
        this.f11511j = obj3;
    }

    public final void invoke(String str) {
        int i6 = this.f11508e;
        Object obj = this.f11511j;
        Object obj2 = this.f11510i;
        Object obj3 = this.f11509h;
        switch (i6) {
            case 5:
                gi.k.m(str, "it");
                dc.m mVar = (dc.m) obj3;
                HoneyDataSource honeyDataSource = mVar.f8710i;
                ItemData itemData = (ItemData) obj2;
                gi.k.l(itemData, "child");
                honeyDataSource.deleteItem(itemData, "invalid shortcut in folder - ".concat(str));
                mVar.f8710i.deleteItem((ItemData) obj, "final item folder in hotseat");
                break;
            default:
                gi.k.m(str, "it");
                jf.q qVar = (jf.q) obj3;
                HoneyDataSource honeyDataSource2 = qVar.f15621i;
                ItemData itemData2 = (ItemData) obj2;
                gi.k.l(itemData2, "child");
                honeyDataSource2.deleteItem(itemData2, "invalid shortcut in folder");
                qVar.f15621i.deleteItem((ItemData) obj, "final item folder in workspace");
                break;
        }
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        mm.n nVar;
        mm.n nVar2 = mm.n.f17980a;
        int i6 = this.f11508e;
        Object obj2 = this.f11511j;
        Object obj3 = this.f11510i;
        Object obj4 = this.f11509h;
        switch (i6) {
            case 0:
                Throwable th2 = (Throwable) obj;
                ((um.c) obj4).invoke(th2);
                w8.h0 h0Var = (w8.h0) obj3;
                ((Channel) h0Var.f24862c).cancel(th2);
                do {
                    Object objM214getOrNullimpl = ChannelResult.m214getOrNullimpl(((Channel) h0Var.f24862c).mo203tryReceivePtdJZtk());
                    if (objM214getOrNullimpl == null) {
                        nVar = null;
                    } else {
                        ((um.e) obj2).invoke(objM214getOrNullimpl, th2);
                        nVar = nVar2;
                    }
                } while (nVar != null);
                return nVar2;
            case 1:
                if (((Boolean) obj).booleanValue()) {
                    kotlin.jvm.internal.z zVar = (kotlin.jvm.internal.z) obj4;
                    zVar.f16619e = (SelectableItem) obj3;
                    ArrayList arrayList = new ArrayList();
                    for (Object obj5 : (List) obj2) {
                        if (!gi.k.d((SelectableItem) obj5, zVar.f16619e)) {
                            arrayList.add(obj5);
                        }
                    }
                    Iterator it = arrayList.iterator();
                    while (it.hasNext()) {
                        ((SelectableItem) it.next()).setValue(Boolean.FALSE);
                    }
                    SelectableItem selectableItem = (SelectableItem) zVar.f16619e;
                    if (selectableItem != null) {
                        selectableItem.setValueSilence(Boolean.TRUE);
                    }
                }
                return nVar2;
            case 2:
            default:
                invoke((String) obj);
                return nVar2;
            case 3:
                View view = (View) obj;
                gi.k.m(view, "v");
                Context context = view.getContext();
                gi.k.l(context, "v.context");
                uh.a.N((c9.i0) obj4, (Intent) obj3, context, ((s9.i0) obj2).f22182i);
                return nVar2;
            case 4:
                int i10 = OpenFolderPalette.f6807j;
                ((OpenFolderPalette) obj4).d((View) obj3, ((Number) obj).intValue(), (hb.i0) obj2, true);
                return nVar2;
            case 5:
                invoke((String) obj);
                return nVar2;
            case 6:
                Integer num = (Integer) obj;
                kotlin.jvm.internal.x xVar = (kotlin.jvm.internal.x) obj4;
                int i11 = xVar.f16617e;
                if ((num == null || i11 != num.intValue()) && num != null) {
                    q1 q1Var = (q1) obj3;
                    de.k kVar = (de.k) obj2;
                    int iIntValue = num.intValue();
                    LogTagBuildersKt.info(q1Var, "adapterType: " + num);
                    xVar.f16617e = iIntValue;
                    ie.f fVar = q1Var.B;
                    if (fVar != null) {
                        fVar.u();
                        TaskListContainerView taskListContainerView = kVar.f8797i;
                        ie.f fVar2 = q1Var.B;
                        if (fVar2 != null) {
                            taskListContainerView.removeView(fVar2);
                            de.a aVar = kVar.f8795e;
                            gi.k.l(aVar, "clearAllContainer");
                            de.e eVar = kVar.f8796h;
                            gi.k.l(eVar, "emptyMessageContainer");
                            q1Var.h(aVar, eVar, iIntValue);
                            TaskListViewModel.l(q1Var.g(), null, 0, 3);
                        } else {
                            gi.k.Z("recentsView");
                            throw null;
                        }
                    } else {
                        gi.k.Z("recentsView");
                        throw null;
                    }
                }
                return nVar2;
        }
    }
}
