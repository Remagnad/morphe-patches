package hc;

import android.view.KeyEvent;
import android.view.View;
import com.honeyspace.sdk.transition.SearchableView;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class x extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13544e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ boolean f13545h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ h0 f13546i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ View f13547j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ d0 f13548k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ View f13549l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x(View view, View view2, d0 d0Var, h0 h0Var, Continuation continuation, boolean z2) {
        super(2, continuation);
        this.f13545h = z2;
        this.f13546i = h0Var;
        this.f13547j = view;
        this.f13548k = d0Var;
        this.f13549l = view2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        boolean z2 = this.f13545h;
        h0 h0Var = this.f13546i;
        return new x(this.f13547j, this.f13549l, this.f13548k, h0Var, continuation, z2);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((x) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object next;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13544e;
        KeyEvent.Callback callback = this.f13549l;
        View view = this.f13547j;
        h0 h0Var = this.f13546i;
        if (i6 == 0) {
            uh.a.l0(obj);
            if (this.f13545h) {
                HotseatViewModel hotseatViewModel = h0Var.f13301h;
                int itemId = ((SearchableView) view).getItemId();
                this.f13544e = 1;
                obj = hotseatViewModel.H(itemId, this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                Iterator it = h0Var.f13301h.P.iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                } while (!(((fc.i) next).b().getId() == ((SearchableView) view).getItemId()));
                fc.i iVar = (fc.i) next;
                if (iVar != null) {
                    h0Var.f13301h.u(((SearchableView) callback).getItemId(), uh.a.O(iVar.b()), true, false);
                    HotseatCellLayout hotseatCellLayout = h0Var.f13309p;
                    hotseatCellLayout.x(view);
                    HotseatCellLayout.w(hotseatCellLayout, null, 3);
                }
            }
            return mm.n.f17980a;
        }
        if (i6 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        uh.a.l0(obj);
        fc.i iVar2 = (fc.i) obj;
        if (iVar2 != null) {
            Boxing.boxInt(h0Var.f13301h.u(((SearchableView) callback).getItemId(), uh.a.O(iVar2.b()), true, false));
        }
        this.f13548k.b(view);
        return mm.n.f17980a;
    }
}
