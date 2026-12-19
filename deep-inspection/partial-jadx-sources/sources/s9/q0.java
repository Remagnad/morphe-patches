package s9;

import android.content.Context;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.search.ui.honeypot.presentation.content.ContentsViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes.dex */
public final class q0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f22260e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f22261h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ContentsViewModel f22262i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Context f22263j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q0(ContentsViewModel contentsViewModel, Context context, Continuation continuation) {
        super(2, continuation);
        this.f22262i = contentsViewModel;
        this.f22263j = context;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        q0 q0Var = new q0(this.f22262i, this.f22263j, continuation);
        q0Var.f22261h = obj;
        return q0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((q0) create((List) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) throws InterruptedException {
        Context context;
        List list;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f22260e;
        ContentsViewModel contentsViewModel = this.f22262i;
        if (i6 == 0) {
            uh.a.l0(obj);
            List list2 = (List) this.f22261h;
            LogTagBuildersKt.info(contentsViewModel, "observed " + contentsViewModel + " ");
            contentsViewModel.f6329n = nm.m.W0(list2);
            n0 n0Var = contentsViewModel.f6331p;
            if (n0Var != null) {
                context = n0Var.f22228a.getRoot().getContext();
                gi.k.l(context, "binding.root.context");
            } else {
                context = this.f22263j;
            }
            this.f22261h = list2;
            this.f22260e = 1;
            if (ContentsViewModel.a(context, contentsViewModel, list2, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            list = list2;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            list = (List) this.f22261h;
            uh.a.l0(obj);
        }
        if (!contentsViewModel.f6328m.isEmpty()) {
            ArrayList arrayList = contentsViewModel.f6328m;
            ArrayList arrayList2 = new ArrayList(cn.n.u0(arrayList, 10));
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                arrayList2.add(((t9.a) it.next()).f22877a);
            }
            ArrayList arrayListX0 = nm.m.X0(arrayList2);
            i0 i0Var = contentsViewModel.f6323h;
            i0Var.getClass();
            i0Var.f22186m = arrayListX0;
        }
        String str = list.isEmpty() ^ true ? ((c9.w0) list.get(0)).f4269b : "";
        boolean z2 = !gi.k.d(str, contentsViewModel.f6330o);
        contentsViewModel.f6330o = str;
        n0 n0Var2 = contentsViewModel.f6331p;
        if (n0Var2 != null) {
            n0Var2.a(nm.m.W0(contentsViewModel.f6328m), z2);
        }
        return mm.n.f17980a;
    }
}
