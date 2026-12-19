package xb;

import android.view.View;
import android.widget.FrameLayout;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.source.entity.OpenWidgetGlobalOptionsData;
import com.honeyspace.ui.common.data.WidgetListOption;
import com.honeyspace.ui.common.entity.HoneyPot;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class a0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f25295e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ m0 f25296h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a0(m0 m0Var, Continuation continuation) {
        super(2, continuation);
        this.f25296h = m0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        a0 a0Var = new a0(this.f25296h, continuation);
        a0Var.f25295e = obj;
        return a0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        a0 a0Var = (a0) create((OpenWidgetGlobalOptionsData) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        a0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        HoneyPot honeyPot;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        OpenWidgetGlobalOptionsData openWidgetGlobalOptionsData = (OpenWidgetGlobalOptionsData) this.f25295e;
        if (gi.k.d(openWidgetGlobalOptionsData.getHoneyType(), HoneyType.HOTSEAT.getType()) || gi.k.d(openWidgetGlobalOptionsData.getHoneyType(), HoneyType.RUNNINGTASKS.getType()) || gi.k.d(openWidgetGlobalOptionsData.getHoneyType(), HoneyType.MORETASKS.getType())) {
            honeyPot = this.f25296h;
        } else {
            Honey honey = openWidgetGlobalOptionsData.getHoney();
            gi.k.k(honey, "null cannot be cast to non-null type com.honeyspace.ui.common.entity.HoneyPot");
            honeyPot = (HoneyPot) honey;
        }
        Honey honeyCreateHoney$default = HoneyPot.createHoney$default(honeyPot, null, HoneyType.WIDGETLIST.getType(), 0, uh.a.O(new WidgetListOption(openWidgetGlobalOptionsData.getPackageName(), null, openWidgetGlobalOptionsData.getType(), false, openWidgetGlobalOptionsData.getUserId(), null, 0, null, null, 482, null)), 5, null);
        if (honeyCreateHoney$default != null) {
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
            View rootView = honeyPot.getRootView();
            if (rootView != null) {
                ViewExtensionKt.addView(rootView, honeyCreateHoney$default.getView(), layoutParams);
            }
        }
        return mm.n.f17980a;
    }
}
