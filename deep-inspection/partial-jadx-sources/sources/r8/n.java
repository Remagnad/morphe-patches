package r8;

import android.animation.AnimatorSet;
import android.animation.ValueAnimator;
import android.os.Trace;
import android.view.animation.LinearInterpolator;
import com.android.systemui.flags.FlagManager;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.performance.JankWrapper;
import com.honeyspace.common.utils.DeviceType;
import com.honeyspace.common.utils.ExtensionFloat;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.BackgroundManager;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.OpenFolderMode;
import com.honeyspace.sdk.SearchableMode;
import com.honeyspace.sdk.transition.CloseTarget;
import com.honeyspace.sdk.transition.ContentsAnimation;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Stack;
import javax.inject.Inject;
import javax.inject.Provider;
import kotlin.jvm.internal.v;
import m6.s;

/* JADX INFO: loaded from: classes.dex */
public final class n implements HoneyScreenManager, LogTag {

    @Inject
    public BackgroundManager backgroundManager;

    @Inject
    public HoneySharedData honeySharedData;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f21376m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public AnimatorSet f21377n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f21378o;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f21380q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public um.a f21381r;

    @Inject
    public HoneySpaceInfo spaceInfo;

    @Inject
    public Provider<HoneySystemController> systemCotrollerProvider;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f21383t;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f21370e = "HoneyScreenManagerImpl";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HashMap f21371h = new HashMap();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Stack f21372i = new Stack();

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final LinearInterpolator f21373j = new LinearInterpolator();

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public o f21374k = new o(true, true, null, null);

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ArrayList f21375l = new ArrayList();

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public HoneyState f21379p = HomeScreen.Normal.INSTANCE;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final int f21382s = hashCode();

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final a f21384u = new a(0);

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final a f21385v = new a(1);

    @Inject
    public n() {
    }

    public final void a(HoneyScreen.Name name, boolean z2) {
        int i6 = d.f21341a[name.ordinal()];
        if (i6 == 1) {
            JankWrapper jankWrapper = JankWrapper.INSTANCE;
            if (jankWrapper.getCurrentCuj() == JankWrapper.CUJ.CLOSE_ALL_APPS_SWIPE || jankWrapper.getCurrentCuj() == JankWrapper.CUJ.CLOSE_ALL_APPS_TO_HOME) {
                if (z2) {
                    jankWrapper.cancel(jankWrapper.getCurrentCuj());
                    return;
                } else {
                    jankWrapper.end(jankWrapper.getCurrentCuj());
                    return;
                }
            }
            return;
        }
        if (i6 != 2) {
            LogTagBuildersKt.info(this, "clearScreenCujState not supported screen = " + name);
        } else if (z2) {
            JankWrapper.INSTANCE.cancel(JankWrapper.CUJ.OPEN_ALL_APPS);
        } else {
            JankWrapper.INSTANCE.end(JankWrapper.CUJ.OPEN_ALL_APPS);
        }
    }

    public final BackgroundManager b() {
        BackgroundManager backgroundManager = this.backgroundManager;
        if (backgroundManager != null) {
            return backgroundManager;
        }
        gi.k.Z("backgroundManager");
        throw null;
    }

    public final void c(boolean z2) {
        HoneyScreen honeyScreen;
        Stack stack = this.f21372i;
        Object objPeek = stack.peek();
        HashMap map = this.f21371h;
        if (gi.k.d(objPeek, map.get(HoneyScreen.Name.HOME))) {
            honeyScreen = (HoneyScreen) stack.peek();
        } else if (z2) {
            do {
                honeyScreen = (HoneyScreen) stack.pop();
                if (!(!stack.isEmpty())) {
                    break;
                }
            } while (!gi.k.d(stack.peek(), map.get(HoneyScreen.Name.HOME)));
        } else {
            honeyScreen = (HoneyScreen) stack.pop();
        }
        if (honeyScreen != null) {
            LogTagBuildersKt.info(this, "Hide " + honeyScreen.getName());
            Provider<HoneySystemController> provider = this.systemCotrollerProvider;
            if (provider == null) {
                gi.k.Z("systemCotrollerProvider");
                throw null;
            }
            provider.get().finishRunningTransition(HoneySystemController.RunningTransition.CONTENT);
            honeyScreen.hide();
        }
    }

