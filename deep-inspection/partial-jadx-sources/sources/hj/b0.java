package hj;

import android.R;
import android.content.Context;
import android.view.ContextThemeWrapper;
import android.widget.Toast;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.ui.common.ModelFeature;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class b0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13691e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ c0 f13692h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f13693i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f13694j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b0(c0 c0Var, int i6, int i10, Continuation continuation) {
        super(2, continuation);
        this.f13692h = c0Var;
        this.f13693i = i6;
        this.f13694j = i10;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new b0(this.f13692h, this.f13693i, this.f13694j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:51:0x011f  */
    /* JADX WARN: Code duplicated, block: B:57:0x0135  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        String str;
        t tVar;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13691e;
        if (i6 == 0) {
            uh.a.l0(obj);
            this.f13691e = 1;
            if (DelayKt.delay(400L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        c0 c0Var = this.f13692h;
        boolean z2 = c0Var.f13708r;
        mm.n nVar = mm.n.f17980a;
        AppsEdgeViewModel appsEdgeViewModel = c0Var.f13699i;
        int i10 = this.f13693i;
        if (z2 || c0Var.f13703m != -1) {
            t tVar2 = c0Var.f13704n;
            if (tVar2 != null) {
                tVar2.b(this.f13694j, i10);
            }
            c0Var.f13701k = i10;
        } else {
            int i11 = 0;
            if (22 <= appsEdgeViewModel.e()) {
                Context context = c0Var.f13697e;
                gi.k.m(context, "context");
                Toast.makeText(new ContextThemeWrapper(context, R.style.Theme.DeviceDefault.Light), context.getResources().getString(com.sec.android.app.launcher.R.string.maximum_task_popup, 22), 0).show();
                return nVar;
            }
            AppsEdgeItem appsEdgeItem = c0Var.f13713x;
            if (appsEdgeItem != null && (tVar = c0Var.f13704n) != null) {
                z zVar = tVar.f13807a;
                LogTagBuildersKt.info(zVar, "onAddItem : pos=" + i10 + " item=" + appsEdgeItem);
                zVar.f13836t.A = true;
                m0 m0Var = zVar.f13837u;
                if (m0Var == null) {
                    gi.k.Z("favoriteAdapter");
                    throw null;
                }
                LogTagBuildersKt.info(m0Var, "addItem : pos=" + i10 + " item=" + appsEdgeItem);
                List list = m0Var.f3493e.f3232f;
                gi.k.l(list, "currentList");
                ArrayList arrayListX0 = nm.m.X0(list);
                arrayListX0.add(i10, appsEdgeItem);
                for (Object obj2 : arrayListX0) {
                    int i12 = i11 + 1;
                    if (i11 < 0) {
                        uh.a.k0();
                        throw null;
                    }
                    ((AppsEdgeItem) obj2).setPosition(i11);
                    i11 = i12;
                }
                m0Var.b(arrayListX0);
            }
            c0Var.f13703m = i10;
            c0Var.f13701k = i10;
        }
        c0Var.f13705o = null;
        SALoggingUtils sALoggingUtils = SALoggingUtils.INSTANCE;
        if (((Boolean) appsEdgeViewModel.f7781u.getValue()).booleanValue()) {
            if (ModelFeature.Companion.isFoldModel()) {
                boolean z3 = ki.c.f16551a;
                if (ki.b.a()) {
                    str = "EG_201_S1";
                } else {
                    str = "EG_201";
                }
            } else {
                str = "EG_201";
            }
        } else if (ModelFeature.Companion.isFoldModel()) {
            boolean z9 = ki.c.f16551a;
            if (ki.b.a()) {
                str = "EG_202_S1";
            } else {
                str = "EG_202";
            }
        } else {
            str = "EG_202";
        }
        sALoggingUtils.sendEvent(str, (12 & 2) != 0 ? "" : ((Boolean) appsEdgeViewModel.f7781u.getValue()).booleanValue() ? "EG_2005" : "EG_2073", (12 & 4) == 0 ? null : "", (12 & 8) != 0 ? -1L : 0L, (12 & 16) != 0 ? new LinkedHashMap() : null);
        return nVar;
    }
}
