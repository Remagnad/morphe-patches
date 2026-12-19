package r8;

import android.animation.Animator;
import android.os.Trace;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.DeviceType;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyState;
import java.util.HashMap;
import java.util.Stack;

/* JADX INFO: loaded from: classes.dex */
public final class i implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ n f21353e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HoneyScreen.Name f21354h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ HoneyState f21355i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ HoneyScreen f21356j;

    public i(n nVar, HoneyScreen.Name name, HoneyState honeyState, HoneyScreen honeyScreen) {
        this.f21353e = nVar;
        this.f21354h = name;
        this.f21355i = honeyState;
        this.f21356j = honeyScreen;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        gi.k.m(animator, "animator");
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        gi.k.m(animator, "animator");
        StringBuilder sb2 = new StringBuilder("gotoScreenWithAnimation shouldOpen doOnEnd: ");
        HoneyScreen.Name name = this.f21354h;
        sb2.append(name);
        String string = sb2.toString();
        n nVar = this.f21353e;
        LogTagBuildersKt.info(nVar, string);
        HoneyScreen.Name name2 = HoneyScreen.Name.HOME;
        HoneyState honeyState = this.f21355i;
        if (name == name2 || name == HoneyScreen.Name.APPS) {
            nVar.setPreviousState(honeyState);
        }
        nVar.a(name, false);
        HashMap map = nVar.f21371h;
        HoneyScreen honeyScreen = this.f21356j;
        if (!gi.k.d(map.get(honeyScreen.getName()), honeyScreen)) {
            LogTagBuildersKt.warn(nVar, "changed honey screen ");
            nVar.f21383t = false;
            o oVar = nVar.f21374k;
            oVar.f21388c = null;
            oVar.f21389d = null;
            return;
        }
        Stack stack = nVar.f21372i;
        if ((!stack.isEmpty()) && !gi.k.d(nVar.f21374k.f21388c, stack.peek())) {
            nVar.c(name2 == honeyState.getScreenName());
        }
        if (honeyScreen.getName() == name2) {
            stack.clear();
        }
        stack.push(honeyScreen);
        if (DeviceType.Companion.getIS_DEBUG_DEVICE()) {
            Trace.endAsyncSection("[HS] OpenScreen::" + name, nVar.f21382s);
        }
        nVar.f21383t = false;
        honeyScreen.onShown();
        o oVar2 = nVar.f21374k;
        oVar2.f21388c = null;
        oVar2.f21389d = null;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationRepeat(Animator animator) {
        gi.k.m(animator, "animator");
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        gi.k.m(animator, "animator");
    }
}
