package p8;

import android.graphics.Point;
import com.honeyspace.sdk.source.HomeUpDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.sec.android.app.launcher.plugins.apptray.ExpandableAppsGrid;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class a extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19747e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ PreferenceDataSource f19748h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ExpandableAppsGrid f19749i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(PreferenceDataSource preferenceDataSource, ExpandableAppsGrid expandableAppsGrid, Continuation continuation) {
        super(2, continuation);
        this.f19748h = preferenceDataSource;
        this.f19749i = expandableAppsGrid;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new a(this.f19748h, this.f19749i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((a) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:20:0x007c A[RETURN] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        HomeUpDataSource.ApplistGrid applistGrid;
        HomeUpDataSource homeUp;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19747e;
        ExpandableAppsGrid expandableAppsGrid = this.f19749i;
        if (i6 != 0) {
            if (i6 == 1) {
                uh.a.l0(obj);
            } else if (i6 == 2) {
                uh.a.l0(obj);
                applistGrid = new HomeUpDataSource.ApplistGrid(new Point(expandableAppsGrid.getAppsNumColumns(), expandableAppsGrid.getAppsNumRows()));
                homeUp = this.f19748h.getHomeUp();
                this.f19747e = 3;
                if (homeUp.save(applistGrid, this) == coroutine_suspended) {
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
        PreferenceDataSource preferenceDataSource = this.f19748h;
        Integer numBoxInt = Boxing.boxInt(expandableAppsGrid.getAppsNumColumns());
        this.f19747e = 1;
        if (PreferenceDataSource.DefaultImpls.save$default(preferenceDataSource, PreferenceDataSource.Constants.KEY_APPLIST_CELLX, numBoxInt, null, this, 4, null) == coroutine_suspended) {
            return coroutine_suspended;
        }
        PreferenceDataSource preferenceDataSource2 = this.f19748h;
        Integer numBoxInt2 = Boxing.boxInt(expandableAppsGrid.getAppsNumRows());
        this.f19747e = 2;
        if (PreferenceDataSource.DefaultImpls.save$default(preferenceDataSource2, PreferenceDataSource.Constants.KEY_APPLIST_CELLY, numBoxInt2, null, this, 4, null) == coroutine_suspended) {
            return coroutine_suspended;
        }
        applistGrid = new HomeUpDataSource.ApplistGrid(new Point(expandableAppsGrid.getAppsNumColumns(), expandableAppsGrid.getAppsNumRows()));
        homeUp = this.f19748h.getHomeUp();
        this.f19747e = 3;
        if (homeUp.save(applistGrid, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mm.n.f17980a;
    }
}
