package hb;

import android.content.Context;
import androidx.databinding.ObservableArrayList;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.sdk.source.ExternalMethodTarget;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.ShortcutItem;
import com.honeyspace.ui.common.model.AppItemCreator;
import com.honeyspace.ui.common.model.ItemDataExtensionKt;
import com.honeyspace.ui.honeypots.folder.viewmodel.FolderViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class p0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public FolderViewModel f13135e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f13136h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f13137i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f13138j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ FolderViewModel f13139k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p0(FolderViewModel folderViewModel, Continuation continuation) {
        super(2, continuation);
        this.f13139k = folderViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        p0 p0Var = new p0(this.f13139k, continuation);
        p0Var.f13138j = obj;
        return p0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((p0) create((ExternalMethodEvent) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:100:0x017a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:102:0x015e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:104:0x01a0 A[EDGE_INSN: B:104:0x01a0->B:61:0x01a0 BREAK  A[LOOP:1: B:58:0x0182->B:60:0x018c], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:48:0x0151  */
    /* JADX WARN: Code duplicated, block: B:51:0x0164  */
    /* JADX WARN: Code duplicated, block: B:53:0x0175  */
    /* JADX WARN: Code duplicated, block: B:54:0x0177  */
    /* JADX WARN: Code duplicated, block: B:60:0x018c A[LOOP:1: B:58:0x0182->B:60:0x018c, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:80:0x023a  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FolderViewModel folderViewModel;
        FolderItem.AddItemToLastRank addItemToLastRank;
        Object objCreate;
        i0 i0Var;
        ShortcutItem shortcut$default;
        cb.n nVarL;
        int i6;
        int i10;
        FolderViewModel folderViewModel2;
        FolderItem.AddItemToLastRank addItemToLastRank2;
        Object objCreate2;
        FolderViewModel folderViewModel3;
        ItemData itemData;
        ShortcutItem shortcut$default2;
        FolderViewModel folderViewModel4;
        ArrayList arrayList;
        Iterator it;
        boolean zHasNext;
        ObservableArrayList observableArrayList;
        ab.i iVar;
        boolean z2;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = this.f13137i;
        mm.n nVar = mm.n.f17980a;
        cb.n nVarL2 = null;
        FolderViewModel folderViewModel5 = this.f13139k;
        if (i11 == 0) {
            uh.a.l0(obj);
            ExternalMethodEvent externalMethodEvent = (ExternalMethodEvent) this.f13138j;
            if (externalMethodEvent.getTarget() != ExternalMethodTarget.FOLDER || externalMethodEvent.getInt(ExternalMethodEvent.FOLDER_ID) != folderViewModel5.f13069i) {
                return nVar;
            }
            int i12 = o0.f13133b[externalMethodEvent.getActionType().ordinal()];
            if (i12 != 1) {
                Context context = folderViewModel5.f13064e;
                HoneyDataSource honeyDataSource = folderViewModel5.D0;
                if (i12 == 2) {
                    folderViewModel = folderViewModel5;
                    addItemToLastRank = null;
                    ItemData honeyData = honeyDataSource.getHoneyData(externalMethodEvent.getItemId());
                    if (honeyData == null) {
                        LogTagBuildersKt.warn(folderViewModel, "item is not exist in DB. " + externalMethodEvent);
                        return nVar;
                    }
                    int i13 = o0.f13132a[honeyData.getType().ordinal()];
                    if (i13 != 1) {
                        nVarL = (i13 == 2 && (shortcut$default = ItemDataExtensionKt.toShortcut$default(honeyData, context, null, 2, null)) != null) ? folderViewModel.l(folderViewModel.f13073k.size(), shortcut$default, folderViewModel.P0(), false) : null;
                    } else {
                        AppItemCreator appItemCreator = folderViewModel.M0;
                        int itemId = externalMethodEvent.getItemId();
                        String component = honeyData.getComponent();
                        gi.k.j(component);
                        ComponentKey componentKey = new ComponentKey(component, honeyData.getProfileId());
                        this.f13138j = folderViewModel;
                        this.f13137i = 1;
                        objCreate = appItemCreator.create(itemId, honeyData, componentKey, (24 & 8) != 0 ? false : true, (24 & 16) != 0 ? false : false, this);
                        if (objCreate == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        i0Var = folderViewModel;
                        nVarL = i0Var.l(folderViewModel.f13073k.size(), (BaseItem) objCreate, folderViewModel.P0(), false);
                    }
                    if (nVarL != null) {
                        folderViewModel.f6844x0.b(nVarL, folderViewModel.f13069i);
                        folderViewModel.f13071j.add(nVarL);
                        folderViewModel.m(nVarL, addItemToLastRank);
                        i0.v1(folderViewModel, 0L, false, 3);
                    }
                } else if (i12 != 3) {
                    LogTagBuildersKt.warn(folderViewModel5, "not supported ExternalMethodActionType. " + externalMethodEvent);
                } else {
                    ItemData honeyData2 = honeyDataSource.getHoneyData(externalMethodEvent.getItemId());
                    if (honeyData2 == null) {
                        LogTagBuildersKt.warn(folderViewModel5, "item is not exist in DB. " + externalMethodEvent);
                        return nVar;
                    }
                    i6 = externalMethodEvent.getInt(ExternalMethodEvent.REPLACE_ID);
                    if (i6 == -1) {
                        LogTagBuildersKt.warn(folderViewModel5, "replace id is invalid. " + externalMethodEvent);
                        return nVar;
                    }
                    ItemData honeyData3 = honeyDataSource.getHoneyData(i6);
                    if (honeyData3 == null) {
                        LogTagBuildersKt.warn(folderViewModel5, "replace item is not exist. " + externalMethodEvent);
                        return nVar;
                    }
                    int i14 = o0.f13132a[honeyData2.getType().ordinal()];
                    if (i14 == 1) {
                        AppItemCreator appItemCreator2 = folderViewModel5.M0;
                        int itemId2 = externalMethodEvent.getItemId();
                        String component2 = honeyData2.getComponent();
                        gi.k.j(component2);
                        ComponentKey componentKey2 = new ComponentKey(component2, honeyData2.getProfileId());
                        this.f13138j = honeyData3;
                        this.f13135e = folderViewModel5;
                        this.f13136h = i6;
                        this.f13137i = 2;
                        i10 = i6;
                        folderViewModel2 = folderViewModel5;
                        addItemToLastRank2 = null;
                        objCreate2 = appItemCreator2.create(itemId2, honeyData2, componentKey2, (24 & 8) != 0 ? false : true, (24 & 16) != 0 ? false : false, this);
                        if (objCreate2 == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        folderViewModel3 = folderViewModel2;
                        itemData = honeyData3;
                        nVarL2 = folderViewModel3.l(itemData.getRank(), (BaseItem) objCreate2, folderViewModel2.P0(), false);
                        i6 = i10;
                    } else if (i14 == 2 && (shortcut$default2 = ItemDataExtensionKt.toShortcut$default(honeyData2, context, null, 2, null)) != null) {
                        folderViewModel2 = folderViewModel5;
                        addItemToLastRank2 = null;
                        nVarL2 = folderViewModel5.l(honeyData3.getRank(), shortcut$default2, folderViewModel5.P0(), false);
                    } else {
                        folderViewModel2 = folderViewModel5;
                        addItemToLastRank2 = null;
                    }
                    if (nVarL2 != null) {
                        folderViewModel4 = folderViewModel2;
                        ObservableArrayList observableArrayList2 = folderViewModel4.f13073k;
                        arrayList = new ArrayList();
                        for (Object obj2 : observableArrayList2) {
                            if (((cb.n) obj2).d().getId() == i6) {
                                z2 = true;
                            } else {
                                z2 = false;
                            }
                            if (z2) {
                                arrayList.add(obj2);
                            }
                        }
                        it = arrayList.iterator();
                        while (true) {
                            zHasNext = it.hasNext();
                            observableArrayList = folderViewModel4.f13071j;
                            iVar = folderViewModel4.f6844x0;
                            if (zHasNext) {
                                break;
                                break;
                            }
                            cb.n nVar2 = (cb.n) it.next();
                            observableArrayList.remove(nVar2);
                            gi.k.l(nVar2, ParserConstants.TAG_ITEM);
                            iVar.c(nVar2, "external method - replace");
                        }
                        iVar.b(nVarL2, folderViewModel4.f13069i);
                        observableArrayList.add(nVarL2);
                        folderViewModel4.m(nVarL2, addItemToLastRank2);
                        i0.v1(folderViewModel4, 0L, false, 3);
                    }
                }
            } else {
                int[] intList = externalMethodEvent.getIntList(ExternalMethodEvent.ID_LIST);
                List listL1 = intList != null ? nm.j.l1(intList) : nm.o.f18313e;
                if (!listL1.isEmpty()) {
                    LogTagBuildersKt.info(folderViewModel5, "initExternalMethodEvent: " + externalMethodEvent + " " + folderViewModel5.d0());
                    ObservableArrayList observableArrayList3 = folderViewModel5.f13073k;
                    ArrayList arrayList2 = new ArrayList();
                    for (Object obj3 : observableArrayList3) {
                        if (listL1.contains(Boxing.boxInt(((cb.n) obj3).d().getId()))) {
                            arrayList2.add(obj3);
                        }
                    }
                    Iterator it2 = arrayList2.iterator();
                    while (it2.hasNext()) {
                        folderViewModel5.f13071j.remove((cb.n) it2.next());
                    }
                    i0.Z0(folderViewModel5, arrayList2);
                }
            }
        } else if (i11 == 1) {
            i0 i0Var2 = (i0) this.f13138j;
            uh.a.l0(obj);
            folderViewModel = folderViewModel5;
            addItemToLastRank = null;
            i0Var = i0Var2;
            objCreate = obj;
            nVarL = i0Var.l(folderViewModel.f13073k.size(), (BaseItem) objCreate, folderViewModel.P0(), false);
            if (nVarL != null) {
                folderViewModel.f6844x0.b(nVarL, folderViewModel.f13069i);
                folderViewModel.f13071j.add(nVarL);
                folderViewModel.m(nVarL, addItemToLastRank);
                i0.v1(folderViewModel, 0L, false, 3);
            }
        } else {
            if (i11 != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            int i15 = this.f13136h;
            FolderViewModel folderViewModel6 = this.f13135e;
            itemData = (ItemData) this.f13138j;
            uh.a.l0(obj);
            i10 = i15;
            addItemToLastRank2 = null;
            objCreate2 = obj;
            folderViewModel2 = folderViewModel5;
            folderViewModel3 = folderViewModel6;
            nVarL2 = folderViewModel3.l(itemData.getRank(), (BaseItem) objCreate2, folderViewModel2.P0(), false);
            i6 = i10;
            if (nVarL2 != null) {
                folderViewModel4 = folderViewModel2;
                ObservableArrayList observableArrayList4 = folderViewModel4.f13073k;
                arrayList = new ArrayList();
                while (r0.hasNext()) {
                    if (((cb.n) obj2).d().getId() == i6) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                    if (z2) {
                        arrayList.add(obj2);
                    }
                }
                it = arrayList.iterator();
                while (true) {
                    zHasNext = it.hasNext();
                    observableArrayList = folderViewModel4.f13071j;
                    iVar = folderViewModel4.f6844x0;
                    if (zHasNext) {
                        break;
                    }
                    cb.n nVar3 = (cb.n) it.next();
                    observableArrayList.remove(nVar3);
                    gi.k.l(nVar3, ParserConstants.TAG_ITEM);
                    iVar.c(nVar3, "external method - replace");
                }
                iVar.b(nVarL2, folderViewModel4.f13069i);
                observableArrayList.add(nVarL2);
                folderViewModel4.m(nVarL2, addItemToLastRank2);
                i0.v1(folderViewModel4, 0L, false, 3);
            }
        }
        return nVar;
    }
}