    @Override // com.honeyspace.sdk.HoneyScreenManager
    public final void clearAppTransition() {
        LogTagBuildersKt.info(this, "clear AppTransition");
        AnimatorSet animatorSet = this.f21377n;
        if (animatorSet != null) {
            animatorSet.cancel();
        }
        this.f21377n = null;
    }

    @Override // com.honeyspace.sdk.HoneyScreenManager
    public final CloseTarget.Value findCloseAnimationTarget(CloseTarget.Key key) {
        gi.k.m(key, "key");
        if (getScreenStackIsEmpty()) {
            return null;
        }
        Object objPeek = this.f21372i.peek();
        gi.k.k(objPeek, "null cannot be cast to non-null type com.honeyspace.sdk.Honey");
        return CloseTarget.DefaultImpls.findCloseTarget$default((Honey) objPeek, key, false, 2, null);
    }

    @Override // com.honeyspace.sdk.HoneyScreenManager
    public final HoneyScreen.Name getCurrentHoneyScreen() {
        HoneyScreen.Name name;
        Stack stack = this.f21372i;
        if (!(!stack.isEmpty())) {
            return HoneyScreen.Name.HOME;
        }
        HoneyScreen honeyScreen = (HoneyScreen) stack.peek();
        return (honeyScreen == null || (name = honeyScreen.getName()) == null) ? HoneyScreen.Name.HOME : name;
    }

    @Override // com.honeyspace.sdk.HoneyScreenManager
    public final HoneyState getPreviousState() {
        HoneySpaceInfo honeySpaceInfo = this.spaceInfo;
        if (honeySpaceInfo != null) {
            return honeySpaceInfo.isHomeOnlySpace() ? HomeScreen.Normal.INSTANCE : this.f21379p;
        }
        gi.k.Z("spaceInfo");
        throw null;
    }

    @Override // com.honeyspace.sdk.HoneyScreenManager
    public final HoneyScreen getScreen(HoneyScreen.Name name) {
        gi.k.m(name, FlagManager.EXTRA_NAME);
        return (HoneyScreen) this.f21371h.get(name);
    }

    @Override // com.honeyspace.sdk.HoneyScreenManager
    public final boolean getScreenStackIsEmpty() {
        return this.f21372i.isEmpty();
    }

    @Override // com.honeyspace.sdk.HoneyScreenManager
    public final boolean getSettingsValue() {
        return this.f21380q;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f21370e;
    }

    @Override // com.honeyspace.sdk.HoneyScreenManager
    public final boolean getWillGoToWidgetList() {
        return this.f21378o;
    }

