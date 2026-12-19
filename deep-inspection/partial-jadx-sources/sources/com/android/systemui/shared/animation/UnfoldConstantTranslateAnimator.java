package com.android.systemui.shared.animation;

import android.view.View;
import android.view.ViewGroup;
import cn.m;
import com.android.systemui.unfold.UnfoldTransitionProgressProvider;
import gi.k;
import java.lang.ref.WeakReference;
import java.util.List;
import java.util.Set;
import kotlin.jvm.internal.f;
import mm.n;
import nm.o;
import um.a;
import um.c;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class UnfoldConstantTranslateAnimator implements UnfoldTransitionProgressProvider.TransitionProgressListener {
    private final UnfoldTransitionProgressProvider progressProvider;
    private ViewGroup rootView;
    private float translationMax;
    private final Set<ViewIdToTranslate> viewsIdToTranslate;
    private List<ViewToTranslate> viewsToTranslate;

    public enum Direction {
        START(-1.0f),
        END(1.0f);

        private final float multiplier;

        Direction(float f10) {
            this.multiplier = f10;
        }

        public final float getMultiplier() {
            return this.multiplier;
        }
    }

    public static final class ViewToTranslate {
        private final Direction direction;
        private final e translateFunc;
        private final WeakReference<View> view;

        public ViewToTranslate(WeakReference<View> weakReference, Direction direction, e eVar) {
            k.m(weakReference, "view");
            k.m(direction, "direction");
            k.m(eVar, "translateFunc");
            this.view = weakReference;
            this.direction = direction;
            this.translateFunc = eVar;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ ViewToTranslate copy$default(ViewToTranslate viewToTranslate, WeakReference weakReference, Direction direction, e eVar, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                weakReference = viewToTranslate.view;
            }
            if ((i6 & 2) != 0) {
                direction = viewToTranslate.direction;
            }
            if ((i6 & 4) != 0) {
                eVar = viewToTranslate.translateFunc;
            }
            return viewToTranslate.copy(weakReference, direction, eVar);
        }

        public final WeakReference<View> component1() {
            return this.view;
        }

        public final Direction component2() {
            return this.direction;
        }

        public final e component3() {
            return this.translateFunc;
        }

        public final ViewToTranslate copy(WeakReference<View> weakReference, Direction direction, e eVar) {
            k.m(weakReference, "view");
            k.m(direction, "direction");
            k.m(eVar, "translateFunc");
            return new ViewToTranslate(weakReference, direction, eVar);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof ViewToTranslate)) {
                return false;
            }
            ViewToTranslate viewToTranslate = (ViewToTranslate) obj;
            return k.d(this.view, viewToTranslate.view) && this.direction == viewToTranslate.direction && k.d(this.translateFunc, viewToTranslate.translateFunc);
        }

        public final Direction getDirection() {
            return this.direction;
        }

        public final e getTranslateFunc() {
            return this.translateFunc;
        }

        public final WeakReference<View> getView() {
            return this.view;
        }

        public int hashCode() {
            return this.translateFunc.hashCode() + ((this.direction.hashCode() + (this.view.hashCode() * 31)) * 31);
        }

        public String toString() {
            return "ViewToTranslate(view=" + this.view + ", direction=" + this.direction + ", translateFunc=" + this.translateFunc + ")";
        }
    }

    /* JADX INFO: renamed from: com.android.systemui.shared.animation.UnfoldConstantTranslateAnimator$registerViewsForAnimation$1, reason: invalid class name */
    public static final class AnonymousClass1 extends kotlin.jvm.internal.k implements c {
        public static final AnonymousClass1 INSTANCE = new AnonymousClass1();

        public AnonymousClass1() {
            super(1);
        }

        @Override // um.c
        public final Boolean invoke(ViewIdToTranslate viewIdToTranslate) {
            k.m(viewIdToTranslate, "it");
            return (Boolean) viewIdToTranslate.getShouldBeAnimated().mo181invoke();
        }
    }

    /* JADX INFO: renamed from: com.android.systemui.shared.animation.UnfoldConstantTranslateAnimator$registerViewsForAnimation$2, reason: invalid class name */
    public static final class AnonymousClass2 extends kotlin.jvm.internal.k implements c {
        final /* synthetic */ ViewGroup $parent;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass2(ViewGroup viewGroup) {
            super(1);
            this.$parent = viewGroup;
        }

        @Override // um.c
        public final ViewToTranslate invoke(ViewIdToTranslate viewIdToTranslate) {
            k.m(viewIdToTranslate, "it");
            View viewFindViewById = this.$parent.findViewById(viewIdToTranslate.getViewId());
            if (viewFindViewById != null) {
                return new ViewToTranslate(new WeakReference(viewFindViewById), viewIdToTranslate.getDirection(), viewIdToTranslate.getTranslateFunc());
            }
            return null;
        }
    }

    public UnfoldConstantTranslateAnimator(Set<ViewIdToTranslate> set, UnfoldTransitionProgressProvider unfoldTransitionProgressProvider) {
        k.m(set, "viewsIdToTranslate");
        k.m(unfoldTransitionProgressProvider, "progressProvider");
        this.viewsIdToTranslate = set;
        this.progressProvider = unfoldTransitionProgressProvider;
        this.viewsToTranslate = o.f18313e;
    }

    private final void registerViewsForAnimation(ViewGroup viewGroup, Set<ViewIdToTranslate> set) {
        this.viewsToTranslate = m.H0(m.F0(m.z0(nm.m.C0(set), AnonymousClass1.INSTANCE), new AnonymousClass2(viewGroup)));
    }

    private final void translateViews(float f10) {
        float f11 = (f10 - 1.0f) * this.translationMax;
        ViewGroup viewGroup = this.rootView;
        if (viewGroup == null) {
            k.Z("rootView");
            throw null;
        }
        int i6 = viewGroup.getLayoutDirection() == 1 ? -1 : 1;
        for (ViewToTranslate viewToTranslate : this.viewsToTranslate) {
            WeakReference<View> weakReferenceComponent1 = viewToTranslate.component1();
            Direction directionComponent2 = viewToTranslate.component2();
            e eVarComponent3 = viewToTranslate.component3();
            View view = weakReferenceComponent1.get();
            if (view != null) {
                eVarComponent3.invoke(view, Float.valueOf(directionComponent2.getMultiplier() * f11 * i6));
            }
        }
    }

    public final void init(ViewGroup viewGroup, float f10) {
        k.m(viewGroup, "rootView");
        this.rootView = viewGroup;
        this.translationMax = f10;
        this.progressProvider.addCallback(this);
    }

    @Override // com.android.systemui.unfold.UnfoldTransitionProgressProvider.TransitionProgressListener
    public void onTransitionFinished() {
        translateViews(1.0f);
    }

    @Override // com.android.systemui.unfold.UnfoldTransitionProgressProvider.TransitionProgressListener
    public void onTransitionProgress(float f10) {
        translateViews(f10);
    }

    @Override // com.android.systemui.unfold.UnfoldTransitionProgressProvider.TransitionProgressListener
    public void onTransitionStarted() {
        ViewGroup viewGroup = this.rootView;
        if (viewGroup != null) {
            registerViewsForAnimation(viewGroup, this.viewsIdToTranslate);
        } else {
            k.Z("rootView");
            throw null;
        }
    }

    public static final class ViewIdToTranslate {
        private final Direction direction;
        private final a shouldBeAnimated;
        private final e translateFunc;
        private final int viewId;

        /* JADX INFO: renamed from: com.android.systemui.shared.animation.UnfoldConstantTranslateAnimator$ViewIdToTranslate$1, reason: invalid class name */
        public static final class AnonymousClass1 extends kotlin.jvm.internal.k implements a {
            public static final AnonymousClass1 INSTANCE = new AnonymousClass1();

            public AnonymousClass1() {
                super(0);
            }

            @Override // um.a
            /* JADX INFO: renamed from: invoke */
            public final Boolean mo181invoke() {
                return Boolean.TRUE;
            }
        }

        /* JADX INFO: renamed from: com.android.systemui.shared.animation.UnfoldConstantTranslateAnimator$ViewIdToTranslate$2, reason: invalid class name */
        public static final class AnonymousClass2 extends kotlin.jvm.internal.k implements e {
            public static final AnonymousClass2 INSTANCE = new AnonymousClass2();

            public AnonymousClass2() {
                super(2);
            }

            @Override // um.e
            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                invoke((View) obj, ((Number) obj2).floatValue());
                return n.f17980a;
            }

            public final void invoke(View view, float f10) {
                k.m(view, "view");
                view.setTranslationX(f10);
            }
        }

        public ViewIdToTranslate(int i6, Direction direction, a aVar, e eVar) {
            k.m(direction, "direction");
            k.m(aVar, "shouldBeAnimated");
            k.m(eVar, "translateFunc");
            this.viewId = i6;
            this.direction = direction;
            this.shouldBeAnimated = aVar;
            this.translateFunc = eVar;
        }

        public static /* synthetic */ ViewIdToTranslate copy$default(ViewIdToTranslate viewIdToTranslate, int i6, Direction direction, a aVar, e eVar, int i10, Object obj) {
            if ((i10 & 1) != 0) {
                i6 = viewIdToTranslate.viewId;
            }
            if ((i10 & 2) != 0) {
                direction = viewIdToTranslate.direction;
            }
            if ((i10 & 4) != 0) {
                aVar = viewIdToTranslate.shouldBeAnimated;
            }
            if ((i10 & 8) != 0) {
                eVar = viewIdToTranslate.translateFunc;
            }
            return viewIdToTranslate.copy(i6, direction, aVar, eVar);
        }

        public final int component1() {
            return this.viewId;
        }

        public final Direction component2() {
            return this.direction;
        }

        public final a component3() {
            return this.shouldBeAnimated;
        }

        public final e component4() {
            return this.translateFunc;
        }

        public final ViewIdToTranslate copy(int i6, Direction direction, a aVar, e eVar) {
            k.m(direction, "direction");
            k.m(aVar, "shouldBeAnimated");
            k.m(eVar, "translateFunc");
            return new ViewIdToTranslate(i6, direction, aVar, eVar);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof ViewIdToTranslate)) {
                return false;
            }
            ViewIdToTranslate viewIdToTranslate = (ViewIdToTranslate) obj;
            return this.viewId == viewIdToTranslate.viewId && this.direction == viewIdToTranslate.direction && k.d(this.shouldBeAnimated, viewIdToTranslate.shouldBeAnimated) && k.d(this.translateFunc, viewIdToTranslate.translateFunc);
        }

        public final Direction getDirection() {
            return this.direction;
        }

        public final a getShouldBeAnimated() {
            return this.shouldBeAnimated;
        }

        public final e getTranslateFunc() {
            return this.translateFunc;
        }

        public final int getViewId() {
            return this.viewId;
        }

        public int hashCode() {
            return this.translateFunc.hashCode() + ((this.shouldBeAnimated.hashCode() + ((this.direction.hashCode() + (Integer.hashCode(this.viewId) * 31)) * 31)) * 31);
        }

        public String toString() {
            return "ViewIdToTranslate(viewId=" + this.viewId + ", direction=" + this.direction + ", shouldBeAnimated=" + this.shouldBeAnimated + ", translateFunc=" + this.translateFunc + ")";
        }

        public /* synthetic */ ViewIdToTranslate(int i6, Direction direction, a aVar, e eVar, int i10, f fVar) {
            this(i6, direction, (i10 & 4) != 0 ? AnonymousClass1.INSTANCE : aVar, (i10 & 8) != 0 ? AnonymousClass2.INSTANCE : eVar);
        }
    }
}
