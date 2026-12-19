package pf;

import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.PostPositionDataSource;
import com.honeyspace.sdk.database.entity.PostPositionFrontHomeData;
import com.honeyspace.sdk.database.entity.PostPositionHomeData;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class w extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public WorkspaceViewModel f20298e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public lf.i0 f20299h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Iterator f20300i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f20301j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20302k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ lf.i0 f20303l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w(WorkspaceViewModel workspaceViewModel, lf.i0 i0Var, Continuation continuation) {
        super(2, continuation);
        this.f20302k = workspaceViewModel;
        this.f20303l = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new w(this.f20302k, this.f20303l, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((w) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:19:0x006c  */
    /* JADX WARN: Code duplicated, block: B:26:0x00b7  */
    /* JADX WARN: Code duplicated, block: B:37:0x00f7  */
    /* JADX WARN: Code duplicated, block: B:47:0x0103 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:51:0x00f1 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        WorkspaceViewModel workspaceViewModel;
        lf.b0 b0Var;
        List<PostPositionFrontHomeData> frontHomeItems;
        Iterator it;
        lf.i0 i0Var;
        Iterator it2;
        lf.i0 i0Var2;
        PostPositionHomeData postPositionHomeData;
        PostPositionFrontHomeData postPositionFrontHomeData;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20301j;
        if (i6 == 0) {
            uh.a.l0(obj);
            workspaceViewModel = this.f20302k;
            boolean zIsMainState = workspaceViewModel.B.isMainState(workspaceViewModel.X1);
            PostPositionDataSource postPositionDataSource = workspaceViewModel.f7623v;
            lf.i0 i0Var3 = this.f20303l;
            if (zIsMainState) {
                lf.b0 b0Var2 = (lf.b0) i0Var3;
                if (postPositionDataSource.isExistOnHome(b0Var2.f16896m.getComponent().getPackageName())) {
                    List<PostPositionHomeData> homeItems = postPositionDataSource.getHomeItems(b0Var2.f16896m.getComponent().getPackageName());
                    if (homeItems != null) {
                        it2 = homeItems.iterator();
                        i0Var2 = i0Var3;
                        while (it2.hasNext()) {
                            postPositionHomeData = (PostPositionHomeData) it2.next();
                            if (postPositionHomeData.getItemType() != 0) {
                            }
                        }
                    }
                } else if (workspaceViewModel.B.isCoverState(workspaceViewModel.X1) && Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                    b0Var = (lf.b0) i0Var3;
                    if (postPositionDataSource.isExistOnFrontHome(b0Var.f16896m.getComponent().getPackageName()) && (frontHomeItems = postPositionDataSource.getFrontHomeItems(b0Var.f16896m.getComponent().getPackageName())) != null) {
                        it = frontHomeItems.iterator();
                        i0Var = i0Var3;
                        while (it.hasNext()) {
                            postPositionFrontHomeData = (PostPositionFrontHomeData) it.next();
                            if (postPositionFrontHomeData.getItemType() != 0) {
                            }
                        }
                    }
                }
            } else if (workspaceViewModel.B.isCoverState(workspaceViewModel.X1)) {
                b0Var = (lf.b0) i0Var3;
                if (postPositionDataSource.isExistOnFrontHome(b0Var.f16896m.getComponent().getPackageName())) {
                    it = frontHomeItems.iterator();
                    i0Var = i0Var3;
                    while (it.hasNext()) {
                        postPositionFrontHomeData = (PostPositionFrontHomeData) it.next();
                        if (postPositionFrontHomeData.getItemType() != 0) {
                        }
                    }
                }
            }
        } else if (i6 == 1) {
            it2 = this.f20300i;
            i0Var2 = this.f20299h;
            workspaceViewModel = this.f20298e;
            uh.a.l0(obj);
            while (it2.hasNext()) {
                postPositionHomeData = (PostPositionHomeData) it2.next();
                if (postPositionHomeData.getItemType() != 0 && !postPositionHomeData.getResultState()) {
                    ((jf.q) workspaceViewModel.f7588j).v(i0Var2);
                    LogTagBuildersKt.info(workspaceViewModel, "load remained workspace postPosition items = " + i0Var2);
                    lf.b0 b0Var3 = (lf.b0) i0Var2;
                    WorkspaceViewModel.o(workspaceViewModel, b0Var3, postPositionHomeData);
                    String packageName = b0Var3.f16896m.getComponent().getPackageName();
                    DisplayType displayType = DisplayType.MAIN;
                    this.f20298e = workspaceViewModel;
                    this.f20299h = i0Var2;
                    this.f20300i = it2;
                    this.f20301j = 1;
                    if (WorkspaceViewModel.a(workspaceViewModel, packageName, b0Var3, displayType, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            }
        } else {
            if (i6 != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            it = this.f20300i;
            i0Var = this.f20299h;
            workspaceViewModel = this.f20298e;
            uh.a.l0(obj);
            while (it.hasNext()) {
                postPositionFrontHomeData = (PostPositionFrontHomeData) it.next();
                if (postPositionFrontHomeData.getItemType() != 0 && !postPositionFrontHomeData.getResultState()) {
                    ((jf.q) workspaceViewModel.f7588j).v(i0Var);
                    LogTagBuildersKt.info(workspaceViewModel, "load remained workspace postPosition items(front) = " + i0Var);
                    lf.b0 b0Var4 = (lf.b0) i0Var;
                    WorkspaceViewModel.n(workspaceViewModel, b0Var4, postPositionFrontHomeData);
                    String packageName2 = b0Var4.f16896m.getComponent().getPackageName();
                    DisplayType displayType2 = DisplayType.COVER;
                    this.f20298e = workspaceViewModel;
                    this.f20299h = i0Var;
                    this.f20300i = it;
                    this.f20301j = 2;
                    if (WorkspaceViewModel.a(workspaceViewModel, packageName2, b0Var4, displayType2, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            }
        }
        return mm.n.f17980a;
    }
}