    @Override // com.honeyspace.sdk.HoneyScreenManager
    public final void gotoScreen(HoneyState honeyState) {
        gi.k.m(honeyState, "honeyState");
        if (getScreenStackIsEmpty()) {
            return;
        }
        if (gi.k.d(honeyState, HomeScreen.WidgetList.INSTANCE)) {
            this.f21378o = false;
        }
        HashMap map = this.f21371h;
        HoneyScreen honeyScreen = (HoneyScreen) map.get(honeyState.getScreenName());
        if (honeyScreen != null) {
            if (this.f21375l.contains(honeyScreen)) {
                LogTagBuildersKt.info(this, "ignore gotoScreen by animating HoneyState=" + honeyState);
                return;
            }
            LogTagBuildersKt.debug(this, "gotoScreen honeyState=" + honeyState);
            Stack stack = this.f21372i;
            if (gi.k.d(stack.peek(), honeyScreen)) {
                HoneyScreen honeyScreen2 = (HoneyScreen) stack.peek();
                gi.k.l(honeyScreen2, "gotoScreen$lambda$3$lambda$2");
                HoneyScreen.DefaultImpls.changeState$default(honeyScreen2, honeyState, false, 0.0f, false, new e(this, honeyScreen2), 12, null);
                return;
            }
            HoneyScreen.Name name = HoneyScreen.Name.HOME;
            c(name == honeyState.getScreenName());
            HoneyScreen honeyScreen3 = (HoneyScreen) map.get(honeyState.getScreenName());
            if (honeyScreen3 != null) {
                LogTagBuildersKt.info(this, "show " + honeyScreen3.getName());
                BackgroundManager.DefaultImpls.updateProperties$default(b(), honeyScreen3.getContextHash(), honeyState, false, false, 12, null);
                HoneyScreen.DefaultImpls.show$default(honeyScreen3, honeyState, false, new l(this, honeyScreen3), 2, null);
                honeyScreen3.preShown(true);
                if (honeyScreen3.getName() == name) {
                    stack.clear();
                }
                stack.push(honeyScreen3);
                honeyScreen3.onShown();
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v11, types: [android.animation.TimeInterpolator] */
    /* JADX WARN: Type inference failed for: r0v32, types: [r8.a] */
    /* JADX WARN: Type inference failed for: r0v33, types: [r8.a] */
    /* JADX WARN: Type inference failed for: r0v5, types: [android.view.animation.LinearInterpolator] */
    /* JADX WARN: Type inference failed for: r1v23 */
    /* JADX WARN: Type inference failed for: r1v24 */
    /* JADX WARN: Type inference failed for: r1v27 */
    /* JADX WARN: Type inference failed for: r1v28 */
    /* JADX WARN: Type inference failed for: r1v45 */
    /* JADX WARN: Type inference failed for: r1v47 */
    /* JADX WARN: Type inference failed for: r6v13 */
    /* JADX WARN: Type inference failed for: r6v14 */
    /* JADX WARN: Type inference failed for: r6v15 */
    /* JADX WARN: Type inference failed for: r6v7, types: [android.animation.Animator, android.animation.ValueAnimator] */
    @Override // com.honeyspace.sdk.HoneyScreenManager
    public final void gotoScreenWithAnimation(final HoneyState honeyState, float f10, boolean z2, boolean z3, boolean z9, boolean z10, final boolean z11, long j10, float f11) {
        Stack stack;
        HoneyScreen honeyScreen;
        ValueAnimator valueAnimator;
        float fComp;
        HoneyScreen.Name name;
        HoneyScreen honeyScreen2;
        ValueAnimator valueAnimator2;
        gi.k.m(honeyState, "honeyState");
        if (getScreenStackIsEmpty()) {
            LogTagBuildersKt.info(this, "gotoScreenWithAnimation : screen stack is empty");
            return;
        }
        StringBuilder sb2 = new StringBuilder("gotoScreenWithAnimation honeyState=");
        sb2.append(honeyState);
        sb2.append(" progress=");
        sb2.append(f10);
        sb2.append(" ongoing=");
        i4.e.v(sb2, z2, " forward=", z3, " cancelOpen=");
        i4.e.v(sb2, z9, " cancelOnging=", z10, " isPositiveDirection=");
        sb2.append(z11);
        sb2.append(" duration=");
        sb2.append(j10);
        LogTagBuildersKt.debug(this, sb2.toString());
        HomeScreen.WidgetList widgetList = HomeScreen.WidgetList.INSTANCE;
        if (gi.k.d(honeyState, widgetList)) {
            this.f21378o = false;
        }
        Stack stack2 = this.f21372i;
        HoneyScreen honeyScreen3 = (HoneyScreen) stack2.peek();
        if (!gi.k.d(honeyScreen3 != null ? honeyScreen3.getCurrentHoneyState() : null, honeyState)) {
            LogTagBuildersKt.info(this, "cancel transitionAnimator");
            AnimatorSet animatorSet = this.f21377n;
            if (animatorSet != null) {
                animatorSet.cancel();
            }
            this.f21377n = null;
        }
        HoneyScreen.Name screenName = honeyState.getScreenName();
        HashMap map = this.f21371h;
        if (z10 && gi.k.d(map.get(screenName), this.f21374k.f21388c) && (valueAnimator2 = this.f21374k.f21389d) != null) {
            valueAnimator2.cancel();
        }
        HoneyScreen honeyScreen4 = (HoneyScreen) stack2.peek();
        boolean z12 = true;
        if (honeyScreen4 != null) {
            if (gi.k.d(honeyScreen4, map.get(screenName))) {
                ValueAnimator valueAnimator3 = this.f21374k.f21389d;
                if (valueAnimator3 != null ? !valueAnimator3.isRunning() : true) {
                    honeyScreen4.changeState(honeyState, j10 != 0, f10, z9, new f(this, honeyScreen4));
                    HoneyState currentHoneyState = honeyScreen4.getCurrentHoneyState();
                    int contextHash = honeyScreen4.getContextHash();
                    if (gi.k.d(currentHoneyState, widgetList) && gi.k.d(honeyState, HomeScreen.Edit.INSTANCE)) {
                        b().forceUpdateLastProperty(contextHash, BackgroundManager.PropertyType.WALLPAPER_BLUR, b().getBlurFactor(honeyState));
                        return;
                    }
                    return;
                }
            } else {
                honeyScreen4.cancelState();
            }
        }
        HoneyScreen honeyScreen5 = (HoneyScreen) map.get(screenName);
        if (honeyScreen5 != null) {
            if (!z2) {
                if (f10 == 0.0f) {
                    LogTagBuildersKt.info(this, "wrong go to screen with " + honeyState);
                    return;
                }
            }
            if (this.f21383t) {
                stack = stack2;
                honeyScreen = honeyScreen5;
            } else {
                stack = stack2;
                honeyScreen = honeyScreen5;
                BackgroundManager.DefaultImpls.updateProperties$default(b(), honeyScreen5.getContextHash(), honeyState, false, false, 12, null);
                honeyScreen.onPlayStarted(honeyState, j10);
                ((HoneyScreen) stack.peek()).onPlayStarted(honeyState, j10);
                z12 = true;
                this.f21383t = true;
                LogTagBuildersKt.info(this, "start state transition: " + honeyScreen);
            }
            boolean z13 = z12;
            HoneyScreen.DefaultImpls.show$default(honeyScreen, honeyState, z2, null, 4, null);
            ?? r10 = this.f21373j;
            if (!z2) {
                int i6 = 0;
                o oVar = this.f21374k;
                HoneyScreen honeyScreen6 = oVar.f21388c;
                if (honeyScreen6 != null) {
                    LogTagBuildersKt.info(this, "Ignore gotoScreenWithAnimation!  animationScreen is " + honeyScreen6);
                    ValueAnimator valueAnimator4 = this.f21374k.f21389d;
                    if (valueAnimator4 != null) {
                        valueAnimator4.end();
                        return;
                    }
                    return;
                }
                ValueAnimator valueAnimator5 = oVar.f21389d;
                if (valueAnimator5 == null || valueAnimator5.isRunning() != z13) {
                    z13 = false;
                }
                if (z13 && (valueAnimator = this.f21374k.f21389d) != null) {
                    valueAnimator.cancel();
                }
                Object objPeek = stack.peek();
                gi.k.l(objPeek, "screenStack.peek()");
                HoneyScreen honeyScreen7 = honeyScreen;
                HoneyScreen.DefaultImpls.play$default((HoneyScreen) objPeek, honeyState, r10.getInterpolation(f10), z11, false, null, 24, null);
                HoneyScreen.DefaultImpls.play$default(honeyScreen7, honeyState, r10.getInterpolation(f10), z11, false, new g(this, honeyScreen7, i6), 8, null);
                return;
            }
            if (gi.k.d(honeyScreen, this.f21374k.f21388c)) {
                LogTagBuildersKt.info(this, "gotoScreenWithAnimation shouldOpen return");
                return;
            }
            boolean z14 = (z9 || !z3) ? false : z13 ? 1 : 0;
            if ((f11 == -1.0f ? z13 ? 1 : 0 : 0) == 0) {
                r10 = Math.abs(f11) > 10.0f ? this.f21385v : this.f21384u;
            }
            ValueAnimator valueAnimator6 = this.f21374k.f21389d;
            if (((valueAnimator6 == null || valueAnimator6.isRunning() != z13) ? 0 : z13 ? 1 : 0) != 0) {
                o oVar2 = this.f21374k;
                oVar2.f21388c = honeyScreen;
                ValueAnimator valueAnimator7 = oVar2.f21389d;
                fComp = valueAnimator7 != null ? ExtensionFloat.INSTANCE.comp(valueAnimator7.getAnimatedFraction()) : 0.0f;
            } else {
                fComp = f10;
            }
            ValueAnimator valueAnimator8 = this.f21374k.f21389d;
            if (valueAnimator8 != null) {
                valueAnimator8.cancel();
            }
            float[] fArr = new float[2];
            if (!z14) {
                fComp = ExtensionFloat.INSTANCE.comp(fComp);
            }
            int i10 = 0;
            fArr[0] = fComp;
            fArr[z13 ? 1 : 0] = 1.0f;
            final ?? OfFloat = ValueAnimator.ofFloat(fArr);
            OfFloat.setDuration(j10);
            OfFloat.setInterpolator(r10);
            final boolean z15 = z14;
            final HoneyScreen honeyScreen8 = honeyScreen;
            OfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: r8.b
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator9) {
                    boolean z16 = z15;
                    boolean z17 = z11;
                    n nVar = this;
                    gi.k.m(nVar, "this$0");
                    HoneyState honeyState2 = honeyState;
                    gi.k.m(honeyState2, "$honeyState");
                    HoneyScreen honeyScreen9 = honeyScreen8;
                    gi.k.m(honeyScreen9, "$screen");
                    Object animatedValue = OfFloat.getAnimatedValue();
                    gi.k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
                    float fFloatValue = ((Float) animatedValue).floatValue();
                    Object objPeek2 = nVar.f21372i.peek();
                    gi.k.l(objPeek2, "screenStack.peek()");
                    HoneyScreen.DefaultImpls.play$default((HoneyScreen) objPeek2, honeyState2, z16 ? fFloatValue : ExtensionFloat.INSTANCE.comp(fFloatValue), z17, false, null, 24, null);
                    honeyScreen9.play(honeyState2, fFloatValue, z17, z16, new g(nVar, honeyScreen9, 1));
                }
            });
            if (z14) {
                name = screenName;
                OfFloat.addListener(new i(this, name, honeyState, honeyScreen));
                OfFloat.addListener(new h(this, name, i10, honeyScreen));
                if (!gi.k.d(stack.peek(), honeyScreen) && (honeyScreen2 = (HoneyScreen) stack.peek()) != null) {
                    honeyScreen2.preHide();
                }
                honeyScreen.preShown(z11);
                LogTagBuildersKt.info(this, "show " + name);
            } else {
                name = screenName;
                OfFloat.addListener(new j(i10, this, name));
                honeyScreen.hide();
                LogTagBuildersKt.info(this, "hide " + name);
            }
            o oVar3 = new o(!z9, z11, z14 ? honeyScreen : (HoneyScreen) stack.peek(), OfFloat);
            this.f21374k = oVar3;
            ValueAnimator valueAnimator9 = oVar3.f21389d;
            if (valueAnimator9 != null) {
                valueAnimator9.start();
            }
            if (DeviceType.Companion.getIS_DEBUG_DEVICE()) {
                Trace.beginAsyncSection("[HS] OpenScreen::" + name, this.f21382s);
            }
        }
    }

