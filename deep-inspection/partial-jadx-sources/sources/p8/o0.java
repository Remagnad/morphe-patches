package p8;

import android.graphics.Point;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponentEntryPoint;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.SupportedGridStyle;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.HomeUpDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import dagger.hilt.EntryPoints;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes.dex */
public final class o0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19843e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ u0 f19844h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ PreferenceDataSource f19845i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o0(u0 u0Var, PreferenceDataSource preferenceDataSource, Continuation continuation) {
        super(2, continuation);
        this.f19844h = u0Var;
        this.f19845i = preferenceDataSource;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new o0(this.f19844h, this.f19845i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((o0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Point point;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19843e;
        if (i6 == 0) {
            uh.a.l0(obj);
            u0 u0Var = this.f19844h;
            PreferenceDataSource preferenceDataSourceC = u0Var.c();
            DeviceStatusSource deviceStatusSource = u0Var.deviceStatusSource;
            if (deviceStatusSource == null) {
                gi.k.Z("deviceStatusSource");
                throw null;
            }
            if (DeviceStatusSource.DefaultImpls.isMainState$default(deviceStatusSource, false, 1, null)) {
                point = new Point(preferenceDataSourceC.getWorkspaceCellX().getValue().intValue(), preferenceDataSourceC.getWorkspaceCellY().getValue().intValue());
            } else {
                StateFlow<Integer> workspaceCellXForCover = preferenceDataSourceC.getWorkspaceCellXForCover();
                if (workspaceCellXForCover == null) {
                    workspaceCellXForCover = preferenceDataSourceC.getWorkspaceCellX();
                }
                int iIntValue = workspaceCellXForCover.getValue().intValue();
                StateFlow<Integer> workspaceCellYForCover = preferenceDataSourceC.getWorkspaceCellYForCover();
                point = new Point(iIntValue, (workspaceCellYForCover != null ? workspaceCellYForCover.getValue() : preferenceDataSourceC.getWorkspaceCellY().getValue()).intValue());
            }
            SupportedGridStyle supportedGridStyle = ((HoneySpaceComponentEntryPoint) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(u0Var.f19876j, 0, 1, null), HoneySpaceComponentEntryPoint.class)).getSupportedGridStyle();
            LogTagBuildersKt.info(u0Var, "current grid style = " + point + " supported gird style = " + supportedGridStyle.getCurrentHomeSupportedGridList());
            if (supportedGridStyle.getCurrentHomeSupportedGridList().contains(point)) {
                HomeUpDataSource.WorkspaceGrid workspaceGrid = new HomeUpDataSource.WorkspaceGrid(new Point(point.x, point.y), false);
                LogTagBuildersKt.info(u0Var, "disable widget resize clear");
                HomeUpDataSource homeUp = this.f19845i.getHomeUp();
                this.f19843e = 1;
                if (homeUp.save(workspaceGrid, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}
