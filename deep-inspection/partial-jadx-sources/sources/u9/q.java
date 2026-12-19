package u9;

import android.content.Context;
import android.net.Uri;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import androidx.databinding.ViewDataBinding;
import d9.p0;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import s9.h0;

/* JADX INFO: loaded from: classes.dex */
public final class q extends h {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final p0 f23770j;

    public q(p0 p0Var) {
        super(p0Var);
        this.f23770j = p0Var;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "ListOneLineImageLargeCardItemViewHolder";
    }

    @Override // u9.h
    public final ViewDataBinding q() {
        return this.f23770j;
    }

    @Override // u9.h
    public final ImageView r() {
        return this.f23770j.f8542e;
    }

    @Override // u9.h
    public final void u(c cVar, CoroutineScope coroutineScope) {
        ViewGroup.LayoutParams layoutParams;
        Flow flowOnEach;
        Flow flowFlowOn;
        gi.k.m(cVar, "cardItem");
        p0 p0Var = this.f23770j;
        Uri uri = cVar.f23720n;
        if (uri != null) {
            h0 h0Var = cVar.f23726t;
            if (h0Var != null) {
                Context context = this.itemView.getContext();
                gi.k.l(context, "this.itemView.context");
                MutableStateFlow mutableStateFlowA = h0Var.a(context, uri);
                if (mutableStateFlowA != null && (flowOnEach = FlowKt.onEach(mutableStateFlowA, new p(this, null))) != null && (flowFlowOn = FlowKt.flowOn(flowOnEach, Dispatchers.getDefault())) != null) {
                    FlowKt.launchIn(flowFlowOn, coroutineScope);
                }
            }
            layoutParams = p0Var.f8547l.getLayoutParams();
            gi.k.k(layoutParams, "null cannot be cast to non-null type android.widget.RelativeLayout.LayoutParams");
            ((RelativeLayout.LayoutParams) layoutParams).removeRule(16);
        } else {
            layoutParams = null;
        }
        if (layoutParams == null) {
            ViewGroup.LayoutParams layoutParams2 = p0Var.f8547l.getLayoutParams();
            gi.k.k(layoutParams2, "null cannot be cast to non-null type android.widget.RelativeLayout.LayoutParams");
            ((RelativeLayout.LayoutParams) layoutParams2).addRule(16, p0Var.f8544i.getId());
            p0Var.f8545j.setImageDrawable(null);
        }
    }

    @Override // u9.h
    public final void v(c cVar) {
        gi.k.m(cVar, "cardItem");
        this.f23770j.c(cVar);
    }

    @Override // u9.h
    public final void w(String str) {
        p0 p0Var = this.f23770j;
        p0Var.f8543h.setContrastWord(str);
        p0Var.f8544i.setContrastWord(str);
    }
}