    @Override // com.honeyspace.sdk.HoneyScreenManager
    public final boolean isAddWidgetState() {
        if (getScreenStackIsEmpty()) {
            return false;
        }
        Stack stack = this.f21372i;
        return gi.k.d(((HoneyScreen) stack.peek()).getCurrentHoneyState(), HomeScreen.AddWidget.INSTANCE) || gi.k.d(((HoneyScreen) stack.peek()).getCurrentHoneyState(), HomeScreen.AddWidgetPopupFolder.INSTANCE) || gi.k.d(((HoneyScreen) stack.peek()).getCurrentHoneyState(), AppScreen.AddWidget.INSTANCE) || gi.k.d(((HoneyScreen) stack.peek()).getCurrentHoneyState(), AppScreen.AddWidgetPopupFolder.INSTANCE);
    }

    @Override // com.honeyspace.sdk.HoneyScreenManager
    public final boolean isAppTransitioning() {
        return this.f21377n != null;
    }

    @Override // com.honeyspace.sdk.HoneyScreenManager
    public final boolean isDexAppsPanelOpen() {
        return this.f21376m;
    }

    @Override // com.honeyspace.sdk.HoneyScreenManager
    public final boolean isEditHomescreen() {
        if (getScreenStackIsEmpty()) {
            return false;
        }
        return gi.k.d(((HoneyScreen) this.f21372i.peek()).getCurrentHoneyState(), HomeScreen.Edit.INSTANCE);
    }

