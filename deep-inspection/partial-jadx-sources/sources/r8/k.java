package r8;

import android.animation.Animator;
import android.content.Context;
import android.view.View;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.common.utils.BroadcastDispatcher;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.AppTransitionListener;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.transition.ContentsAnimation;
import eb.i1;
import eb.t2;
import eb.u1;
import eb.w0;
import eb.w2;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import kotlin.jvm.internal.v;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class k implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f21360e = 1;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ boolean f21361h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f21362i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f21363j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Object f21364k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ Object f21365l;

    public k(i1 i1Var, boolean z2, w2 w2Var, AccessibilityUtils accessibilityUtils, Context context) {
        this.f21362i = i1Var;
        this.f21361h = z2;
        this.f21363j = w2Var;
        this.f21364k = accessibilityUtils;
        this.f21365l = context;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        switch (this.f21360e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        View container;
        int i6 = this.f21360e;
        boolean z2 = this.f21361h;
        Object obj = this.f21364k;
        Object obj2 = this.f21363j;
        Object obj3 = this.f21365l;
        Object obj4 = this.f21362i;
        switch (i6) {
            case 0:
                gi.k.m(animator, "animator");
                v vVar = (v) obj4;
                if (!vVar.f16615e) {
                    ((HoneyScreen) obj2).playContentAnimator((ContentsAnimation.Type) obj, 0.0f, true, z2);
                    Collection collectionValues = ((n) obj3).f21371h.values();
                    gi.k.l(collectionValues, "screenMap.values");
                    ArrayList arrayList = new ArrayList();
                    for (Object obj5 : collectionValues) {
                        if (obj5 instanceof AppTransitionListener) {
                            arrayList.add(obj5);
                        }
                    }
                    Iterator it = arrayList.iterator();
                    while (it.hasNext()) {
                        ((AppTransitionListener) it.next()).onTransitionAnimEnd();
                    }
                }
                LogTagBuildersKt.info((n) obj3, "transitionAnimator is ended, onCancel: " + vVar.f16615e);
                return;
            default:
                gi.k.m(animator, "animator");
                ((i1) obj4).b();
                if (!z2) {
                    w2 w2Var = (w2) obj2;
                    w2Var.b((Context) obj3, (AccessibilityUtils) obj, false);
                    w0 w0Var = w2Var.f9619n;
                    if (w0Var != null) {
                        w0Var.dismiss();
                        return;
                    }
                    return;
                }
                w2 w2Var2 = (w2) obj2;
                AccessibilityUtils accessibilityUtils = (AccessibilityUtils) obj;
                Context context = (Context) obj3;
                w2Var2.b(context, accessibilityUtils, true);
                u1 u1Var = w2Var2.f9613h;
                CoroutineScope viewScope = (u1Var == null || (container = u1Var.getContainer()) == null) ? null : ViewExtensionKt.getViewScope(container);
                if (viewScope != null) {
                    BroadcastDispatcher broadcastDispatcher = w2Var2.broadcastDispatcher;
                    if (broadcastDispatcher != null) {
                        FlowKt.launchIn(FlowKt.onEach(broadcastDispatcher.invoke("android.intent.action.CLOSE_SYSTEM_DIALOGS", "com.samsung.app.honeyspace.edge.EDGE_OPENED"), new t2(w2Var2, context, accessibilityUtils, null)), viewScope);
                        return;
                    } else {
                        gi.k.Z("broadcastDispatcher");
                        throw null;
                    }
                }
                return;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationRepeat(Animator animator) {
        switch (this.f21360e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        switch (this.f21360e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    public k(v vVar, HoneyScreen honeyScreen, ContentsAnimation.Type type, boolean z2, n nVar) {
        this.f21362i = vVar;
        this.f21363j = honeyScreen;
        this.f21364k = type;
        this.f21361h = z2;
        this.f21365l = nVar;
    }
}
