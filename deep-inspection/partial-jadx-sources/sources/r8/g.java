package r8;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Point;
import android.view.View;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.HoneyBackground;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostView;
import com.honeyspace.ui.common.widget.WidgetSizeUtil;
import of.n2;

/* JADX INFO: loaded from: classes.dex */
public final class g extends kotlin.jvm.internal.k implements um.g {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f21346e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ LogTag f21347h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f21348i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ g(LogTag logTag, Object obj, int i6) {
        super(4);
        this.f21346e = i6;
        this.f21347h = logTag;
        this.f21348i = obj;
    }

    public final void a(Resources resources, HoneyBackground honeyBackground, float f10, boolean z2) {
        int i6 = this.f21346e;
        Object obj = this.f21348i;
        LogTag logTag = this.f21347h;
        switch (i6) {
            case 0:
                gi.k.m(resources, "res");
                gi.k.m(honeyBackground, "honeyBackground");
                ((n) logTag).b().setProgress(resources, honeyBackground, f10, ((HoneyScreen) obj).getContextHash(), z2);
                break;
            default:
                gi.k.m(resources, "res");
                gi.k.m(honeyBackground, "honeyBackground");
                ((n) logTag).b().setProgress(resources, honeyBackground, f10, ((HoneyScreen) obj).getContextHash(), z2);
                break;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // um.g
    public final Object invoke(Object obj, Object obj2, Object obj3, Object obj4) {
        mm.n nVar = mm.n.f17980a;
        switch (this.f21346e) {
            case 0:
                a((Resources) obj, (HoneyBackground) obj2, ((Number) obj3).floatValue(), ((Boolean) obj4).booleanValue());
                break;
            case 1:
                a((Resources) obj, (HoneyBackground) obj2, ((Number) obj3).floatValue(), ((Boolean) obj4).booleanValue());
                break;
            default:
                int iIntValue = ((Number) obj).intValue();
                Context context = (Context) obj2;
                int iIntValue2 = ((Number) obj3).intValue();
                int iIntValue3 = ((Number) obj4).intValue();
                gi.k.m(context, "context");
                n2 n2Var = (n2) this.f21347h;
                WidgetSizeUtil widgetSizeUtil = n2Var.f19193m;
                T value = n2Var.f19187e.D1.getValue();
                gi.k.j(value);
                Point point = (Point) value;
                View view = (View) this.f21348i;
                HoneyAppWidgetHostView honeyAppWidgetHostView = view instanceof HoneyAppWidgetHostView ? (HoneyAppWidgetHostView) view : null;
                widgetSizeUtil.updateWidgetSizeRanges(iIntValue, context, iIntValue2, iIntValue3, (496 & 16) != 0 ? WidgetSizeUtil.Companion.getEMPTY_SIZE() : point, (496 & 32) != 0 ? Boolean.FALSE : honeyAppWidgetHostView != null ? Boolean.valueOf(honeyAppWidgetHostView.isSmartSuggestion()) : null, (496 & 64) != 0 ? Boolean.FALSE : null, (496 & 128) != 0 ? Boolean.FALSE : null, (496 & 256) != 0 ? null : null);
                break;
        }
        return nVar;
    }
}