    @Override // com.honeyspace.sdk.HoneyScreenManager
    public final boolean isFinalStateTo(HoneyState honeyState) {
        gi.k.m(honeyState, "state");
        Stack stack = this.f21372i;
        return (stack.isEmpty() ^ true) && gi.k.d(((HoneyScreen) stack.peek()).getCurrentChangeState(), honeyState);
    }

    @Override // com.honeyspace.sdk.HoneyScreenManager
    public final boolean isNormalHomescreen() {
        if (getScreenStackIsEmpty()) {
            return false;
        }
        return gi.k.d(((HoneyScreen) this.f21372i.peek()).getCurrentHoneyState(), HomeScreen.Normal.INSTANCE);
    }

    @Override // com.honeyspace.sdk.HoneyScreenManager
    public final boolean isOnGoingAnimationRunning() {
        ValueAnimator valueAnimator = this.f21374k.f21389d;
        return valueAnimator != null && valueAnimator.isRunning();
    }

    @Override // com.honeyspace.sdk.HoneyScreenManager
    public final boolean isOnStateTransition() {
        return this.f21383t;
    }

    @Override // com.honeyspace.sdk.HoneyScreenManager
    public final boolean isOpenFolderMode() {
        Stack stack = this.f21372i;
        if (!stack.isEmpty()) {
            HoneyScreen honeyScreen = (HoneyScreen) stack.peek();
            if ((honeyScreen != null ? honeyScreen.getCurrentChangeState() : null) instanceof OpenFolderMode) {
                return true;
            }
        }
        return false;
    }

