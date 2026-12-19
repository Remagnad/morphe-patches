package s9;

import android.app.ActivityOptions;
import android.content.Context;
import android.content.Intent;
import android.widget.Toast;
import com.honeyspace.common.reflection.ContextReflection;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.util.PackageUtils;
import com.sec.android.app.launcher.R;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes.dex */
public final class d extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f22124e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppItem f22125h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Context f22126i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ e f22127j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(AppItem appItem, Context context, e eVar, Continuation continuation) {
        super(2, continuation);
        this.f22125h = appItem;
        this.f22126i = context;
        this.f22127j = eVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new d(this.f22125h, this.f22126i, this.f22127j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((d) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        z0 z0Var;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f22124e;
        boolean z2 = true;
        if (i6 == 0) {
            uh.a.l0(obj);
            this.f22124e = 1;
            if (DelayKt.delay(30L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        Intent intentMakeLaunchIntent = PackageUtils.INSTANCE.makeLaunchIntent(this.f22125h, (30 & 2) != 0 ? null : null, (30 & 4) != 0 ? null : null, (30 & 8) != 0 ? null : null, (30 & 16) != 0 ? null : null);
        if (intentMakeLaunchIntent != null) {
            Context context = this.f22126i;
            AppItem appItem = this.f22125h;
            e eVar = this.f22127j;
            try {
                intentMakeLaunchIntent.addFlags(AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON);
                ActivityOptions activityOptionsMakeBasic = ActivityOptions.makeBasic();
                activityOptionsMakeBasic.setSplashScreenStyle(1);
                new ContextReflection().startActivityAsUser(context, intentMakeLaunchIntent, activityOptionsMakeBasic.toBundle(), appItem.getComponent().getUser());
                if (eVar.f22144s != 4) {
                    z2 = false;
                }
                if (z2 && (z0Var = eVar.f22145t) != null) {
                    ((r9.j) z0Var).a();
                }
            } catch (Exception unused) {
                Toast.makeText(context, context.getResources().getString(R.string.search_toast_try_again), 0).show();
            }
        }
        return mm.n.f17980a;
    }
}
