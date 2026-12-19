package v1;

import android.view.animation.Animation;
import androidx.picker.features.observable.ObservableProperty;
import com.facebook.shimmer.ShimmerFrameLayout;
import java.util.concurrent.CancellationException;
import kotlinx.coroutines.DisposableHandle;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.android.HandlerContext;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class h implements DisposableHandle {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f24200e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f24201h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f24202i;

    public /* synthetic */ h(int i6, Object obj, Object obj2) {
        this.f24200e = i6;
        this.f24201h = obj;
        this.f24202i = obj2;
    }

    @Override // kotlinx.coroutines.DisposableHandle
    public final void dispose() {
        int i6 = this.f24200e;
        Object obj = this.f24202i;
        Object obj2 = this.f24201h;
        switch (i6) {
            case 0:
                j jVar = (j) obj;
                gi.k.m(jVar, "this$0");
                ((Animation) obj2).cancel();
                jVar.itemView.clearAnimation();
                break;
            case 1:
                ObservableProperty.m29bind$lambda0((ObservableProperty) obj2, (um.c) obj);
                break;
            case 2:
                ShimmerFrameLayout shimmerFrameLayout = (ShimmerFrameLayout) obj2;
                Job job = (Job) obj;
                gi.k.m(shimmerFrameLayout, "$shimmerLayout");
                gi.k.m(job, "$job");
                shimmerFrameLayout.setVisibility(8);
                shimmerFrameLayout.b();
                Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
                break;
            default:
                HandlerContext.m199invokeOnTimeout$lambda3((HandlerContext) obj2, (Runnable) obj);
                break;
        }
    }
}