    @Override // com.honeyspace.sdk.HoneyScreenManager
    public final boolean isSearchable() {
        if (getScreenStackIsEmpty()) {
            return false;
        }
        if (!this.f21378o) {
            return ((HoneyScreen) this.f21372i.peek()).getCurrentChangeState() instanceof SearchableMode;
        }
        this.f21378o = false;
        return false;
    }

    @Override // com.honeyspace.sdk.transition.ContentsAnimation
    public final void playContentAnimation(ContentsAnimation.Type type, ValueAnimator valueAnimator, boolean z2, AnimatorSet animatorSet) {
        gi.k.m(type, SALogging.Constants.Detail.KEY_TYPE);
        gi.k.m(valueAnimator, "animator");
        if (getScreenStackIsEmpty()) {
            return;
        }
        if (animatorSet != null) {
            animatorSet.addListener(new s(1, this));
        } else {
            animatorSet = null;
        }
        this.f21377n = animatorSet;
        HoneyScreen honeyScreen = (HoneyScreen) this.f21372i.peek();
        if (type == ContentsAnimation.Type.AppClose && z2) {
            LogTagBuildersKt.info(this, "Close floating task bar");
            um.a aVar = this.f21381r;
            if (aVar != null) {
                aVar.mo181invoke();
            }
        }
        v vVar = new v();
        valueAnimator.addUpdateListener(new c(honeyScreen, type, z2, 0));
        valueAnimator.addListener(new s(2, vVar));
        valueAnimator.addListener(new k(vVar, honeyScreen, type, z2, this));
    }

    @Override // com.honeyspace.sdk.transition.ContentsAnimation
    public final void playQuickSwitchAnimation(float f10, boolean z2) {
        if (getScreenStackIsEmpty()) {
            return;
        }
        Object objPeek = this.f21372i.peek();
        gi.k.l(objPeek, "screenStack.peek()");
        HoneyScreen.DefaultImpls.playContentAnimator$default((HoneyScreen) objPeek, ContentsAnimation.Type.QuickSwitch, f10, z2, false, 8, null);
    }

