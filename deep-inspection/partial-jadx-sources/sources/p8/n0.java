package p8;

import android.graphics.Point;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.HomeUpDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.sec.android.app.launcher.plugins.home.ExpandableHomeGrid;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class n0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19835e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ExpandableHomeGrid f19836h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ u0 f19837i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ PreferenceDataSource f19838j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n0(ExpandableHomeGrid expandableHomeGrid, u0 u0Var, PreferenceDataSource preferenceDataSource, Continuation continuation) {
        super(2, continuation);
        this.f19836h = expandableHomeGrid;
        this.f19837i = u0Var;
        this.f19838j = preferenceDataSource;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new n0(this.f19836h, this.f19837i, this.f19838j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((n0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:20:0x00bf A[RETURN] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        HomeUpDataSource.WorkspaceGrid workspaceGrid;
        HomeUpDataSource homeUp;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19835e;
        ExpandableHomeGrid expandableHomeGrid = this.f19836h;
        if (i6 != 0) {
            if (i6 == 1) {
                uh.a.l0(obj);
            } else if (i6 == 2) {
                uh.a.l0(obj);
                workspaceGrid = new HomeUpDataSource.WorkspaceGrid(new Point(expandableHomeGrid.getHomeNumColumns(), expandableHomeGrid.getHomeNumRows()), !expandableHomeGrid.isWidgetResize());
                homeUp = this.f19838j.getHomeUp();
                this.f19835e = 3;
                if (homeUp.save(workspaceGrid, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 3) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        LogTagBuildersKt.info(this.f19837i, "home grid change " + (expandableHomeGrid.getHomeNumColumns() + "X" + expandableHomeGrid.getHomeNumRows()) + "  disableWidgetResize=" + (!expandableHomeGrid.isWidgetResize()));
        PreferenceDataSource preferenceDataSource = this.f19838j;
        Integer numBoxInt = Boxing.boxInt(expandableHomeGrid.getHomeNumColumns());
        this.f19835e = 1;
        if (PreferenceDataSource.DefaultImpls.save$default(preferenceDataSource, PreferenceDataSource.Constants.KEY_WORKSPACE_CELLX, numBoxInt, null, this, 4, null) == coroutine_suspended) {
            return coroutine_suspended;
        }
        PreferenceDataSource preferenceDataSource2 = this.f19838j;
        Integer numBoxInt2 = Boxing.boxInt(expandableHomeGrid.getHomeNumRows());
        this.f19835e = 2;
        if (PreferenceDataSource.DefaultImpls.save$default(preferenceDataSource2, PreferenceDataSource.Constants.KEY_WORKSPACE_CELLY, numBoxInt2, null, this, 4, null) == coroutine_suspended) {
            return coroutine_suspended;
        }
        workspaceGrid = new HomeUpDataSource.WorkspaceGrid(new Point(expandableHomeGrid.getHomeNumColumns(), expandableHomeGrid.getHomeNumRows()), !expandableHomeGrid.isWidgetResize());
        homeUp = this.f19838j.getHomeUp();
        this.f19835e = 3;
        if (homeUp.save(workspaceGrid, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mm.n.f17980a;
    }
}
