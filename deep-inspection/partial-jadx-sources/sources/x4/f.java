package x4;

import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.fragment.app.y;
import com.android.quickstep.RecentsActivity;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.di.HoneySpaceComponentVersion;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneySpaceManager;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.StateFlow;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f25157e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ RecentsActivity f25158h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ HoneySpaceManager f25159i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(RecentsActivity recentsActivity, HoneySpaceManager honeySpaceManager, Continuation continuation) {
        super(2, continuation);
        this.f25158h = recentsActivity;
        this.f25159i = honeySpaceManager;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f(this.f25158h, this.f25159i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((f) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f25157e;
        if (i6 == 0) {
            uh.a.l0(obj);
            ItemGroupData itemGroupData = new ItemGroupData(-100, HoneyType.RECENT_SCREEN.getType(), -100, null, 0, 0, 0, null, null, 0, 0.0f, 0.0f, 0.0f, null, 0, 32760, null);
            HoneySpaceManager honeySpaceManager = this.f25159i;
            RecentsActivity recentsActivity = this.f25158h;
            Honey honeyCreateAloneHoney = honeySpaceManager.createAloneHoney(recentsActivity, itemGroupData);
            recentsActivity.f4835k = honeyCreateAloneHoney;
            if (honeyCreateAloneHoney != null) {
                View view = honeyCreateAloneHoney.getView();
                LogTagBuildersKt.info(recentsActivity, "honey: " + honeyCreateAloneHoney);
                FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
                View decorView = recentsActivity.getWindow().getDecorView();
                k.l(decorView, "window.decorView");
                ViewExtensionKt.addView(decorView, view, layoutParams);
                View decorView2 = recentsActivity.getWindow().getDecorView();
                k.k(decorView2, "null cannot be cast to non-null type android.view.ViewGroup");
                ((ViewGroup) decorView2).setOnApplyWindowInsetsListener(new e(recentsActivity, 0));
            }
            HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager = recentsActivity.componentManager;
            if (honeyGeneratedComponentManager == null) {
                k.Z("componentManager");
                throw null;
            }
            HoneySpaceComponentVersion value = honeyGeneratedComponentManager.getVersionState().getValue();
            HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager2 = recentsActivity.componentManager;
            if (honeyGeneratedComponentManager2 == null) {
                k.Z("componentManager");
                throw null;
            }
            StateFlow<HoneySpaceComponentVersion> versionState = honeyGeneratedComponentManager2.getVersionState();
            k2.d dVar = new k2.d(2, value, recentsActivity);
            this.f25157e = 1;
            if (versionState.collect(dVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        throw new y();
    }
}
