package jj;

import android.app.ActivityOptions;
import android.app.PendingIntent;
import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import com.honeyspace.common.reflection.ActivityOptionsReflection;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class s extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15695e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeViewModel f15696h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s(AppsEdgeViewModel appsEdgeViewModel, Continuation continuation) {
        super(2, continuation);
        this.f15696h = appsEdgeViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new s(this.f15696h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((s) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15695e;
        AppsEdgeViewModel appsEdgeViewModel = this.f15696h;
        if (i6 == 0) {
            uh.a.l0(obj);
            appsEdgeViewModel.f7772l.getClass();
            gi.b.a(appsEdgeViewModel.f7767e);
            this.f15695e = 1;
            if (DelayKt.delay(300L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        hj.w wVar = appsEdgeViewModel.f7782v;
        Bundle bundle = null;
        if (wVar == null) {
            gi.k.Z("panelClient");
            throw null;
        }
        View view = new View(appsEdgeViewModel.f7767e);
        gi.a aVar = appsEdgeViewModel.f7773m;
        Intent intentC = aVar.c();
        Integer num = (Integer) aVar.f12230j.get(GlobalSettingKeys.INSTANCE.getSYSTEM_SETTINGS_NEW_DEX()).getValue();
        if (num != null && num.intValue() == 1) {
            ActivityOptions activityOptionsMakeBasic = ActivityOptions.makeBasic();
            activityOptionsMakeBasic.setLaunchDisplayId(0);
            new ActivityOptionsReflection().setForceLaunchWindowingMode(activityOptionsMakeBasic, 1);
            new ActivityOptionsReflection().setSplashscreenStyle(activityOptionsMakeBasic, 1);
            bundle = activityOptionsMakeBasic.toBundle();
        }
        PendingIntent activity = PendingIntent.getActivity(aVar.f12227e, 0, intentC, 167772160, bundle);
        gi.k.l(activity, "getActivity(\n        con…e -> null\n        }\n    )");
        wVar.f13812a.invoke(view, activity);
        return mm.n.f17980a;
    }
}