    @Override // com.honeyspace.sdk.HoneyScreenManager
    public final void registerScreen(HoneyScreen honeyScreen) {
        gi.k.m(honeyScreen, ParserConstants.ATTR_SCREEN);
        LogTagBuildersKt.info(this, "registerScreen " + honeyScreen.getName());
        HashMap map = this.f21371h;
        if (map.containsKey(honeyScreen.getName())) {
            LogTagBuildersKt.info(this, "registerScreen already registered!");
            return;
        }
        map.put(honeyScreen.getName(), honeyScreen);
        if (d.f21341a[honeyScreen.getName().ordinal()] == 1) {
            if (getScreenStackIsEmpty()) {
                BackgroundManager.DefaultImpls.checkAndUpdateBackgroundEffect$default(b(), null, honeyScreen.getContextHash(), HomeScreen.Normal.INSTANCE, true, 1, null);
            }
            this.f21372i.push(honeyScreen);
        }
    }

    /* JADX WARN: Code duplicated, block: B:18:0x0031  */
    @Override // com.honeyspace.sdk.HoneyScreenManager
    public final void resetState() {
        HoneyState honeyState;
        Stack stack = this.f21372i;
        if (!stack.isEmpty()) {
            HoneyScreen honeyScreen = (HoneyScreen) stack.peek();
            if ((honeyScreen != null ? honeyScreen.getName() : null) == HoneyScreen.Name.HOME) {
                honeyState = HomeScreen.Normal.INSTANCE;
            } else {
                HoneySpaceInfo honeySpaceInfo = this.spaceInfo;
                if (honeySpaceInfo == null) {
                    gi.k.Z("spaceInfo");
                    throw null;
                }
                if (honeySpaceInfo.isHomeOnlySpace()) {
                    honeyState = HomeScreen.Normal.INSTANCE;
                } else {
                    honeyState = AppScreen.Normal.INSTANCE;
                }
            }
            this.f21379p = honeyState;
        }
    }

    @Override // com.honeyspace.sdk.HoneyScreenManager
    public final void setCloseFloatingTaskbar(um.a aVar) {
        gi.k.m(aVar, "action");
        this.f21381r = aVar;
    }

    @Override // com.honeyspace.sdk.HoneyScreenManager
    public final void setDexAppsPanelOpen(boolean z2) {
        this.f21376m = z2;
    }

    @Override // com.honeyspace.sdk.transition.ContentsAnimation
    public final void setDimAndBlurAnimEnabled(boolean z2) {
    }

    @Override // com.honeyspace.sdk.HoneyScreenManager
    public final void setOnStateTransition(boolean z2) {
        this.f21383t = z2;
    }

    @Override // com.honeyspace.sdk.HoneyScreenManager
    public final void setPreviousState(HoneyState honeyState) {
        gi.k.m(honeyState, "honeyState");
        this.f21379p = honeyState;
    }

    @Override // com.honeyspace.sdk.HoneyScreenManager
    public final void setSettingsValue(boolean z2) {
        this.f21380q = z2;
    }

    @Override // com.honeyspace.sdk.HoneyScreenManager
    public final void setWillGoToWidgetList(boolean z2) {
        this.f21378o = z2;
    }

    @Override // com.honeyspace.sdk.HoneyScreenManager
    public final void unRegisterScreen(HoneyScreen honeyScreen) {
        ValueAnimator valueAnimator;
        gi.k.m(honeyScreen, ParserConstants.ATTR_SCREEN);
        LogTagBuildersKt.info(this, "unRegisterScreen " + honeyScreen.getName());
        if (gi.k.d(this.f21374k.f21388c, honeyScreen) && (valueAnimator = this.f21374k.f21389d) != null) {
            valueAnimator.cancel();
        }
        this.f21371h.remove(honeyScreen.getName());
        this.f21372i.remove(honeyScreen);
    }

    @Override // com.honeyspace.sdk.transition.ContentsAnimation
    public final void updateBackground(HoneyState honeyState, boolean z2) {
        gi.k.m(honeyState, "state");
        HoneyScreen honeyScreen = (HoneyScreen) this.f21371h.get(honeyState.getScreenName());
        if (honeyScreen != null) {
            LogTagBuildersKt.info(this, "updateBackground, state: " + honeyState);
            HoneyScreen.DefaultImpls.changeState$default(honeyScreen, honeyState, z2, 0.0f, false, new m(this, honeyScreen), 12, null);
        }
    }
}
