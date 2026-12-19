package u9;

import android.content.Context;
import android.net.Uri;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import androidx.databinding.ViewDataBinding;
import com.sec.android.app.launcher.R;
import d9.l0;
import java.util.concurrent.CancellationException;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import s9.h0;

/* JADX INFO: loaded from: classes.dex */
public final class o extends h {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final /* synthetic */ int f23765l = 0;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final l0 f23766j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Job f23767k;

    public o(l0 l0Var) {
        super(l0Var);
        this.f23766j = l0Var;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "ListCardItemViewHolder";
    }

    @Override // u9.h
    public final ViewDataBinding q() {
        return this.f23766j;
    }

    @Override // u9.h
    public final ImageView r() {
        return this.f23766j.f8498h;
    }

    @Override // u9.h
    public final void s() {
        Job job = this.f23767k;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
    }

    @Override // u9.h
    public final void u(c cVar, CoroutineScope coroutineScope) {
        mm.n nVar;
        Flow flowOnEach;
        Flow flowFlowOn;
        wh.b bVar;
        gi.k.m(cVar, "cardItem");
        StateFlow stateFlow = cVar.B;
        if (stateFlow != null && (bVar = (wh.b) stateFlow.getValue()) != null) {
            y(bVar, cVar);
        }
        um.a aVar = cVar.C;
        if (aVar != null) {
            aVar.mo181invoke();
        }
        this.f23767k = BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new m(cVar, this, null), 3, null);
        StateFlow stateFlow2 = cVar.B;
        l0 l0Var = this.f23766j;
        if (stateFlow2 == null) {
            l0Var.f8497e.setVisibility(8);
            l0Var.f8499i.setVisibility(0);
            l0Var.f8497e.removeAllViews();
        }
        Uri uri = cVar.f23720n;
        if (uri != null) {
            h0 h0Var = cVar.f23726t;
            if (h0Var != null) {
                Context context = this.itemView.getContext();
                gi.k.l(context, "this.itemView.context");
                MutableStateFlow mutableStateFlowA = h0Var.a(context, uri);
                if (mutableStateFlowA != null && (flowOnEach = FlowKt.onEach(mutableStateFlowA, new n(this, null))) != null && (flowFlowOn = FlowKt.flowOn(flowOnEach, Dispatchers.getDefault())) != null) {
                    FlowKt.launchIn(flowFlowOn, coroutineScope);
                }
            }
            if (cVar.f23711e != null) {
                l0Var.f8503m.setTextColor(this.itemView.getContext().getResources().getColor(R.color.contact_phonenumber_color, null));
                nVar = mm.n.f17980a;
            } else {
                nVar = null;
            }
            if (nVar != null) {
                return;
            }
        }
        l0Var.f8504n.setImageDrawable(null);
    }

    @Override // u9.h
    public final void v(c cVar) {
        gi.k.m(cVar, "cardItem");
        this.f23766j.c(cVar);
    }

    @Override // u9.h
    public final void w(String str) {
        l0 l0Var = this.f23766j;
        l0Var.f8501k.setContrastWord(str);
        l0Var.f8503m.setContrastWord(str);
        l0Var.f8505o.setContrastWord(str);
    }

    public final void y(wh.b bVar, c cVar) {
        l0 l0Var = this.f23766j;
        if (bVar == null) {
            l0Var.f8497e.setVisibility(8);
            l0Var.f8499i.setVisibility(0);
            return;
        }
        l0Var.f8497e.setVisibility(0);
        l0Var.f8499i.setVisibility(8);
        FrameLayout frameLayout = l0Var.f8497e;
        if (bVar.getParent() == null) {
            frameLayout.removeAllViews();
            frameLayout.addView(bVar);
        } else if (bVar.getParent() != frameLayout) {
            ((ViewGroup) bVar.getParent()).removeView(bVar);
            frameLayout.removeAllViews();
            frameLayout.addView(bVar);
        }
        bVar.setTitleText(cVar.f23710d);
        bVar.setSubText(cVar.f23711e);
        bVar.setHighlightKeyword(cVar.f23716j);
    }
}
