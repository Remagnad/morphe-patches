package pf;

import android.content.ComponentName;
import android.content.pm.LauncherActivityInfo;
import android.os.UserHandle;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.PackageOperation;
import com.honeyspace.ui.common.model.AppItemCreator;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class i1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object f20107e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public lf.i0 f20108h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Map f20109i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f20110j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f20111k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public /* synthetic */ Object f20112l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20113m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ List f20114n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ PackageOperation f20115o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i1(WorkspaceViewModel workspaceViewModel, List list, PackageOperation packageOperation, Continuation continuation) {
        super(2, continuation);
        this.f20113m = workspaceViewModel;
        this.f20114n = list;
        this.f20115o = packageOperation;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        i1 i1Var = new i1(this.f20113m, this.f20114n, this.f20115o, continuation);
        i1Var.f20112l = obj;
        return i1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((i1) create((LauncherActivityInfo) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:28:0x00ea  */
    /* JADX WARN: Code duplicated, block: B:30:0x00fe  */
    /* JADX WARN: Code duplicated, block: B:32:0x010a  */
    /* JADX WARN: Code duplicated, block: B:35:0x011d  */
    /* JADX WARN: Code duplicated, block: B:40:0x0136  */
    /* JADX WARN: Code duplicated, block: B:46:0x0140  */
    /* JADX WARN: Code duplicated, block: B:48:0x017c A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:49:0x017d  */
    /* JADX WARN: Code duplicated, block: B:52:0x01c0 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:53:0x01c1  */
    /* JADX WARN: Code duplicated, block: B:55:0x01c4  */
    /* JADX WARN: Code duplicated, block: B:57:0x01c7  */
    /* JADX WARN: Code duplicated, block: B:59:0x01d8 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:60:0x01d9  */
    /* JADX WARN: Code duplicated, block: B:64:0x01f1 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:65:0x01f2  */
    /* JADX WARN: Code duplicated, block: B:67:0x01f8 A[PHI: r15
      0x01f8: PHI (r15v3 com.honeyspace.sdk.source.entity.ComponentKey) = (r15v0 com.honeyspace.sdk.source.entity.ComponentKey), (r15v4 com.honeyspace.sdk.source.entity.ComponentKey) binds: [B:27:0x00e8, B:66:0x01f3] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:73:0x013a A[SYNTHETIC] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        LauncherActivityInfo launcherActivityInfo;
        ComponentKey componentKey;
        Object objD;
        ComponentKey componentKey2;
        boolean zB;
        mf.b bVar;
        Object objU;
        WorkspaceViewModel workspaceViewModel;
        lf.a0 a0Var;
        int i6;
        Iterator<T> it;
        Object next;
        lf.i0 i0Var;
        Map<IconItem, Integer> children;
        lf.i0 i0Var2;
        Object objCreate;
        WorkspaceViewModel workspaceViewModel2;
        int i10;
        Map<IconItem, Integer> map;
        lf.i0 i0Var3;
        boolean z2;
        MutableSharedFlow<FolderItem.AddItemToLastRank> addItemToLastRank;
        FolderItem.AddItemToLastRank addItemToLastRank2;
        Object objU2;
        ComponentKey componentKey3;
        WorkspaceViewModel workspaceViewModel3;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = this.f20111k;
        mm.n nVar = mm.n.f17980a;
        mm.n nVar2 = null;
        WorkspaceViewModel workspaceViewModel4 = this.f20113m;
        switch (i11) {
            case 0:
                uh.a.l0(obj);
                launcherActivityInfo = (LauncherActivityInfo) this.f20112l;
                ComponentName componentName = launcherActivityInfo.getComponentName();
                gi.k.l(componentName, "activityInfo.componentName");
                UserHandle user = launcherActivityInfo.getUser();
                gi.k.l(user, "activityInfo.user");
                componentKey = new ComponentKey(componentName, user);
                if (workspaceViewModel4.U1) {
                    LogTagBuildersKt.info(workspaceViewModel4, "Package changed [ADDED] : " + componentKey);
                    List list = this.f20114n;
                    if (list.contains(componentKey)) {
                        LogTagBuildersKt.info(workspaceViewModel4, "skip add app - exist in hotesat");
                    } else if (((PackageOperation.Changed) this.f20115o).getInfoList().size() == 1 && list.size() == 1) {
                        LogTagBuildersKt.info(workspaceViewModel4, "skip add app - hotseat item will be replaced");
                    } else {
                        this.f20112l = launcherActivityInfo;
                        this.f20107e = componentKey;
                        this.f20111k = 1;
                        objD = WorkspaceViewModel.d(workspaceViewModel4, componentKey, this);
                        if (objD == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        componentKey2 = componentKey;
                        if (((Boolean) objD).booleanValue()) {
                            componentKey = componentKey2;
                        } else {
                            lf.a0 a0Var2 = workspaceViewModel4.f7583h;
                            UserHandle user2 = launcherActivityInfo.getUser();
                            gi.k.l(user2, "activityInfo.user");
                            a0Var2.getClass();
                            zB = lf.a0.b(user2);
                            bVar = workspaceViewModel4.f7588j;
                            if (zB) {
                                a0Var = workspaceViewModel4.f7583h;
                                if (a0Var.f16891k.contains("home_only_work_folder")) {
                                    i6 = a0Var.f16891k.getInt("home_only_work_folder", -1);
                                    it = workspaceViewModel4.f0.iterator();
                                    do {
                                        if (it.hasNext()) {
                                            next = it.next();
                                            i0Var3 = (lf.i0) next;
                                            if (i0Var3.isFolderItem() || i0Var3.getItem().getId() != i6) {
                                                z2 = false;
                                            } else {
                                                z2 = true;
                                            }
                                        } else {
                                            next = null;
                                        }
                                        i0Var = (lf.i0) next;
                                        if (i0Var != null) {
                                            BaseItem item = i0Var.getItem();
                                            gi.k.k(item, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem");
                                            children = ((FolderItem) item).getChildren();
                                            AppItemCreator appItemCreator = workspaceViewModel4.A;
                                            int iQ = ((jf.q) bVar).q();
                                            this.f20112l = componentKey2;
                                            this.f20107e = workspaceViewModel4;
                                            this.f20108h = i0Var;
                                            this.f20109i = children;
                                            this.f20110j = i6;
                                            this.f20111k = 2;
                                            i0Var2 = i0Var;
                                            objCreate = appItemCreator.create(iQ, null, componentKey2, (24 & 8) != 0 ? false : false, (24 & 16) != 0 ? false : false, this);
                                            if (objCreate == coroutine_suspended) {
                                                return coroutine_suspended;
                                            }
                                            workspaceViewModel2 = workspaceViewModel4;
                                            i10 = i6;
                                            map = children;
                                            AppItem appItem = (AppItem) objCreate;
                                            workspaceViewModel2.f7583h.a(appItem, i10, map);
                                            BaseItem item2 = i0Var2.getItem();
                                            gi.k.k(item2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem");
                                            addItemToLastRank = ((FolderItem) item2).getFolderEvent().getAddItemToLastRank();
                                            addItemToLastRank2 = new FolderItem.AddItemToLastRank(appItem, true, false, false, false, 28, null);
                                            this.f20112l = componentKey2;
                                            this.f20107e = null;
                                            this.f20108h = null;
                                            this.f20109i = null;
                                            this.f20111k = 3;
                                            if (addItemToLastRank.emit(addItemToLastRank2, this) == coroutine_suspended) {
                                                return coroutine_suspended;
                                            }
                                            componentKey = componentKey2;
                                            nVar2 = nVar;
                                        } else {
                                            componentKey = componentKey2;
                                        }
                                        if (nVar2 == null) {
                                            mf.b bVar2 = workspaceViewModel4.f7588j;
                                            this.f20112l = componentKey;
                                            this.f20107e = workspaceViewModel4;
                                            this.f20111k = 4;
                                            objU2 = ((jf.q) bVar2).u(componentKey, this);
                                            if (objU2 == coroutine_suspended) {
                                                return coroutine_suspended;
                                            }
                                            componentKey3 = componentKey;
                                            workspaceViewModel3 = workspaceViewModel4;
                                            workspaceViewModel3.u((lf.i0) objU2);
                                            componentKey = componentKey3;
                                        }
                                    } while (!z2);
                                    i0Var = (lf.i0) next;
                                    if (i0Var != null) {
                                        BaseItem item3 = i0Var.getItem();
                                        gi.k.k(item3, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem");
                                        children = ((FolderItem) item3).getChildren();
                                        AppItemCreator appItemCreator2 = workspaceViewModel4.A;
                                        int iQ2 = ((jf.q) bVar).q();
                                        this.f20112l = componentKey2;
                                        this.f20107e = workspaceViewModel4;
                                        this.f20108h = i0Var;
                                        this.f20109i = children;
                                        this.f20110j = i6;
                                        this.f20111k = 2;
                                        i0Var2 = i0Var;
                                        objCreate = appItemCreator2.create(iQ2, null, componentKey2, (24 & 8) != 0 ? false : false, (24 & 16) != 0 ? false : false, this);
                                        if (objCreate == coroutine_suspended) {
                                            return coroutine_suspended;
                                        }
                                        workspaceViewModel2 = workspaceViewModel4;
                                        i10 = i6;
                                        map = children;
                                        AppItem appItem2 = (AppItem) objCreate;
                                        workspaceViewModel2.f7583h.a(appItem2, i10, map);
                                        BaseItem item4 = i0Var2.getItem();
                                        gi.k.k(item4, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem");
                                        addItemToLastRank = ((FolderItem) item4).getFolderEvent().getAddItemToLastRank();
                                        addItemToLastRank2 = new FolderItem.AddItemToLastRank(appItem2, true, false, false, false, 28, null);
                                        this.f20112l = componentKey2;
                                        this.f20107e = null;
                                        this.f20108h = null;
                                        this.f20109i = null;
                                        this.f20111k = 3;
                                        if (addItemToLastRank.emit(addItemToLastRank2, this) == coroutine_suspended) {
                                            return coroutine_suspended;
                                        }
                                        componentKey = componentKey2;
                                        nVar2 = nVar;
                                    } else {
                                        componentKey = componentKey2;
                                    }
                                    if (nVar2 == null) {
                                        mf.b bVar3 = workspaceViewModel4.f7588j;
                                        this.f20112l = componentKey;
                                        this.f20107e = workspaceViewModel4;
                                        this.f20111k = 4;
                                        objU2 = ((jf.q) bVar3).u(componentKey, this);
                                        if (objU2 == coroutine_suspended) {
                                            return coroutine_suspended;
                                        }
                                        componentKey3 = componentKey;
                                        workspaceViewModel3 = workspaceViewModel4;
                                        workspaceViewModel3.u((lf.i0) objU2);
                                        componentKey = componentKey3;
                                    }
                                }
                            }
                            this.f20112l = componentKey2;
                            this.f20107e = workspaceViewModel4;
                            this.f20111k = 5;
                            objU = ((jf.q) bVar).u(componentKey2, this);
                            if (objU == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                            workspaceViewModel = workspaceViewModel4;
                            workspaceViewModel.u((lf.i0) objU);
                            componentKey = componentKey2;
                        }
                    }
                } else {
                    this.f20112l = componentKey;
                    this.f20111k = 6;
                    if (WorkspaceViewModel.b(workspaceViewModel4, launcherActivityInfo, componentKey, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                WorkspaceViewModel.h(workspaceViewModel4, componentKey);
                return nVar;
            case 1:
                componentKey = (ComponentKey) this.f20107e;
                launcherActivityInfo = (LauncherActivityInfo) this.f20112l;
                uh.a.l0(obj);
                objD = obj;
                componentKey2 = componentKey;
                if (((Boolean) objD).booleanValue()) {
                    lf.a0 a0Var3 = workspaceViewModel4.f7583h;
                    UserHandle user3 = launcherActivityInfo.getUser();
                    gi.k.l(user3, "activityInfo.user");
                    a0Var3.getClass();
                    zB = lf.a0.b(user3);
                    bVar = workspaceViewModel4.f7588j;
                    if (zB) {
                        a0Var = workspaceViewModel4.f7583h;
                        if (a0Var.f16891k.contains("home_only_work_folder")) {
                            i6 = a0Var.f16891k.getInt("home_only_work_folder", -1);
                            it = workspaceViewModel4.f0.iterator();
                            do {
                                if (it.hasNext()) {
                                    next = it.next();
                                    i0Var3 = (lf.i0) next;
                                    if (i0Var3.isFolderItem()) {
                                        z2 = false;
                                    } else {
                                        z2 = false;
                                    }
                                } else {
                                    next = null;
                                }
                                i0Var = (lf.i0) next;
                                if (i0Var != null) {
                                    BaseItem item5 = i0Var.getItem();
                                    gi.k.k(item5, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem");
                                    children = ((FolderItem) item5).getChildren();
                                    AppItemCreator appItemCreator3 = workspaceViewModel4.A;
                                    int iQ3 = ((jf.q) bVar).q();
                                    this.f20112l = componentKey2;
                                    this.f20107e = workspaceViewModel4;
                                    this.f20108h = i0Var;
                                    this.f20109i = children;
                                    this.f20110j = i6;
                                    this.f20111k = 2;
                                    i0Var2 = i0Var;
                                    objCreate = appItemCreator3.create(iQ3, null, componentKey2, (24 & 8) != 0 ? false : false, (24 & 16) != 0 ? false : false, this);
                                    if (objCreate == coroutine_suspended) {
                                        return coroutine_suspended;
                                    }
                                    workspaceViewModel2 = workspaceViewModel4;
                                    i10 = i6;
                                    map = children;
                                    AppItem appItem3 = (AppItem) objCreate;
                                    workspaceViewModel2.f7583h.a(appItem3, i10, map);
                                    BaseItem item6 = i0Var2.getItem();
                                    gi.k.k(item6, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem");
                                    addItemToLastRank = ((FolderItem) item6).getFolderEvent().getAddItemToLastRank();
                                    addItemToLastRank2 = new FolderItem.AddItemToLastRank(appItem3, true, false, false, false, 28, null);
                                    this.f20112l = componentKey2;
                                    this.f20107e = null;
                                    this.f20108h = null;
                                    this.f20109i = null;
                                    this.f20111k = 3;
                                    if (addItemToLastRank.emit(addItemToLastRank2, this) == coroutine_suspended) {
                                        return coroutine_suspended;
                                    }
                                    componentKey = componentKey2;
                                    nVar2 = nVar;
                                } else {
                                    componentKey = componentKey2;
                                }
                                if (nVar2 == null) {
                                    mf.b bVar4 = workspaceViewModel4.f7588j;
                                    this.f20112l = componentKey;
                                    this.f20107e = workspaceViewModel4;
                                    this.f20111k = 4;
                                    objU2 = ((jf.q) bVar4).u(componentKey, this);
                                    if (objU2 == coroutine_suspended) {
                                        return coroutine_suspended;
                                    }
                                    componentKey3 = componentKey;
                                    workspaceViewModel3 = workspaceViewModel4;
                                    workspaceViewModel3.u((lf.i0) objU2);
                                    componentKey = componentKey3;
                                }
                            } while (!z2);
                            i0Var = (lf.i0) next;
                            if (i0Var != null) {
                                BaseItem item7 = i0Var.getItem();
                                gi.k.k(item7, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem");
                                children = ((FolderItem) item7).getChildren();
                                AppItemCreator appItemCreator4 = workspaceViewModel4.A;
                                int iQ4 = ((jf.q) bVar).q();
                                this.f20112l = componentKey2;
                                this.f20107e = workspaceViewModel4;
                                this.f20108h = i0Var;
                                this.f20109i = children;
                                this.f20110j = i6;
                                this.f20111k = 2;
                                i0Var2 = i0Var;
                                objCreate = appItemCreator4.create(iQ4, null, componentKey2, (24 & 8) != 0 ? false : false, (24 & 16) != 0 ? false : false, this);
                                if (objCreate == coroutine_suspended) {
                                    return coroutine_suspended;
                                }
                                workspaceViewModel2 = workspaceViewModel4;
                                i10 = i6;
                                map = children;
                                AppItem appItem4 = (AppItem) objCreate;
                                workspaceViewModel2.f7583h.a(appItem4, i10, map);
                                BaseItem item8 = i0Var2.getItem();
                                gi.k.k(item8, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem");
                                addItemToLastRank = ((FolderItem) item8).getFolderEvent().getAddItemToLastRank();
                                addItemToLastRank2 = new FolderItem.AddItemToLastRank(appItem4, true, false, false, false, 28, null);
                                this.f20112l = componentKey2;
                                this.f20107e = null;
                                this.f20108h = null;
                                this.f20109i = null;
                                this.f20111k = 3;
                                if (addItemToLastRank.emit(addItemToLastRank2, this) == coroutine_suspended) {
                                    return coroutine_suspended;
                                }
                                componentKey = componentKey2;
                                nVar2 = nVar;
                            } else {
                                componentKey = componentKey2;
                            }
                            if (nVar2 == null) {
                                mf.b bVar5 = workspaceViewModel4.f7588j;
                                this.f20112l = componentKey;
                                this.f20107e = workspaceViewModel4;
                                this.f20111k = 4;
                                objU2 = ((jf.q) bVar5).u(componentKey, this);
                                if (objU2 == coroutine_suspended) {
                                    return coroutine_suspended;
                                }
                                componentKey3 = componentKey;
                                workspaceViewModel3 = workspaceViewModel4;
                                workspaceViewModel3.u((lf.i0) objU2);
                                componentKey = componentKey3;
                            }
                        }
                    }
                    this.f20112l = componentKey2;
                    this.f20107e = workspaceViewModel4;
                    this.f20111k = 5;
                    objU = ((jf.q) bVar).u(componentKey2, this);
                    if (objU == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    workspaceViewModel = workspaceViewModel4;
                    workspaceViewModel.u((lf.i0) objU);
                    componentKey = componentKey2;
                } else {
                    componentKey = componentKey2;
                }
                WorkspaceViewModel.h(workspaceViewModel4, componentKey);
                return nVar;
            case 2:
                int i12 = this.f20110j;
                Map<IconItem, Integer> map2 = this.f20109i;
                lf.i0 i0Var4 = this.f20108h;
                workspaceViewModel2 = (WorkspaceViewModel) this.f20107e;
                ComponentKey componentKey4 = (ComponentKey) this.f20112l;
                uh.a.l0(obj);
                i0Var2 = i0Var4;
                componentKey2 = componentKey4;
                map = map2;
                i10 = i12;
                objCreate = obj;
                AppItem appItem5 = (AppItem) objCreate;
                workspaceViewModel2.f7583h.a(appItem5, i10, map);
                BaseItem item9 = i0Var2.getItem();
                gi.k.k(item9, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem");
                addItemToLastRank = ((FolderItem) item9).getFolderEvent().getAddItemToLastRank();
                addItemToLastRank2 = new FolderItem.AddItemToLastRank(appItem5, true, false, false, false, 28, null);
                this.f20112l = componentKey2;
                this.f20107e = null;
                this.f20108h = null;
                this.f20109i = null;
                this.f20111k = 3;
                if (addItemToLastRank.emit(addItemToLastRank2, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                componentKey = componentKey2;
                nVar2 = nVar;
                if (nVar2 == null) {
                    mf.b bVar6 = workspaceViewModel4.f7588j;
                    this.f20112l = componentKey;
                    this.f20107e = workspaceViewModel4;
                    this.f20111k = 4;
                    objU2 = ((jf.q) bVar6).u(componentKey, this);
                    if (objU2 == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    componentKey3 = componentKey;
                    workspaceViewModel3 = workspaceViewModel4;
                    workspaceViewModel3.u((lf.i0) objU2);
                    componentKey = componentKey3;
                }
                WorkspaceViewModel.h(workspaceViewModel4, componentKey);
                return nVar;
            case 3:
                componentKey = (ComponentKey) this.f20112l;
                uh.a.l0(obj);
                nVar2 = nVar;
                if (nVar2 == null) {
                    mf.b bVar7 = workspaceViewModel4.f7588j;
                    this.f20112l = componentKey;
                    this.f20107e = workspaceViewModel4;
                    this.f20111k = 4;
                    objU2 = ((jf.q) bVar7).u(componentKey, this);
                    if (objU2 == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    componentKey3 = componentKey;
                    workspaceViewModel3 = workspaceViewModel4;
                    workspaceViewModel3.u((lf.i0) objU2);
                    componentKey = componentKey3;
                }
                WorkspaceViewModel.h(workspaceViewModel4, componentKey);
                return nVar;
            case 4:
                workspaceViewModel3 = (WorkspaceViewModel) this.f20107e;
                ComponentKey componentKey5 = (ComponentKey) this.f20112l;
                uh.a.l0(obj);
                componentKey3 = componentKey5;
                objU2 = obj;
                workspaceViewModel3.u((lf.i0) objU2);
                componentKey = componentKey3;
                WorkspaceViewModel.h(workspaceViewModel4, componentKey);
                return nVar;
            case 5:
                WorkspaceViewModel workspaceViewModel5 = (WorkspaceViewModel) this.f20107e;
                ComponentKey componentKey6 = (ComponentKey) this.f20112l;
                uh.a.l0(obj);
                componentKey2 = componentKey6;
                workspaceViewModel = workspaceViewModel5;
                objU = obj;
                workspaceViewModel.u((lf.i0) objU);
                componentKey = componentKey2;
                WorkspaceViewModel.h(workspaceViewModel4, componentKey);
                return nVar;
            case 6:
                componentKey = (ComponentKey) this.f20112l;
                uh.a.l0(obj);
                WorkspaceViewModel.h(workspaceViewModel4, componentKey);
                return nVar;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }
}
