package gl;

import android.appwidget.AppWidgetProviderInfo;
import android.content.ComponentName;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.source.entity.AddWidgetAndShortcutData;
import com.honeyspace.sdk.source.entity.PendingItem;
import com.sec.android.app.launcher.AddItemActivity;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f12272e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AddItemActivity f12273h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ AppWidgetProviderInfo f12274i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int[] f12275j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f12276k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(AddItemActivity addItemActivity, AppWidgetProviderInfo appWidgetProviderInfo, int[] iArr, int i6, Continuation continuation) {
        super(2, continuation);
        this.f12273h = addItemActivity;
        this.f12274i = appWidgetProviderInfo;
        this.f12275j = iArr;
        this.f12276k = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new d(this.f12273h, this.f12274i, this.f12275j, this.f12276k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((d) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f12272e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow event = HoneySharedDataKt.getEvent((HoneySharedData) this.f12273h.f8112n.getValue(), "AddWidgetAndShortcut");
            if (event != null) {
                ComponentName componentName = this.f12274i.provider;
                gi.k.l(componentName, "providerInfo.provider");
                int[] iArr = this.f12275j;
                AddWidgetAndShortcutData addWidgetAndShortcutData = new AddWidgetAndShortcutData(new PendingItem(-1, false, componentName, iArr[0], iArr[1], null, 0, 0, 0, 0, this.f12276k, null, null, null, true, 15328, null), -1);
                this.f12272e = 1;
                if (event.emit(addWidgetAndShortcutData, this) == coroutine_suspended) {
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
