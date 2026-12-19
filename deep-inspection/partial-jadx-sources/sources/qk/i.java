package qk;

import android.view.View;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import android.view.animation.PathInterpolator;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f21006e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b f21007h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ n f21008i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(b bVar, n nVar, Continuation continuation) {
        super(2, continuation);
        this.f21007h = bVar;
        this.f21008i = nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        i iVar = new i(this.f21007h, this.f21008i, continuation);
        iVar.f21006e = obj;
        return iVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        i iVar = (i) create((List) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        iVar.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:25:0x0098  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        boolean z2;
        boolean z3;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        List<mm.f> list = (List) this.f21006e;
        b bVar = this.f21007h;
        bVar.getClass();
        gi.k.m(list, "list");
        boolean z9 = false;
        if (!list.isEmpty()) {
            int size = list.size();
            ArrayList arrayList = bVar.f20975x;
            if (size != arrayList.size()) {
                z9 = true;
                break;
            }
            for (mm.f fVar : list) {
                Iterator it = arrayList.iterator();
                while (true) {
                    if (!it.hasNext()) {
                        z2 = false;
                        break;
                    }
                    mm.f fVar2 = (mm.f) it.next();
                    if (((Number) fVar.f17967h).intValue() <= -1 || ((Number) fVar2.f17967h).intValue() <= -1 || ((Number) fVar.f17967h).intValue() != ((Number) fVar2.f17967h).intValue()) {
                        ComponentKey componentKey = (ComponentKey) fVar.f17966e;
                        if (gi.k.d(componentKey.getPackageName(), ((ComponentKey) fVar2.f17966e).getPackageName()) && componentKey.getUserId() == ((ComponentKey) fVar2.f17966e).getUserId()) {
                            z3 = true;
                        } else {
                            z3 = false;
                        }
                    } else {
                        z3 = true;
                    }
                    if (z3) {
                        z2 = true;
                        break;
                    }
                }
                if (!z2) {
                    z9 = true;
                    break;
                }
            }
        }
        if (z9) {
            n nVar = this.f21008i;
            Animation animationLoadAnimation = AnimationUtils.loadAnimation(nVar.getContext(), R.anim.from_recent_fade_out_anim);
            animationLoadAnimation.setInterpolator(new PathInterpolator(0.17f, 0.17f, 0.4f, 1.0f));
            animationLoadAnimation.setAnimationListener(new m(bVar, nVar, list));
            View rootView = nVar.getRootView();
            if (rootView != null) {
                rootView.startAnimation(animationLoadAnimation);
            }
        }
        return mm.n.f17980a;
    }
}
