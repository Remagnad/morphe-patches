package hf;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.os.Process;
import com.honeyspace.ui.common.widget.BadgeIconProviderUtils;
import com.honeyspace.ui.common.widget.WidgetData;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetExpandViewModel;
import com.sec.android.app.launcher.R;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public WidgetExpandViewModel f13653e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Iterator f13654h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f13655i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f13656j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public /* synthetic */ Object f13657k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ List f13658l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ WidgetExpandViewModel f13659m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(List list, WidgetExpandViewModel widgetExpandViewModel, Continuation continuation) {
        super(2, continuation);
        this.f13658l = list;
        this.f13659m = widgetExpandViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        g gVar = new g(this.f13658l, this.f13659m, continuation);
        gVar.f13657k = obj;
        return gVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((g) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:36:0x00af  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FlowCollector flowCollector;
        Iterator it;
        WidgetExpandViewModel widgetExpandViewModel;
        int i6;
        Drawable badgeForUser;
        Drawable drawable;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = this.f13656j;
        if (i10 == 0) {
            uh.a.l0(obj);
            flowCollector = (FlowCollector) this.f13657k;
            it = this.f13658l.iterator();
            widgetExpandViewModel = this.f13659m;
            i6 = 0;
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            i6 = this.f13655i;
            it = this.f13654h;
            widgetExpandViewModel = this.f13653e;
            flowCollector = (FlowCollector) this.f13657k;
            uh.a.l0(obj);
        }
        while (it.hasNext()) {
            Object next = it.next();
            int i11 = i6 + 1;
            Drawable drawableB = null;
            if (i6 < 0) {
                uh.a.k0();
                throw null;
            }
            WidgetData widgetData = (WidgetData) next;
            Integer numBoxInt = Boxing.boxInt(i6);
            if (widgetData.getDrawable() != null) {
                drawable = widgetData.getDrawable();
            } else {
                widgetExpandViewModel.getClass();
                if (!widgetData.getHasPreviewLayout()) {
                    try {
                        int i12 = widgetData.getProviderInfo().previewImage;
                        Context context = widgetExpandViewModel.f7410e;
                        Drawable drawableD = (i12 == 0 || widgetData.getProviderInfo().loadPreviewImage(context, 0) == null) ? widgetExpandViewModel.d(widgetData) : widgetData.getProviderInfo().loadPreviewImage(context, 0);
                        if (gi.k.d(widgetData.getUserHandle(), Process.myUserHandle())) {
                            drawableB = drawableD;
                        } else {
                            int dimensionPixelSize = context.getResources().getDimensionPixelSize(R.dimen.badge_icon_size);
                            BadgeIconProviderUtils badgeIconProviderUtils = widgetExpandViewModel.f7415l;
                            if (badgeIconProviderUtils == null || (badgeForUser = badgeIconProviderUtils.getBadgeForUser(widgetData.getUserHandle(), dimensionPixelSize)) == null) {
                                drawableB = drawableD;
                            } else if (drawableD != null) {
                                drawableB = widgetExpandViewModel.b(drawableD, badgeForUser);
                            }
                        }
                    } catch (OutOfMemoryError unused) {
                    }
                }
                drawable = drawableB;
            }
            mm.f fVar = new mm.f(numBoxInt, drawable);
            this.f13657k = flowCollector;
            this.f13653e = widgetExpandViewModel;
            this.f13654h = it;
            this.f13655i = i11;
            this.f13656j = 1;
            if (flowCollector.emit(fVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            i6 = i11;
        }
        return mm.n.f17980a;
    }
}
