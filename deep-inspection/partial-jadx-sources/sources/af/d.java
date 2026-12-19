package af;

import android.view.View;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.SpannableItem;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;
import gi.k;
import lf.h0;
import lf.i0;
import of.n2;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class d implements View.OnFocusChangeListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f416e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ LogTag f417h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f418i;

    public /* synthetic */ d(LogTag logTag, Object obj, int i6) {
        this.f416e = i6;
        this.f417h = logTag;
        this.f418i = obj;
    }

    @Override // android.view.View.OnFocusChangeListener
    public final void onFocusChange(View view, boolean z2) {
        int i6 = this.f416e;
        Object obj = this.f418i;
        LogTag logTag = this.f417h;
        switch (i6) {
            case 0:
                g gVar = (g) logTag;
                e eVar = (e) obj;
                k.m(gVar, "this$0");
                k.m(eVar, "$holder");
                if (!z2) {
                    xe.a aVar = eVar.f419e;
                    aVar.f25619j.setVisibility(8);
                    aVar.f25620k.setBackgroundResource(0);
                } else {
                    gVar.a(eVar);
                }
                break;
            default:
                n2 n2Var = (n2) logTag;
                h0 h0Var = (h0) obj;
                if (!z2) {
                    n2Var.getClass();
                    if ((h0Var instanceof SpannableItem) && (h0Var instanceof i0)) {
                        kf.k kVarQ = n2Var.q(h0Var.f16955r);
                        if (kVarQ != null) {
                            WorkspaceCellLayout workspaceCellLayout = kVarQ.f16511h;
                            workspaceCellLayout.getClass();
                            LogTagBuildersKt.info(workspaceCellLayout, "clearWidgetFocusOutline");
                            workspaceCellLayout.getWidgetFocusOutlineHolder().clearWidgetFocusOutlineIfExists();
                        } else {
                            LogTagBuildersKt.info(n2Var, "clearWidgetFocusOutlineView failed pageId=" + h0Var.f16955r + ", " + h0Var);
                        }
                        break;
                    }
                } else {
                    n2Var.getClass();
                    if ((h0Var instanceof SpannableItem) && (h0Var instanceof i0)) {
                        kf.k kVarQ2 = n2Var.q(h0Var.f16955r);
                        if (kVarQ2 != null) {
                            kVarQ2.f16511h.K(h0Var.f16950m);
                        } else {
                            LogTagBuildersKt.info(n2Var, "startWidgetFocusOutlineView failed pageId=" + h0Var.f16955r + ", " + h0Var);
                        }
                        break;
                    }
                }
                break;
        }
    }
}
