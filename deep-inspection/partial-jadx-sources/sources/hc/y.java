package hc;

import android.view.View;
import com.honeyspace.sdk.transition.SearchableView;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class y extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public h0 f13562e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public View f13563h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public d0 f13564i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public fc.i f13565j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f13566k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ h0 f13567l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ View f13568m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ boolean f13569n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ View f13570o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final /* synthetic */ d0 f13571p;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y(View view, View view2, d0 d0Var, h0 h0Var, Continuation continuation, boolean z2) {
        super(2, continuation);
        this.f13567l = h0Var;
        this.f13568m = view;
        this.f13569n = z2;
        this.f13570o = view2;
        this.f13571p = d0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        h0 h0Var = this.f13567l;
        return new y(this.f13568m, this.f13570o, this.f13571p, h0Var, continuation, this.f13569n);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((y) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object obj2;
        Object next;
        fc.i iVar;
        d0 d0Var;
        View view;
        h0 h0Var;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13566k;
        if (i6 == 0) {
            uh.a.l0(obj);
            h0 h0Var2 = this.f13567l;
            Iterator it = h0Var2.f13301h.P.iterator();
            do {
                obj2 = null;
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!(((fc.i) next).b().getId() == ((SearchableView) this.f13568m).getItemId()));
            fc.i iVar2 = (fc.i) next;
            if (iVar2 != null) {
                HotseatViewModel hotseatViewModel = h0Var2.f13301h;
                boolean z2 = this.f13569n;
                View view2 = this.f13570o;
                if (z2) {
                    int itemId = ((SearchableView) view2).getItemId();
                    this.f13562e = h0Var2;
                    this.f13563h = view2;
                    d0 d0Var2 = this.f13571p;
                    this.f13564i = d0Var2;
                    this.f13565j = iVar2;
                    this.f13566k = 1;
                    Object objH = hotseatViewModel.H(itemId, this);
                    if (objH == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    iVar = iVar2;
                    d0Var = d0Var2;
                    view = view2;
                    obj = objH;
                    h0Var = h0Var2;
                } else {
                    for (Object obj3 : hotseatViewModel.P) {
                        if (((fc.i) obj3).b().getId() == ((SearchableView) view2).getItemId()) {
                            obj2 = obj3;
                            break;
                        }
                    }
                    fc.i iVar3 = (fc.i) obj2;
                    if (iVar3 != null) {
                        hotseatViewModel.x(uh.a.P(iVar3.b(), iVar2.b()));
                    }
                }
            }
            return mm.n.f17980a;
        }
        if (i6 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        iVar = this.f13565j;
        d0 d0Var3 = this.f13564i;
        View view3 = this.f13563h;
        h0Var = this.f13562e;
        uh.a.l0(obj);
        d0Var = d0Var3;
        view = view3;
        fc.i iVar4 = (fc.i) obj;
        if (iVar4 != null) {
            h0Var.f13301h.x(uh.a.P(iVar4.b(), iVar.b()));
        }
        d0Var.b(view);
        return mm.n.f17980a;
    }
}
