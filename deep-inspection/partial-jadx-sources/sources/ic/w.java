package ic;

import android.view.MotionEvent;
import android.view.View;
import androidx.appcompat.widget.b3;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import java.util.concurrent.CancellationException;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes2.dex */
public final class w implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f14290e;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Job f14293j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public View f14294k;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f14296m;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public float f14291h = -1.0f;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public float f14292i = -1.0f;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f14295l = 1;

    public w(int i6) {
        this.f14290e = i6;
    }

    public final boolean a(float f10, float f11) {
        int iHypot = (int) Math.hypot(this.f14291h - f10, this.f14292i - f11);
        StringBuilder sbF = b3.f("checkThreshold - distance: ", iHypot, " threadshold: ");
        int i6 = this.f14290e;
        sbF.append(i6);
        LogTagBuildersKt.info(this, sbF.toString());
        return this.f14295l == 2 && iHypot > i6;
    }

    public final void b() {
        Job job = this.f14293j;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.f14293j = null;
        this.f14294k = null;
        this.f14296m = false;
        this.f14295l = 1;
    }

    public final void c(View view, MotionEvent motionEvent) {
        gi.k.m(view, "view");
        gi.k.m(motionEvent, "event");
        this.f14294k = view;
        motionEvent.getX();
        motionEvent.getY();
        this.f14291h = motionEvent.getRawX();
        this.f14292i = motionEvent.getRawY();
        this.f14295l = 2;
    }

    public final void d(p8.t tVar) {
        CoroutineScope viewScope;
        View view = this.f14294k;
        Job jobLaunch$default = null;
        if (view != null && (viewScope = ViewExtensionKt.getViewScope(view)) != null) {
            jobLaunch$default = BuildersKt__Builders_commonKt.launch$default(viewScope, null, null, new v(tVar, null), 3, null);
        }
        this.f14293j = jobLaunch$default;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "DragActionControl";
    }
}
