package pf;

import android.content.ComponentName;
import android.content.pm.LauncherActivityInfo;
import android.os.UserHandle;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.PackageOperation;
import com.honeyspace.ui.common.model.AppItemCreator;
import com.honeyspace.ui.common.model.ContainerDataRetriever;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class h1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ComponentKey f20095e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public WorkspaceViewModel f20096h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Map f20097i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public lf.a0 f20098j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f20099k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f20100l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public /* synthetic */ Object f20101m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20102n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ PackageOperation f20103o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h1(PackageOperation packageOperation, WorkspaceViewModel workspaceViewModel, Continuation continuation) {
        super(2, continuation);
        this.f20102n = workspaceViewModel;
        this.f20103o = packageOperation;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        h1 h1Var = new h1(this.f20103o, this.f20102n, continuation);
        h1Var.f20101m = obj;
        return h1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((h1) create((LauncherActivityInfo) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:40:0x0149  */
    /* JADX WARN: Code duplicated, block: B:44:0x015b  */
    /* JADX WARN: Code duplicated, block: B:46:0x0171 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:47:0x0172  */
    /* JADX WARN: Code duplicated, block: B:49:0x017e  */
    /* JADX WARN: Code duplicated, block: B:68:0x01fc  */
    /* JADX WARN: Code duplicated, block: B:70:0x020f A[RETURN] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        LauncherActivityInfo launcherActivityInfo;
        ComponentKey componentKey;
        ComponentKey componentKey2;
        Object objU;
        LauncherActivityInfo launcherActivityInfo2;
        WorkspaceViewModel workspaceViewModel;
        Object next;
        ComponentKey componentKey3;
        mm.n nVar;
        LauncherActivityInfo launcherActivityInfo3;
        ComponentKey componentKey4;
        Object objCreate;
        WorkspaceViewModel workspaceViewModel2;
        int i6;
        lf.a0 a0Var;
        Map<IconItem, Integer> map;
        LauncherActivityInfo launcherActivityInfo4;
        lf.i0 i0Var;
        Object objU2;
        LauncherActivityInfo launcherActivityInfo5;
        ComponentKey componentKey5;
        WorkspaceViewModel workspaceViewModel3;
        lf.i0 i0VarH0;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = this.f20100l;
        mm.n nVar2 = mm.n.f17980a;
        WorkspaceViewModel workspaceViewModel4 = this.f20102n;
        if (i10 == 0) {
            uh.a.l0(obj);
            launcherActivityInfo = (LauncherActivityInfo) this.f20101m;
            ComponentName componentName = launcherActivityInfo.getComponentName();
            gi.k.l(componentName, "it.componentName");
            UserHandle user = launcherActivityInfo.getUser();
            gi.k.l(user, "it.user");
            componentKey = new ComponentKey(componentName, user);
            LogTagBuildersKt.info(workspaceViewModel4, "Package added : " + componentKey);
            if (workspaceViewModel4.U1) {
                UserHandle user2 = launcherActivityInfo.getUser();
                gi.k.l(user2, "it.user");
                lf.a0 a0Var2 = workspaceViewModel4.f7583h;
                a0Var2.getClass();
                boolean zB = lf.a0.b(user2);
                mf.b bVar = workspaceViewModel4.f7588j;
                if (zB && a0Var2.f16891k.contains("home_only_work_folder")) {
                    int i11 = a0Var2.f16891k.getInt("home_only_work_folder", -1);
                    Iterator<T> it = workspaceViewModel4.f0.iterator();
                    do {
                        if (!it.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it.next();
                        i0Var = (lf.i0) next;
                    } while (!(i0Var.isFolderItem() && i0Var.getItem().getId() == i11));
                    lf.i0 i0Var2 = (lf.i0) next;
                    if (i0Var2 != null) {
                        BaseItem item = i0Var2.getItem();
                        gi.k.k(item, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem");
                        Map<IconItem, Integer> children = ((FolderItem) item).getChildren();
                        AppItemCreator appItemCreator = workspaceViewModel4.A;
                        int iQ = ((jf.q) bVar).q();
                        this.f20101m = launcherActivityInfo;
                        this.f20095e = componentKey;
                        this.f20096h = workspaceViewModel4;
                        this.f20097i = children;
                        this.f20098j = a0Var2;
                        this.f20099k = i11;
                        this.f20100l = 1;
                        componentKey4 = componentKey;
                        objCreate = appItemCreator.create(iQ, null, componentKey, (24 & 8) != 0 ? false : false, (24 & 16) != 0 ? false : false, this);
                        if (objCreate == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        workspaceViewModel2 = workspaceViewModel4;
                        i6 = i11;
                        a0Var = a0Var2;
                        map = children;
                        launcherActivityInfo4 = launcherActivityInfo;
                        a0Var.a((AppItem) objCreate, i6, map);
                        i0VarH0 = workspaceViewModel2.h0(i6);
                        if (i0VarH0 != null) {
                            workspaceViewModel2.T1.l(i0VarH0, null);
                        }
                        launcherActivityInfo3 = launcherActivityInfo4;
                        nVar = nVar2;
                        componentKey3 = componentKey4;
                    } else {
                        componentKey3 = componentKey;
                        nVar = null;
                        launcherActivityInfo3 = launcherActivityInfo;
                    }
                    if (nVar == null) {
                        mf.b bVar2 = workspaceViewModel4.f7588j;
                        this.f20101m = launcherActivityInfo3;
                        this.f20095e = componentKey3;
                        this.f20096h = workspaceViewModel4;
                        this.f20097i = null;
                        this.f20098j = null;
                        this.f20100l = 2;
                        objU2 = ((jf.q) bVar2).u(componentKey3, this);
                        if (objU2 == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        launcherActivityInfo5 = launcherActivityInfo3;
                        componentKey5 = componentKey3;
                        workspaceViewModel3 = workspaceViewModel4;
                        workspaceViewModel3.u((lf.i0) objU2);
                        componentKey = componentKey5;
                        launcherActivityInfo = launcherActivityInfo5;
                    } else {
                        componentKey = componentKey3;
                        launcherActivityInfo = launcherActivityInfo3;
                    }
                } else {
                    componentKey2 = componentKey;
                    List appItems$default = ContainerDataRetriever.getAppItems$default(workspaceViewModel4.f7606p, HoneyType.HOTSEAT.getType(), null, false, 6, null);
                    ArrayList arrayList = new ArrayList();
                    for (Object obj2 : appItems$default) {
                        PackageOperation.Added added = (PackageOperation.Added) this.f20103o;
                        if (((ComponentKey) obj2).equalsTo(added.getPackageName(), added.getUser())) {
                            arrayList.add(obj2);
                        }
                    }
                    if (arrayList.contains(componentKey2)) {
                        LogTagBuildersKt.info(workspaceViewModel4, "skip add app - exist in hotesat");
                        componentKey = componentKey2;
                        launcherActivityInfo = launcherActivityInfo;
                    } else {
                        this.f20101m = launcherActivityInfo;
                        this.f20095e = componentKey2;
                        this.f20096h = workspaceViewModel4;
                        this.f20100l = 3;
                        objU = ((jf.q) bVar).u(componentKey2, this);
                        if (objU == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        launcherActivityInfo2 = launcherActivityInfo;
                        workspaceViewModel = workspaceViewModel4;
                        workspaceViewModel.u((lf.i0) objU);
                        launcherActivityInfo = launcherActivityInfo2;
                        componentKey = componentKey2;
                    }
                }
                WorkspaceViewModel.h(workspaceViewModel4, componentKey);
            }
            if (!workspaceViewModel4.U1) {
                this.f20101m = null;
                this.f20095e = null;
                this.f20096h = null;
                this.f20097i = null;
                this.f20098j = null;
                this.f20100l = 4;
                if (WorkspaceViewModel.b(workspaceViewModel4, launcherActivityInfo, componentKey, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else if (i10 == 1) {
            int i12 = this.f20099k;
            lf.a0 a0Var3 = this.f20098j;
            Map<IconItem, Integer> map2 = this.f20097i;
            WorkspaceViewModel workspaceViewModel5 = this.f20096h;
            ComponentKey componentKey6 = this.f20095e;
            launcherActivityInfo4 = (LauncherActivityInfo) this.f20101m;
            uh.a.l0(obj);
            componentKey4 = componentKey6;
            workspaceViewModel2 = workspaceViewModel5;
            map = map2;
            a0Var = a0Var3;
            i6 = i12;
            objCreate = obj;
            a0Var.a((AppItem) objCreate, i6, map);
            i0VarH0 = workspaceViewModel2.h0(i6);
            if (i0VarH0 != null) {
                workspaceViewModel2.T1.l(i0VarH0, null);
            }
            launcherActivityInfo3 = launcherActivityInfo4;
            nVar = nVar2;
            componentKey3 = componentKey4;
            if (nVar == null) {
                mf.b bVar3 = workspaceViewModel4.f7588j;
                this.f20101m = launcherActivityInfo3;
                this.f20095e = componentKey3;
                this.f20096h = workspaceViewModel4;
                this.f20097i = null;
                this.f20098j = null;
                this.f20100l = 2;
                objU2 = ((jf.q) bVar3).u(componentKey3, this);
                if (objU2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                launcherActivityInfo5 = launcherActivityInfo3;
                componentKey5 = componentKey3;
                workspaceViewModel3 = workspaceViewModel4;
                workspaceViewModel3.u((lf.i0) objU2);
                componentKey = componentKey5;
                launcherActivityInfo = launcherActivityInfo5;
            } else {
                componentKey = componentKey3;
                launcherActivityInfo = launcherActivityInfo3;
            }
            WorkspaceViewModel.h(workspaceViewModel4, componentKey);
            if (!workspaceViewModel4.U1) {
                this.f20101m = null;
                this.f20095e = null;
                this.f20096h = null;
                this.f20097i = null;
                this.f20098j = null;
                this.f20100l = 4;
                if (WorkspaceViewModel.b(workspaceViewModel4, launcherActivityInfo, componentKey, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else if (i10 == 2) {
            WorkspaceViewModel workspaceViewModel6 = this.f20096h;
            ComponentKey componentKey7 = this.f20095e;
            LauncherActivityInfo launcherActivityInfo6 = (LauncherActivityInfo) this.f20101m;
            uh.a.l0(obj);
            launcherActivityInfo5 = launcherActivityInfo6;
            componentKey5 = componentKey7;
            workspaceViewModel3 = workspaceViewModel6;
            objU2 = obj;
            workspaceViewModel3.u((lf.i0) objU2);
            componentKey = componentKey5;
            launcherActivityInfo = launcherActivityInfo5;
            WorkspaceViewModel.h(workspaceViewModel4, componentKey);
            if (!workspaceViewModel4.U1) {
                this.f20101m = null;
                this.f20095e = null;
                this.f20096h = null;
                this.f20097i = null;
                this.f20098j = null;
                this.f20100l = 4;
                if (WorkspaceViewModel.b(workspaceViewModel4, launcherActivityInfo, componentKey, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else if (i10 == 3) {
            workspaceViewModel = this.f20096h;
            ComponentKey componentKey8 = this.f20095e;
            launcherActivityInfo2 = (LauncherActivityInfo) this.f20101m;
            uh.a.l0(obj);
            componentKey2 = componentKey8;
            objU = obj;
            workspaceViewModel.u((lf.i0) objU);
            launcherActivityInfo = launcherActivityInfo2;
            componentKey = componentKey2;
            WorkspaceViewModel.h(workspaceViewModel4, componentKey);
            if (!workspaceViewModel4.U1) {
                this.f20101m = null;
                this.f20095e = null;
                this.f20096h = null;
                this.f20097i = null;
                this.f20098j = null;
                this.f20100l = 4;
                if (WorkspaceViewModel.b(workspaceViewModel4, launcherActivityInfo, componentKey, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else {
            if (i10 != 4) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return nVar2;
    }
}
