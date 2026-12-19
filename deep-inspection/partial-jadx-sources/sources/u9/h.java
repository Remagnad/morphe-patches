package u9;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.widget.ImageView;
import androidx.appcompat.widget.q0;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.ViewKt;
import androidx.recyclerview.widget.t2;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.WeakHashMap;
import java.util.concurrent.CancellationException;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.StateFlow;
import y0.n0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public abstract class h extends t2 implements LogTag {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final /* synthetic */ int f23747i = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Job f23748e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final q0 f23749h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(ViewDataBinding viewDataBinding) {
        super(viewDataBinding.getRoot());
        gi.k.m(viewDataBinding, "binding");
        this.f23749h = new q0(this);
    }

    public abstract ViewDataBinding q();

    public abstract ImageView r();

    public void s() {
    }

    public void t(c cVar, CoroutineScope coroutineScope) {
        Flow flowDrop;
        Flow flowOnEach;
        Flow flowFlowOn;
        gi.k.m(cVar, "cardItem");
        ImageView imageViewR = r();
        if (imageViewR != null) {
            imageViewR.removeCallbacks(this.f23749h);
        }
        ImageView imageViewR2 = r();
        int i6 = cVar.f23709c;
        if (imageViewR2 != null) {
            imageViewR2.setTag(Integer.valueOf(i6));
        }
        Context context = this.itemView.getContext();
        gi.k.l(context, "itemView.context");
        StateFlow stateFlowE = cVar.e(context);
        Job jobLaunchIn = null;
        Drawable drawable = stateFlowE != null ? (Drawable) stateFlowE.getValue() : null;
        int i10 = q().getRoot().getRootView().getContext().getResources().getConfiguration().uiMode;
        StringBuilder sb2 = new StringBuilder("onBind: ");
        String str = cVar.f23708b;
        com.honeyspace.ui.common.parser.a.x(sb2, str, " ", i6, " ");
        sb2.append(drawable);
        sb2.append(" ");
        sb2.append(i10);
        LogTagBuildersKt.debug(this, sb2.toString());
        ViewDataBinding viewDataBindingQ = q();
        v(cVar);
        ImageView imageViewR3 = r();
        if (imageViewR3 != null) {
            imageViewR3.setImageDrawable(drawable);
        }
        View view = this.itemView;
        gi.k.l(view, "itemView");
        WeakHashMap weakHashMap = y0.f25901a;
        if (n0.b(view)) {
            View view2 = this.itemView;
            gi.k.l(view2, "itemView");
            viewDataBindingQ.setLifecycleOwner(ViewKt.findViewTreeLifecycleOwner(view2));
            ImageView imageViewR4 = r();
            if (imageViewR4 != null) {
                imageViewR4.setImageDrawable(drawable);
            }
        } else {
            view.addOnAttachStateChangeListener(new f(view, viewDataBindingQ, this, drawable));
        }
        View view3 = this.itemView;
        gi.k.l(view3, "itemView");
        int i11 = 0;
        if (n0.b(view3)) {
            view3.addOnAttachStateChangeListener(new g(view3, this, i11));
        } else {
            ImageView imageViewR5 = r();
            if (imageViewR5 != null) {
                imageViewR5.setImageDrawable(null);
            }
            s();
        }
        int i12 = 1;
        um.e eVar = cVar.f23728v;
        if (eVar != null) {
            q().getRoot().setOnClickListener(new androidx.picker.widget.o(this, cVar, i12, eVar));
        }
        String str2 = cVar.f23716j;
        if (str2 != null) {
            w(str2);
        }
        if (r() != null) {
            Job job = this.f23748e;
            if (job != null) {
                Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
            }
            int i13 = cVar.f23727u;
            if ((i13 == 2) || drawable == null) {
                ImageView imageViewR6 = r();
                StringBuilder sbU = android.support.v4.media.e.u("onBind: loadIcon ", str, " ", i6, " ");
                sbU.append(imageViewR6);
                LogTagBuildersKt.debug(this, sbU.toString());
                if ((i13 == 2) && drawable != null) {
                    i11 = 1;
                }
                Context context2 = this.itemView.getContext();
                gi.k.l(context2, "itemView.context");
                StateFlow stateFlowE2 = cVar.e(context2);
                if (stateFlowE2 != null && (flowDrop = FlowKt.drop(stateFlowE2, i11)) != null && (flowOnEach = FlowKt.onEach(flowDrop, new e(this, cVar, null))) != null && (flowFlowOn = FlowKt.flowOn(flowOnEach, Dispatchers.getDefault())) != null) {
                    jobLaunchIn = FlowKt.launchIn(flowFlowOn, coroutineScope);
                }
                this.f23748e = jobLaunchIn;
            }
        }
        u(cVar, coroutineScope);
        q().executePendingBindings();
    }

    public void u(c cVar, CoroutineScope coroutineScope) {
        gi.k.m(cVar, "cardItem");
    }

    public abstract void v(c cVar);

    public abstract void w(String str);

    public void x(s9.b bVar) {
    }
}
