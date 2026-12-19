package r9;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import com.honeyspace.ui.common.entity.HoneySpaceUIComponent;
import com.honeyspace.ui.common.trace.TraceUtils;
import d9.x0;
import d9.z0;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class o implements View.OnApplyWindowInsetsListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f21429a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f21430b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f21431c;

    public /* synthetic */ o(int i6, Object obj, Object obj2) {
        this.f21429a = i6;
        this.f21430b = obj;
        this.f21431c = obj2;
    }

    @Override // android.view.View.OnApplyWindowInsetsListener
    public final WindowInsets onApplyWindowInsets(View view, WindowInsets windowInsets) {
        int i6 = this.f21429a;
        Object obj = this.f21431c;
        Object obj2 = this.f21430b;
        switch (i6) {
            case 0:
                q qVar = (q) obj2;
                gi.k.m(qVar, "this$0");
                return (WindowInsets) TraceUtils.INSTANCE.setTag("SearchUI applyWinInsets", new p(qVar, view, (z0) obj, windowInsets, 0));
            case 1:
                ba.e eVar = (ba.e) obj2;
                x0 x0Var = (x0) obj;
                gi.k.m(eVar, "this$0");
                gi.k.m(x0Var, "$this_with");
                Context context = view.getContext();
                gi.k.l(context, "v.context");
                eVar.b(context);
                x0Var.c(eVar.f3661h);
                return windowInsets;
            default:
                return HoneySpaceUIComponent.compose$lambda$9((HoneySpaceUIComponent) obj2, (ViewGroup) obj, view, windowInsets);
        }
    }
}
