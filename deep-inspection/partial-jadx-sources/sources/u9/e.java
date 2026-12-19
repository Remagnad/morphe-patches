package u9;

import android.graphics.drawable.Drawable;
import android.widget.ImageView;
import androidx.appcompat.widget.q0;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.performance.BinderChecker;
import java.util.concurrent.CancellationException;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes.dex */
public final class e extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f23737e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ h f23738h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ c f23739i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(h hVar, c cVar, Continuation continuation) {
        super(2, continuation);
        this.f23738h = hVar;
        this.f23739i = cVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        e eVar = new e(this.f23738h, this.f23739i, continuation);
        eVar.f23737e = obj;
        return eVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        e eVar = (e) create((Drawable) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        eVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Job job;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Drawable drawable = (Drawable) this.f23737e;
        c cVar = this.f23739i;
        String str = cVar.f23708b;
        int i6 = cVar.f23709c;
        h hVar = this.f23738h;
        ImageView imageViewR = hVar.r();
        StringBuilder sbU = android.support.v4.media.e.u("collectImageDrawable: ", str, " ", i6, " take=");
        sbU.append(drawable);
        sbU.append(BinderChecker.LINE_PREFIX);
        sbU.append(imageViewR);
        LogTagBuildersKt.debug(hVar, sbU.toString());
        hVar.f23749h.f1231i = hVar.r();
        q0 q0Var = hVar.f23749h;
        q0Var.f1230h = cVar.f23709c;
        q0Var.f1232j = drawable;
        ImageView imageViewR2 = hVar.r();
        if (imageViewR2 != null) {
            Boxing.boxBoolean(imageViewR2.post(hVar.f23749h));
        }
        if (drawable != null && (job = hVar.f23748e) != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        return mm.n.f17980a;
    }
}
