package com.honeyspace.transition.delegate;

import android.graphics.RectF;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.transition.anim.RectFAnimation;
import gi.k;
import kotlin.jvm.internal.f;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class TopTasksDrawManager {
    public static final Companion Companion = new Companion(null);
    private static final mm.d INSTANCE$delegate = k.G(TopTasksDrawManager$Companion$INSTANCE$2.INSTANCE);
    private final RectFAnimation anim;
    private um.c currentUpdater;
    private final RectF rectf;
    private um.c updaterChangedListener;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public static /* synthetic */ void repeatOnUpdate$default(Companion companion, um.c cVar, um.c cVar2, int i6, Object obj) {
            if ((i6 & 2) != 0) {
                cVar2 = TopTasksDrawManager$Companion$repeatOnUpdate$1.INSTANCE;
            }
            companion.repeatOnUpdate(cVar, cVar2);
        }

        public final void animateToFinalPosition(RectF rectF) {
            k.m(rectF, SALoggingUtils.SA_POSITION);
            getINSTANCE().anim.animateToFinalPosition(rectF);
        }

        public final void animationSpeed(boolean z2) {
            getINSTANCE().anim.animationSpeed(z2);
        }

        public final void clear() {
            getINSTANCE().currentUpdater = TopTasksDrawManager$Companion$clear$1.INSTANCE;
            getINSTANCE().updaterChangedListener = TopTasksDrawManager$Companion$clear$2.INSTANCE;
            getINSTANCE().anim.skipToEnd();
        }

        public final TopTasksDrawManager getINSTANCE() {
            return (TopTasksDrawManager) TopTasksDrawManager.INSTANCE$delegate.getValue();
        }

        public final void repeatOnUpdate(um.c cVar, um.c cVar2) {
            k.m(cVar, "updater");
            k.m(cVar2, "onUpdaterChanged");
            getINSTANCE().repeatOnUpdate(cVar, cVar2);
        }

        public final void reset(RectF rectF) {
            k.m(rectF, SALoggingUtils.SA_POSITION);
            getINSTANCE().rectf.set(rectF);
        }

        public final void runOnceOnEnd(um.a aVar) {
            k.m(aVar, "endCallback");
            if (getINSTANCE().anim.isRunning()) {
                getINSTANCE().anim.addEndListener(new TopTasksDrawManager$Companion$runOnceOnEnd$1(aVar));
            } else {
                aVar.mo181invoke();
                getINSTANCE().anim.clearEndListener();
            }
        }

        public final void setPosition(RectF rectF) {
            k.m(rectF, SALoggingUtils.SA_POSITION);
            getINSTANCE().anim.animateToFinalPosition(rectF);
            getINSTANCE().anim.skipToEnd();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.transition.delegate.TopTasksDrawManager$repeatOnUpdate$1, reason: invalid class name */
    public static final class AnonymousClass1 extends kotlin.jvm.internal.k implements um.c {
        public static final AnonymousClass1 INSTANCE = new AnonymousClass1();

        public AnonymousClass1() {
            super(1);
        }

        public final void invoke(um.c cVar) {
            k.m(cVar, "it");
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke((um.c) obj);
            return n.f17980a;
        }
    }

    public /* synthetic */ TopTasksDrawManager(f fVar) {
        this();
    }

    private final void animateToFinalPosition(RectF rectF) {
        this.anim.animateToFinalPosition(rectF);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void repeatOnUpdate(um.c cVar, um.c cVar2) {
        if (!k.d(this.currentUpdater, cVar)) {
            this.updaterChangedListener.invoke(cVar);
            this.updaterChangedListener = cVar2;
        }
        this.currentUpdater = cVar;
    }

    public static /* synthetic */ void repeatOnUpdate$default(TopTasksDrawManager topTasksDrawManager, um.c cVar, um.c cVar2, int i6, Object obj) {
        if ((i6 & 2) != 0) {
            cVar2 = AnonymousClass1.INSTANCE;
        }
        topTasksDrawManager.repeatOnUpdate(cVar, cVar2);
    }

    private final void reset(RectF rectF) {
        this.rectf.set(rectF);
    }

    private final void setPosition(RectF rectF) {
        this.anim.animateToFinalPosition(rectF);
        this.anim.skipToEnd();
    }

    private TopTasksDrawManager() {
        this.currentUpdater = TopTasksDrawManager$currentUpdater$1.INSTANCE;
        this.updaterChangedListener = TopTasksDrawManager$updaterChangedListener$1.INSTANCE;
        RectF rectF = new RectF();
        this.rectf = rectF;
        RectFAnimation rectFAnimation = new RectFAnimation(rectF);
        rectFAnimation.addUpdateListener(new TopTasksDrawManager$anim$1$1(this));
        this.anim = rectFAnimation;
    }
}
