package com.android.systemui.animation;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.animation.ValueAnimator;
import android.util.IntProperty;
import android.util.Property;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.animation.Interpolator;
import androidx.fragment.app.y;
import com.honeyspace.gesture.presentation.TaskListContainer;
import gi.k;
import i4.e;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.Map;
import java.util.Set;
import kotlin.jvm.internal.f;
import nm.u;
import om.b;
import zn.a;

/* JADX INFO: loaded from: classes.dex */
public final class ViewHierarchyAnimator {
    public static final Companion Companion;
    private static final Interpolator DEFAULT_ADDITION_INTERPOLATOR;
    private static final long DEFAULT_DURATION = 500;
    private static final Interpolator DEFAULT_FADE_IN_INTERPOLATOR;
    private static final Interpolator DEFAULT_INTERPOLATOR;
    private static final Interpolator DEFAULT_REMOVAL_INTERPOLATOR;
    private static final Map<Bound, IntProperty<View>> PROPERTIES;

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class Bound {
        private final String label;
        private final int overrideTag;
        public static final Bound LEFT = new LEFT("LEFT", 0);
        public static final Bound TOP = new TOP("TOP", 1);
        public static final Bound RIGHT = new RIGHT("RIGHT", 2);
        public static final Bound BOTTOM = new BOTTOM("BOTTOM", 3);
        private static final /* synthetic */ Bound[] $VALUES = $values();

        public static final class BOTTOM extends Bound {
            public BOTTOM(String str, int i6) {
                super(str, i6, "bottom", R.id.tag_override_bottom, null);
            }

            @Override // com.android.systemui.animation.ViewHierarchyAnimator.Bound
            public int getValue(View view) {
                k.m(view, "view");
                return view.getBottom();
            }

            @Override // com.android.systemui.animation.ViewHierarchyAnimator.Bound
            public void setValue(View view, int i6) {
                k.m(view, "view");
                view.setBottom(i6);
            }
        }

        public static final class LEFT extends Bound {
            public LEFT(String str, int i6) {
                super(str, i6, "left", R.id.tag_override_left, null);
            }

            @Override // com.android.systemui.animation.ViewHierarchyAnimator.Bound
            public int getValue(View view) {
                k.m(view, "view");
                return view.getLeft();
            }

            @Override // com.android.systemui.animation.ViewHierarchyAnimator.Bound
            public void setValue(View view, int i6) {
                k.m(view, "view");
                view.setLeft(i6);
            }
        }

        public static final class RIGHT extends Bound {
            public RIGHT(String str, int i6) {
                super(str, i6, "right", R.id.tag_override_right, null);
            }

            @Override // com.android.systemui.animation.ViewHierarchyAnimator.Bound
            public int getValue(View view) {
                k.m(view, "view");
                return view.getRight();
            }

            @Override // com.android.systemui.animation.ViewHierarchyAnimator.Bound
            public void setValue(View view, int i6) {
                k.m(view, "view");
                view.setRight(i6);
            }
        }

        public static final class TOP extends Bound {
            public TOP(String str, int i6) {
                super(str, i6, "top", R.id.tag_override_top, null);
            }

            @Override // com.android.systemui.animation.ViewHierarchyAnimator.Bound
            public int getValue(View view) {
                k.m(view, "view");
                return view.getTop();
            }

            @Override // com.android.systemui.animation.ViewHierarchyAnimator.Bound
            public void setValue(View view, int i6) {
                k.m(view, "view");
                view.setTop(i6);
            }
        }

        private static final /* synthetic */ Bound[] $values() {
            return new Bound[]{LEFT, TOP, RIGHT, BOTTOM};
        }

        public /* synthetic */ Bound(String str, int i6, String str2, int i10, f fVar) {
            this(str, i6, str2, i10);
        }

        public static Bound valueOf(String str) {
            return (Bound) Enum.valueOf(Bound.class, str);
        }

        public static Bound[] values() {
            return (Bound[]) $VALUES.clone();
        }

        public final String getLabel() {
            return this.label;
        }

        public final int getOverrideTag() {
            return this.overrideTag;
        }

        public abstract int getValue(View view);

        public abstract void setValue(View view, int i6);

        private Bound(String str, int i6, String str2, int i10) {
            super(str, i6);
            this.label = str2;
            this.overrideTag = i10;
        }
    }

    public static final class Companion {

        public /* synthetic */ class WhenMappings {
            public static final /* synthetic */ int[] $EnumSwitchMapping$0;

            static {
                int[] iArr = new int[Hotspot.values().length];
                try {
                    iArr[Hotspot.CENTER.ordinal()] = 1;
                } catch (NoSuchFieldError unused) {
                }
                try {
                    iArr[Hotspot.BOTTOM_LEFT.ordinal()] = 2;
                } catch (NoSuchFieldError unused2) {
                }
                try {
                    iArr[Hotspot.LEFT.ordinal()] = 3;
                } catch (NoSuchFieldError unused3) {
                }
                try {
                    iArr[Hotspot.TOP_LEFT.ordinal()] = 4;
                } catch (NoSuchFieldError unused4) {
                }
                try {
                    iArr[Hotspot.TOP.ordinal()] = 5;
                } catch (NoSuchFieldError unused5) {
                }
                try {
                    iArr[Hotspot.BOTTOM.ordinal()] = 6;
                } catch (NoSuchFieldError unused6) {
                }
                try {
                    iArr[Hotspot.TOP_RIGHT.ordinal()] = 7;
                } catch (NoSuchFieldError unused7) {
                }
                try {
                    iArr[Hotspot.RIGHT.ordinal()] = 8;
                } catch (NoSuchFieldError unused8) {
                }
                try {
                    iArr[Hotspot.BOTTOM_RIGHT.ordinal()] = 9;
                } catch (NoSuchFieldError unused9) {
                }
                $EnumSwitchMapping$0 = iArr;
            }
        }

        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        private final void addListener(View view, View.OnLayoutChangeListener onLayoutChangeListener, boolean z2) {
            Object tag = view.getTag(R.id.tag_layout_listener);
            if (tag != null && (tag instanceof View.OnLayoutChangeListener)) {
                view.removeOnLayoutChangeListener((View.OnLayoutChangeListener) tag);
            }
            view.addOnLayoutChangeListener(onLayoutChangeListener);
            view.setTag(R.id.tag_layout_listener, onLayoutChangeListener);
            if ((view instanceof ViewGroup) && z2) {
                ViewGroup viewGroup = (ViewGroup) view;
                int childCount = viewGroup.getChildCount();
                for (int i6 = 0; i6 < childCount; i6++) {
                    View childAt = viewGroup.getChildAt(i6);
                    k.l(childAt, "view.getChildAt(i)");
                    addListener(childAt, onLayoutChangeListener, true);
                }
            }
        }

        public static /* synthetic */ void addListener$default(Companion companion, View view, View.OnLayoutChangeListener onLayoutChangeListener, boolean z2, int i6, Object obj) {
            if ((i6 & 4) != 0) {
                z2 = false;
            }
            companion.addListener(view, onLayoutChangeListener, z2);
        }

        public static /* synthetic */ boolean animate$default(Companion companion, View view, Interpolator interpolator, long j10, int i6, Object obj) {
            if ((i6 & 2) != 0) {
                interpolator = ViewHierarchyAnimator.DEFAULT_INTERPOLATOR;
                k.l(interpolator, "DEFAULT_INTERPOLATOR");
            }
            if ((i6 & 4) != 0) {
                j10 = 500;
            }
            return companion.animate(view, interpolator, j10);
        }

        public static /* synthetic */ boolean animateAddition$default(Companion companion, View view, Hotspot hotspot, Interpolator interpolator, long j10, boolean z2, boolean z3, Interpolator interpolator2, Runnable runnable, int i6, Object obj) {
            Interpolator interpolator3;
            Interpolator interpolator4;
            Hotspot hotspot2 = (i6 & 2) != 0 ? Hotspot.CENTER : hotspot;
            if ((i6 & 4) != 0) {
                interpolator3 = ViewHierarchyAnimator.DEFAULT_ADDITION_INTERPOLATOR;
                k.l(interpolator3, "DEFAULT_ADDITION_INTERPOLATOR");
            } else {
                interpolator3 = interpolator;
            }
            long j11 = (i6 & 8) != 0 ? 500L : j10;
            boolean z9 = (i6 & 16) != 0 ? false : z2;
            boolean z10 = (i6 & 32) == 0 ? z3 : false;
            if ((i6 & 64) != 0) {
                interpolator4 = ViewHierarchyAnimator.DEFAULT_FADE_IN_INTERPOLATOR;
                k.l(interpolator4, "DEFAULT_FADE_IN_INTERPOLATOR");
            } else {
                interpolator4 = interpolator2;
            }
            return companion.animateAddition(view, hotspot2, interpolator3, j11, z9, z10, interpolator4, (i6 & 128) != 0 ? null : runnable);
        }

        public static /* synthetic */ boolean animateNextUpdate$default(Companion companion, View view, Interpolator interpolator, long j10, int i6, Object obj) {
            if ((i6 & 2) != 0) {
                interpolator = ViewHierarchyAnimator.DEFAULT_INTERPOLATOR;
                k.l(interpolator, "DEFAULT_INTERPOLATOR");
            }
            if ((i6 & 4) != 0) {
                j10 = 500;
            }
            return companion.animateNextUpdate(view, interpolator, j10);
        }

        public static /* synthetic */ boolean animateRemoval$default(Companion companion, View view, Hotspot hotspot, Interpolator interpolator, long j10, boolean z2, Runnable runnable, int i6, Object obj) {
            Interpolator interpolator2;
            Hotspot hotspot2 = (i6 & 2) != 0 ? Hotspot.CENTER : hotspot;
            if ((i6 & 4) != 0) {
                interpolator2 = ViewHierarchyAnimator.DEFAULT_REMOVAL_INTERPOLATOR;
                k.l(interpolator2, "DEFAULT_REMOVAL_INTERPOLATOR");
            } else {
                interpolator2 = interpolator;
            }
            return companion.animateRemoval(view, hotspot2, interpolator2, (i6 & 8) != 0 ? 500L : j10, (i6 & 16) != 0 ? false : z2, (i6 & 32) != 0 ? null : runnable);
        }

        private final View.OnLayoutChangeListener createAdditionListener(Hotspot hotspot, Interpolator interpolator, long j10, boolean z2, Runnable runnable) {
            return createListener(interpolator, j10, true, hotspot, z2, runnable);
        }

        public static /* synthetic */ View.OnLayoutChangeListener createAdditionListener$default(Companion companion, Hotspot hotspot, Interpolator interpolator, long j10, boolean z2, Runnable runnable, int i6, Object obj) {
            if ((i6 & 16) != 0) {
                runnable = null;
            }
            return companion.createAdditionListener(hotspot, interpolator, j10, z2, runnable);
        }

        private final void createAndStartFadeInAnimator(final View view, long j10, long j11, Interpolator interpolator) {
            ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(view, "alpha", 1.0f);
            objectAnimatorOfFloat.setStartDelay(j11);
            objectAnimatorOfFloat.setDuration(j10);
            objectAnimatorOfFloat.setInterpolator(interpolator);
            objectAnimatorOfFloat.addListener(new AnimatorListenerAdapter() { // from class: com.android.systemui.animation.ViewHierarchyAnimator$Companion$createAndStartFadeInAnimator$1
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    k.m(animator, "animation");
                    view.setTag(R.id.tag_alpha_animator, null);
                }
            });
            Object tag = view.getTag(R.id.tag_alpha_animator);
            ObjectAnimator objectAnimator = tag instanceof ObjectAnimator ? (ObjectAnimator) tag : null;
            if (objectAnimator != null) {
                objectAnimator.cancel();
            }
            view.setTag(R.id.tag_alpha_animator, objectAnimatorOfFloat);
            objectAnimatorOfFloat.start();
        }

        private final View.OnLayoutChangeListener createListener(final Interpolator interpolator, final long j10, final boolean z2, final Hotspot hotspot, final boolean z3, final Runnable runnable) {
            return new View.OnLayoutChangeListener() { // from class: com.android.systemui.animation.ViewHierarchyAnimator$Companion$createListener$1
                @Override // android.view.View.OnLayoutChangeListener
                public void onLayoutChange(View view, int i6, int i10, int i11, int i12, int i13, int i14, int i15, int i16) {
                    if (view == null) {
                        return;
                    }
                    ViewHierarchyAnimator.Companion companion = ViewHierarchyAnimator.Companion;
                    ViewHierarchyAnimator.Bound bound = ViewHierarchyAnimator.Bound.LEFT;
                    Integer bound2 = companion.getBound(view, bound);
                    int iIntValue = bound2 != null ? bound2.intValue() : i13;
                    ViewHierarchyAnimator.Bound bound3 = ViewHierarchyAnimator.Bound.TOP;
                    Integer bound4 = companion.getBound(view, bound3);
                    int iIntValue2 = bound4 != null ? bound4.intValue() : i14;
                    ViewHierarchyAnimator.Bound bound5 = ViewHierarchyAnimator.Bound.RIGHT;
                    Integer bound6 = companion.getBound(view, bound5);
                    int iIntValue3 = bound6 != null ? bound6.intValue() : i15;
                    ViewHierarchyAnimator.Bound bound7 = ViewHierarchyAnimator.Bound.BOTTOM;
                    Integer bound8 = companion.getBound(view, bound7);
                    int iIntValue4 = bound8 != null ? bound8.intValue() : i16;
                    Object tag = view.getTag(R.id.tag_animator);
                    ObjectAnimator objectAnimator = tag instanceof ObjectAnimator ? (ObjectAnimator) tag : null;
                    if (objectAnimator != null) {
                        objectAnimator.cancel();
                    }
                    int i17 = iIntValue;
                    if (!companion.occupiesSpace(view.getVisibility(), i6, i10, i11, i12)) {
                        companion.setBound(view, bound, i6);
                        companion.setBound(view, bound3, i10);
                        companion.setBound(view, bound5, i11);
                        companion.setBound(view, bound7, i12);
                        return;
                    }
                    Map mapProcessStartValues = companion.processStartValues(hotspot, i6, i10, i11, i12, i17, iIntValue2, iIntValue3, iIntValue4, z3);
                    Map mapU0 = u.u0(new mm.f(bound, Integer.valueOf(i6)), new mm.f(bound3, Integer.valueOf(i10)), new mm.f(bound5, Integer.valueOf(i11)), new mm.f(bound7, Integer.valueOf(i12)));
                    LinkedHashSet linkedHashSet = new LinkedHashSet();
                    if (((Number) u.s0(mapProcessStartValues, bound)).intValue() != i6) {
                        linkedHashSet.add(bound);
                    }
                    if (((Number) a.y(mapProcessStartValues, bound3)).intValue() != i10) {
                        linkedHashSet.add(bound3);
                    }
                    if (((Number) a.y(mapProcessStartValues, bound5)).intValue() != i11) {
                        linkedHashSet.add(bound5);
                    }
                    if (((Number) a.y(mapProcessStartValues, bound7)).intValue() != i12) {
                        linkedHashSet.add(bound7);
                    }
                    if (!linkedHashSet.isEmpty()) {
                        companion.startAnimation(view, linkedHashSet, mapProcessStartValues, mapU0, interpolator, j10, z2, runnable);
                    }
                }
            };
        }

        public static /* synthetic */ View.OnLayoutChangeListener createListener$default(Companion companion, Interpolator interpolator, long j10, boolean z2, Hotspot hotspot, boolean z3, Runnable runnable, int i6, Object obj) {
            return companion.createListener(interpolator, j10, z2, (i6 & 8) != 0 ? null : hotspot, (i6 & 16) != 0 ? false : z3, (i6 & 32) != 0 ? null : runnable);
        }

        private final View.OnLayoutChangeListener createUpdateListener(Interpolator interpolator, long j10, boolean z2) {
            return createListener$default(this, interpolator, j10, z2, null, false, null, 56, null);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final IntProperty<View> createViewProperty(final Bound bound) {
            final String label = bound.getLabel();
            return new IntProperty<View>(label) { // from class: com.android.systemui.animation.ViewHierarchyAnimator$Companion$createViewProperty$1
                @Override // android.util.Property
                public Integer get(View view) {
                    k.m(view, "view");
                    Integer bound2 = ViewHierarchyAnimator.Companion.getBound(view, bound);
                    return Integer.valueOf(bound2 != null ? bound2.intValue() : bound.getValue(view));
                }

                @Override // android.util.IntProperty
                public void setValue(View view, int i6) {
                    k.m(view, "view");
                    ViewHierarchyAnimator.Companion.setBound(view, bound, i6);
                }
            };
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final Integer getBound(View view, Bound bound) {
            Object tag = view.getTag(bound.getOverrideTag());
            if (tag instanceof Integer) {
                return (Integer) tag;
            }
            return null;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final boolean occupiesSpace(int i6, int i10, int i11, int i12, int i13) {
            return (i6 == 8 || i10 == i12 || i11 == i13) ? false : true;
        }

        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
        /* JADX WARN: Code duplicated, block: B:25:0x0054  */
        /* JADX WARN: Code duplicated, block: B:27:0x005a  */
        /* JADX WARN: Code duplicated, block: B:28:0x005c  */
        /* JADX WARN: Code duplicated, block: B:29:0x005d A[PHI: r11
          0x005d: PHI (r11v1 int) = (r11v0 int), (r11v2 int) binds: [B:24:0x0051, B:28:0x005c] A[DONT_GENERATE, DONT_INLINE]] */
        /* JADX WARN: Code duplicated, block: B:30:0x005f A[PHI: r9
          0x005f: PHI (r9v1 int) = (r9v0 int), (r9v2 int), (r9v3 int) binds: [B:24:0x0051, B:29:0x005d, B:27:0x005a] A[DONT_GENERATE, DONT_INLINE]] */
        private final Map<Bound, Integer> processChildEndValuesForRemoval(Hotspot hotspot, int i6, int i10, int i11, int i12, int i13, int i14) {
            int i15 = (i11 - i6) / 2;
            int i16 = (i12 - i10) / 2;
            int[] iArr = WhenMappings.$EnumSwitchMapping$0;
            switch (iArr[hotspot.ordinal()]) {
                case 1:
                    i6 = (i13 / 2) - i15;
                    break;
                case 2:
                case 3:
                case 4:
                    i6 = -i15;
                    break;
                case 5:
                case 6:
                    break;
                case 7:
                case 8:
                case 9:
                    i6 = i13 - i15;
                    break;
                default:
                    throw new y();
            }
            switch (iArr[hotspot.ordinal()]) {
                case 1:
                    i10 = (i14 / 2) - i16;
                    break;
                case 2:
                case 6:
                case 9:
                    i10 = i14 - i16;
                    break;
                case 3:
                case 8:
                    break;
                case 4:
                case 5:
                case 7:
                    i10 = -i16;
                    break;
                default:
                    throw new y();
            }
            switch (iArr[hotspot.ordinal()]) {
                case 1:
                    i13 /= 2;
                    i11 = i13 + i15;
                    switch (iArr[hotspot.ordinal()]) {
                        case 1:
                            i14 /= 2;
                            i12 = i14 + i16;
                            return u.u0(new mm.f(Bound.LEFT, Integer.valueOf(i6)), new mm.f(Bound.TOP, Integer.valueOf(i10)), new mm.f(Bound.RIGHT, Integer.valueOf(i11)), new mm.f(Bound.BOTTOM, Integer.valueOf(i12)));
                        case 2:
                        case 6:
                        case 9:
                            i12 = i14 + i16;
                            return u.u0(new mm.f(Bound.LEFT, Integer.valueOf(i6)), new mm.f(Bound.TOP, Integer.valueOf(i10)), new mm.f(Bound.RIGHT, Integer.valueOf(i11)), new mm.f(Bound.BOTTOM, Integer.valueOf(i12)));
                        case 3:
                        case 8:
                            return u.u0(new mm.f(Bound.LEFT, Integer.valueOf(i6)), new mm.f(Bound.TOP, Integer.valueOf(i10)), new mm.f(Bound.RIGHT, Integer.valueOf(i11)), new mm.f(Bound.BOTTOM, Integer.valueOf(i12)));
                        case 4:
                        case 5:
                        case 7:
                            i12 = i16;
                            return u.u0(new mm.f(Bound.LEFT, Integer.valueOf(i6)), new mm.f(Bound.TOP, Integer.valueOf(i10)), new mm.f(Bound.RIGHT, Integer.valueOf(i11)), new mm.f(Bound.BOTTOM, Integer.valueOf(i12)));
                        default:
                            throw new y();
                    }
                case 2:
                case 3:
                case 4:
                    i11 = i15;
                    switch (iArr[hotspot.ordinal()]) {
                        case 1:
                            i14 /= 2;
                            i12 = i14 + i16;
                            return u.u0(new mm.f(Bound.LEFT, Integer.valueOf(i6)), new mm.f(Bound.TOP, Integer.valueOf(i10)), new mm.f(Bound.RIGHT, Integer.valueOf(i11)), new mm.f(Bound.BOTTOM, Integer.valueOf(i12)));
                        case 2:
                        case 6:
                        case 9:
                            i12 = i14 + i16;
                            return u.u0(new mm.f(Bound.LEFT, Integer.valueOf(i6)), new mm.f(Bound.TOP, Integer.valueOf(i10)), new mm.f(Bound.RIGHT, Integer.valueOf(i11)), new mm.f(Bound.BOTTOM, Integer.valueOf(i12)));
                        case 3:
                        case 8:
                            return u.u0(new mm.f(Bound.LEFT, Integer.valueOf(i6)), new mm.f(Bound.TOP, Integer.valueOf(i10)), new mm.f(Bound.RIGHT, Integer.valueOf(i11)), new mm.f(Bound.BOTTOM, Integer.valueOf(i12)));
                        case 4:
                        case 5:
                        case 7:
                            i12 = i16;
                            return u.u0(new mm.f(Bound.LEFT, Integer.valueOf(i6)), new mm.f(Bound.TOP, Integer.valueOf(i10)), new mm.f(Bound.RIGHT, Integer.valueOf(i11)), new mm.f(Bound.BOTTOM, Integer.valueOf(i12)));
                        default:
                            throw new y();
                    }
                case 5:
                case 6:
                    switch (iArr[hotspot.ordinal()]) {
                        case 1:
                            i14 /= 2;
                            i12 = i14 + i16;
                            return u.u0(new mm.f(Bound.LEFT, Integer.valueOf(i6)), new mm.f(Bound.TOP, Integer.valueOf(i10)), new mm.f(Bound.RIGHT, Integer.valueOf(i11)), new mm.f(Bound.BOTTOM, Integer.valueOf(i12)));
                        case 2:
                        case 6:
                        case 9:
                            i12 = i14 + i16;
                            return u.u0(new mm.f(Bound.LEFT, Integer.valueOf(i6)), new mm.f(Bound.TOP, Integer.valueOf(i10)), new mm.f(Bound.RIGHT, Integer.valueOf(i11)), new mm.f(Bound.BOTTOM, Integer.valueOf(i12)));
                        case 3:
                        case 8:
                            return u.u0(new mm.f(Bound.LEFT, Integer.valueOf(i6)), new mm.f(Bound.TOP, Integer.valueOf(i10)), new mm.f(Bound.RIGHT, Integer.valueOf(i11)), new mm.f(Bound.BOTTOM, Integer.valueOf(i12)));
                        case 4:
                        case 5:
                        case 7:
                            i12 = i16;
                            return u.u0(new mm.f(Bound.LEFT, Integer.valueOf(i6)), new mm.f(Bound.TOP, Integer.valueOf(i10)), new mm.f(Bound.RIGHT, Integer.valueOf(i11)), new mm.f(Bound.BOTTOM, Integer.valueOf(i12)));
                        default:
                            throw new y();
                    }
                case 7:
                case 8:
                case 9:
                    i11 = i13 + i15;
                    switch (iArr[hotspot.ordinal()]) {
                        case 1:
                            i14 /= 2;
                            i12 = i14 + i16;
                            return u.u0(new mm.f(Bound.LEFT, Integer.valueOf(i6)), new mm.f(Bound.TOP, Integer.valueOf(i10)), new mm.f(Bound.RIGHT, Integer.valueOf(i11)), new mm.f(Bound.BOTTOM, Integer.valueOf(i12)));
                        case 2:
                        case 6:
                        case 9:
                            i12 = i14 + i16;
                            return u.u0(new mm.f(Bound.LEFT, Integer.valueOf(i6)), new mm.f(Bound.TOP, Integer.valueOf(i10)), new mm.f(Bound.RIGHT, Integer.valueOf(i11)), new mm.f(Bound.BOTTOM, Integer.valueOf(i12)));
                        case 3:
                        case 8:
                            return u.u0(new mm.f(Bound.LEFT, Integer.valueOf(i6)), new mm.f(Bound.TOP, Integer.valueOf(i10)), new mm.f(Bound.RIGHT, Integer.valueOf(i11)), new mm.f(Bound.BOTTOM, Integer.valueOf(i12)));
                        case 4:
                        case 5:
                        case 7:
                            i12 = i16;
                            return u.u0(new mm.f(Bound.LEFT, Integer.valueOf(i6)), new mm.f(Bound.TOP, Integer.valueOf(i10)), new mm.f(Bound.RIGHT, Integer.valueOf(i11)), new mm.f(Bound.BOTTOM, Integer.valueOf(i12)));
                        default:
                            throw new y();
                    }
                default:
                    throw new y();
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final Map<Bound, Integer> processEndValuesForRemoval(Hotspot hotspot, View view, int i6, int i10, int i11, int i12, boolean z2) {
            DimenHolder dimenHolder;
            if (z2 && (view.getLayoutParams() instanceof ViewGroup.MarginLayoutParams)) {
                ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
                k.k(layoutParams, "null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams");
                ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
                dimenHolder = new DimenHolder(marginLayoutParams.leftMargin, marginLayoutParams.topMargin, marginLayoutParams.rightMargin, marginLayoutParams.bottomMargin);
            } else {
                dimenHolder = new DimenHolder(0, 0, 0, 0);
            }
            int left = i6 - dimenHolder.getLeft();
            int top = i10 - dimenHolder.getTop();
            int right = dimenHolder.getRight() + i11;
            int bottom = dimenHolder.getBottom() + i12;
            switch (WhenMappings.$EnumSwitchMapping$0[hotspot.ordinal()]) {
                case 1:
                    int i13 = (left + right) / 2;
                    int i14 = (top + bottom) / 2;
                    return u.u0(new mm.f(Bound.LEFT, Integer.valueOf(i13)), new mm.f(Bound.RIGHT, Integer.valueOf(i13)), new mm.f(Bound.TOP, Integer.valueOf(i14)), new mm.f(Bound.BOTTOM, Integer.valueOf(i14)));
                case 2:
                    return u.u0(new mm.f(Bound.BOTTOM, Integer.valueOf(bottom)), new mm.f(Bound.TOP, Integer.valueOf(bottom)), new mm.f(Bound.LEFT, Integer.valueOf(left)), new mm.f(Bound.RIGHT, Integer.valueOf(left)));
                case 3:
                    return u.u0(new mm.f(Bound.LEFT, Integer.valueOf(left)), new mm.f(Bound.RIGHT, Integer.valueOf(left)), new mm.f(Bound.TOP, Integer.valueOf(i10)), new mm.f(Bound.BOTTOM, Integer.valueOf(i12)));
                case 4:
                    return u.u0(new mm.f(Bound.TOP, Integer.valueOf(top)), new mm.f(Bound.BOTTOM, Integer.valueOf(top)), new mm.f(Bound.LEFT, Integer.valueOf(left)), new mm.f(Bound.RIGHT, Integer.valueOf(left)));
                case 5:
                    return u.u0(new mm.f(Bound.TOP, Integer.valueOf(top)), new mm.f(Bound.BOTTOM, Integer.valueOf(top)), new mm.f(Bound.LEFT, Integer.valueOf(i6)), new mm.f(Bound.RIGHT, Integer.valueOf(i11)));
                case 6:
                    return u.u0(new mm.f(Bound.BOTTOM, Integer.valueOf(bottom)), new mm.f(Bound.TOP, Integer.valueOf(bottom)), new mm.f(Bound.LEFT, Integer.valueOf(i6)), new mm.f(Bound.RIGHT, Integer.valueOf(i11)));
                case 7:
                    return u.u0(new mm.f(Bound.TOP, Integer.valueOf(top)), new mm.f(Bound.BOTTOM, Integer.valueOf(top)), new mm.f(Bound.RIGHT, Integer.valueOf(right)), new mm.f(Bound.LEFT, Integer.valueOf(right)));
                case 8:
                    return u.u0(new mm.f(Bound.RIGHT, Integer.valueOf(right)), new mm.f(Bound.LEFT, Integer.valueOf(right)), new mm.f(Bound.TOP, Integer.valueOf(i10)), new mm.f(Bound.BOTTOM, Integer.valueOf(i12)));
                case 9:
                    return u.u0(new mm.f(Bound.BOTTOM, Integer.valueOf(bottom)), new mm.f(Bound.TOP, Integer.valueOf(bottom)), new mm.f(Bound.RIGHT, Integer.valueOf(right)), new mm.f(Bound.LEFT, Integer.valueOf(right)));
                default:
                    throw new y();
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
        /* JADX WARN: Code duplicated, block: B:37:0x0072  */
        /* JADX WARN: Code duplicated, block: B:39:0x0078  */
        /* JADX WARN: Code duplicated, block: B:40:0x007d  */
        /* JADX WARN: Code duplicated, block: B:41:0x0082  */
        /* JADX WARN: Code duplicated, block: B:42:0x0085 A[PHI: r8
          0x0085: PHI (r8v1 int) = (r8v0 int), (r8v2 int), (r8v3 int), (r8v4 int) binds: [B:36:0x006f, B:41:0x0082, B:40:0x007d, B:39:0x0078] A[DONT_GENERATE, DONT_INLINE]] */
        public final Map<Bound, Integer> processStartValues(Hotspot hotspot, int i6, int i10, int i11, int i12, int i13, int i14, int i15, int i16, boolean z2) {
            int iMin;
            int iMax;
            if (z2) {
                i13 = i6;
            }
            if (z2) {
                i14 = i10;
            }
            if (z2) {
                i15 = i11;
            }
            if (z2) {
                i16 = i12;
            }
            if (hotspot != null) {
                int[] iArr = WhenMappings.$EnumSwitchMapping$0;
                switch (iArr[hotspot.ordinal()]) {
                    case 1:
                        iMin = (i6 + i11) / 2;
                        break;
                    case 2:
                    case 3:
                    case 4:
                        iMin = Math.min(i13, i6);
                        break;
                    case 5:
                    case 6:
                        iMin = i6;
                        break;
                    case 7:
                    case 8:
                    case 9:
                        iMin = Math.max(i15, i11);
                        break;
                    default:
                        throw new y();
                }
                switch (iArr[hotspot.ordinal()]) {
                    case 1:
                        iMax = (i10 + i12) / 2;
                        break;
                    case 2:
                    case 6:
                    case 9:
                        iMax = Math.max(i16, i12);
                        break;
                    case 3:
                    case 8:
                        iMax = i10;
                        break;
                    case 4:
                    case 5:
                    case 7:
                        iMax = Math.min(i14, i10);
                        break;
                    default:
                        throw new y();
                }
                switch (iArr[hotspot.ordinal()]) {
                    case 1:
                        i11 = (i6 + i11) / 2;
                        switch (iArr[hotspot.ordinal()]) {
                            case 1:
                                i12 = (i10 + i12) / 2;
                                i15 = i11;
                                i16 = i12;
                                i13 = iMin;
                                i14 = iMax;
                                break;
                            case 2:
                            case 6:
                            case 9:
                                i12 = Math.max(i16, i12);
                                i15 = i11;
                                i16 = i12;
                                i13 = iMin;
                                i14 = iMax;
                                break;
                            case 3:
                            case 8:
                                i15 = i11;
                                i16 = i12;
                                i13 = iMin;
                                i14 = iMax;
                                break;
                            case 4:
                            case 5:
                            case 7:
                                i12 = Math.min(i14, i10);
                                i15 = i11;
                                i16 = i12;
                                i13 = iMin;
                                i14 = iMax;
                                break;
                            default:
                                throw new y();
                        }
                        break;
                    case 2:
                    case 3:
                    case 4:
                        i11 = Math.min(i13, i6);
                        switch (iArr[hotspot.ordinal()]) {
                            case 1:
                                i12 = (i10 + i12) / 2;
                                i15 = i11;
                                i16 = i12;
                                i13 = iMin;
                                i14 = iMax;
                                break;
                            case 2:
                            case 6:
                            case 9:
                                i12 = Math.max(i16, i12);
                                i15 = i11;
                                i16 = i12;
                                i13 = iMin;
                                i14 = iMax;
                                break;
                            case 3:
                            case 8:
                                i15 = i11;
                                i16 = i12;
                                i13 = iMin;
                                i14 = iMax;
                                break;
                            case 4:
                            case 5:
                            case 7:
                                i12 = Math.min(i14, i10);
                                i15 = i11;
                                i16 = i12;
                                i13 = iMin;
                                i14 = iMax;
                                break;
                            default:
                                throw new y();
                        }
                        break;
                    case 5:
                    case 6:
                        switch (iArr[hotspot.ordinal()]) {
                            case 1:
                                i12 = (i10 + i12) / 2;
                                i15 = i11;
                                i16 = i12;
                                i13 = iMin;
                                i14 = iMax;
                                break;
                            case 2:
                            case 6:
                            case 9:
                                i12 = Math.max(i16, i12);
                                i15 = i11;
                                i16 = i12;
                                i13 = iMin;
                                i14 = iMax;
                                break;
                            case 3:
                            case 8:
                                i15 = i11;
                                i16 = i12;
                                i13 = iMin;
                                i14 = iMax;
                                break;
                            case 4:
                            case 5:
                            case 7:
                                i12 = Math.min(i14, i10);
                                i15 = i11;
                                i16 = i12;
                                i13 = iMin;
                                i14 = iMax;
                                break;
                            default:
                                throw new y();
                        }
                        break;
                    case 7:
                    case 8:
                    case 9:
                        i11 = Math.max(i15, i11);
                        switch (iArr[hotspot.ordinal()]) {
                            case 1:
                                i12 = (i10 + i12) / 2;
                                i15 = i11;
                                i16 = i12;
                                i13 = iMin;
                                i14 = iMax;
                                break;
                            case 2:
                            case 6:
                            case 9:
                                i12 = Math.max(i16, i12);
                                i15 = i11;
                                i16 = i12;
                                i13 = iMin;
                                i14 = iMax;
                                break;
                            case 3:
                            case 8:
                                i15 = i11;
                                i16 = i12;
                                i13 = iMin;
                                i14 = iMax;
                                break;
                            case 4:
                            case 5:
                            case 7:
                                i12 = Math.min(i14, i10);
                                i15 = i11;
                                i16 = i12;
                                i13 = iMin;
                                i14 = iMax;
                                break;
                            default:
                                throw new y();
                        }
                        break;
                    default:
                        throw new y();
                }
            }
            return u.u0(new mm.f(Bound.LEFT, Integer.valueOf(i13)), new mm.f(Bound.TOP, Integer.valueOf(i14)), new mm.f(Bound.RIGHT, Integer.valueOf(i15)), new mm.f(Bound.BOTTOM, Integer.valueOf(i16)));
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final void recursivelyRemoveListener(View view) {
            Object tag = view.getTag(R.id.tag_layout_listener);
            if (tag != null && (tag instanceof View.OnLayoutChangeListener)) {
                view.setTag(R.id.tag_layout_listener, null);
                view.removeOnLayoutChangeListener((View.OnLayoutChangeListener) tag);
            }
            if (view instanceof ViewGroup) {
                ViewGroup viewGroup = (ViewGroup) view;
                int childCount = viewGroup.getChildCount();
                for (int i6 = 0; i6 < childCount; i6++) {
                    View childAt = viewGroup.getChildAt(i6);
                    k.l(childAt, "view.getChildAt(i)");
                    recursivelyRemoveListener(childAt);
                }
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final void setBound(View view, Bound bound, int i6) {
            view.setTag(bound.getOverrideTag(), Integer.valueOf(i6));
            bound.setValue(view, i6);
        }

        private final void shiftChildrenForRemoval(ViewGroup viewGroup, Hotspot hotspot, Map<Bound, Integer> map, Interpolator interpolator, long j10) {
            int childCount = viewGroup.getChildCount();
            for (int i6 = 0; i6 < childCount; i6++) {
                View childAt = viewGroup.getChildAt(i6);
                Bound bound = Bound.LEFT;
                Bound bound2 = Bound.TOP;
                Bound bound3 = Bound.RIGHT;
                Bound bound4 = Bound.BOTTOM;
                Map mapU0 = u.u0(new mm.f(bound, Integer.valueOf(childAt.getLeft())), new mm.f(bound2, Integer.valueOf(childAt.getTop())), new mm.f(bound3, Integer.valueOf(childAt.getRight())), new mm.f(bound4, Integer.valueOf(childAt.getBottom())));
                int left = childAt.getLeft();
                int top = childAt.getTop();
                int right = childAt.getRight();
                int bottom = childAt.getBottom();
                k.m(map, "<this>");
                Map<Bound, Integer> mapProcessChildEndValuesForRemoval = processChildEndValuesForRemoval(hotspot, left, top, right, bottom, ((Number) a.y(map, bound3)).intValue() - ((Number) a.y(map, bound)).intValue(), ((Number) a.y(map, bound4)).intValue() - ((Number) a.y(map, bound2)).intValue());
                LinkedHashSet linkedHashSet = new LinkedHashSet();
                if (childAt.getLeft() != ((Number) a.y(map, bound)).intValue()) {
                    linkedHashSet.add(bound);
                }
                if (childAt.getTop() != ((Number) a.y(map, bound2)).intValue()) {
                    linkedHashSet.add(bound2);
                }
                if (childAt.getRight() != ((Number) a.y(map, bound3)).intValue()) {
                    linkedHashSet.add(bound3);
                }
                if (childAt.getBottom() != ((Number) a.y(map, bound4)).intValue()) {
                    linkedHashSet.add(bound4);
                }
                startAnimation$default(this, childAt, linkedHashSet, mapU0, mapProcessChildEndValuesForRemoval, interpolator, j10, true, null, 128, null);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final void startAnimation(final View view, final Set<? extends Bound> set, Map<Bound, Integer> map, Map<Bound, Integer> map2, Interpolator interpolator, long j10, final boolean z2, final Runnable runnable) {
            b bVar = new b();
            for (Bound bound : set) {
                Property property = (Property) ViewHierarchyAnimator.PROPERTIES.get(bound);
                k.m(map, "<this>");
                k.m(map2, "<this>");
                bVar.add(PropertyValuesHolder.ofInt((Property<?, Integer>) property, ((Number) a.y(map, bound)).intValue(), ((Number) a.y(map2, bound)).intValue()));
            }
            PropertyValuesHolder[] propertyValuesHolderArr = (PropertyValuesHolder[]) uh.a.g(bVar).toArray(new PropertyValuesHolder[0]);
            Object tag = view.getTag(R.id.tag_animator);
            ObjectAnimator objectAnimator = tag instanceof ObjectAnimator ? (ObjectAnimator) tag : null;
            if (objectAnimator != null) {
                objectAnimator.cancel();
            }
            ObjectAnimator objectAnimatorOfPropertyValuesHolder = ObjectAnimator.ofPropertyValuesHolder(view, (PropertyValuesHolder[]) Arrays.copyOf(propertyValuesHolderArr, propertyValuesHolderArr.length));
            objectAnimatorOfPropertyValuesHolder.setInterpolator(interpolator);
            objectAnimatorOfPropertyValuesHolder.setDuration(j10);
            objectAnimatorOfPropertyValuesHolder.addListener(new AnimatorListenerAdapter() { // from class: com.android.systemui.animation.ViewHierarchyAnimator$Companion$startAnimation$1
                private boolean cancelled;

                public final boolean getCancelled() {
                    return this.cancelled;
                }

                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationCancel(Animator animator) {
                    this.cancelled = true;
                }

                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    Runnable runnable2;
                    k.m(animator, "animation");
                    view.setTag(R.id.tag_animator, null);
                    Set<ViewHierarchyAnimator.Bound> set2 = set;
                    View view2 = view;
                    Iterator<T> it = set2.iterator();
                    while (it.hasNext()) {
                        view2.setTag(((ViewHierarchyAnimator.Bound) it.next()).getOverrideTag(), null);
                    }
                    if (z2 && !this.cancelled) {
                        ViewHierarchyAnimator.Companion.recursivelyRemoveListener(view);
                    }
                    if (this.cancelled || (runnable2 = runnable) == null) {
                        return;
                    }
                    runnable2.run();
                }

                public final void setCancelled(boolean z3) {
                    this.cancelled = z3;
                }
            });
            for (Bound bound2 : set) {
                Companion companion = ViewHierarchyAnimator.Companion;
                k.m(map, "<this>");
                companion.setBound(view, bound2, ((Number) a.y(map, bound2)).intValue());
            }
            view.setTag(R.id.tag_animator, objectAnimatorOfPropertyValuesHolder);
            objectAnimatorOfPropertyValuesHolder.start();
        }

        public static /* synthetic */ void startAnimation$default(Companion companion, View view, Set set, Map map, Map map2, Interpolator interpolator, long j10, boolean z2, Runnable runnable, int i6, Object obj) {
            companion.startAnimation(view, set, map, map2, interpolator, j10, z2, (i6 & 128) != 0 ? null : runnable);
        }

        public final boolean animate(View view) {
            k.m(view, "rootView");
            return animate$default(this, view, null, 0L, 6, null);
        }

        public final boolean animateAddition(View view) {
            k.m(view, "rootView");
            return animateAddition$default(this, view, null, null, 0L, false, false, null, null, TaskListContainer.ACTION_MOVE_ALLOW_EASY_FLING, null);
        }

        public final boolean animateNextUpdate(View view) {
            k.m(view, "rootView");
            return animateNextUpdate$default(this, view, null, 0L, 6, null);
        }

        public final boolean animateRemoval(View view) {
            k.m(view, "rootView");
            return animateRemoval$default(this, view, null, null, 0L, false, null, 62, null);
        }

        public final void stopAnimating(View view) {
            k.m(view, "rootView");
            recursivelyRemoveListener(view);
        }

        public final boolean animate(View view, Interpolator interpolator) {
            k.m(view, "rootView");
            k.m(interpolator, "interpolator");
            return animate$default(this, view, interpolator, 0L, 4, null);
        }

        public final boolean animateAddition(View view, Hotspot hotspot) {
            k.m(view, "rootView");
            k.m(hotspot, "origin");
            return animateAddition$default(this, view, hotspot, null, 0L, false, false, null, null, 252, null);
        }

        public final boolean animateNextUpdate(View view, Interpolator interpolator) {
            k.m(view, "rootView");
            k.m(interpolator, "interpolator");
            return animateNextUpdate$default(this, view, interpolator, 0L, 4, null);
        }

        public final boolean animateRemoval(View view, Hotspot hotspot) {
            k.m(view, "rootView");
            k.m(hotspot, "destination");
            return animateRemoval$default(this, view, hotspot, null, 0L, false, null, 60, null);
        }

        public final boolean animate(View view, Interpolator interpolator, long j10) {
            k.m(view, "rootView");
            k.m(interpolator, "interpolator");
            return animate(view, interpolator, j10, false);
        }

        public final boolean animateAddition(View view, Hotspot hotspot, Interpolator interpolator) {
            k.m(view, "rootView");
            k.m(hotspot, "origin");
            k.m(interpolator, "interpolator");
            return animateAddition$default(this, view, hotspot, interpolator, 0L, false, false, null, null, 248, null);
        }

        public final boolean animateNextUpdate(View view, Interpolator interpolator, long j10) {
            k.m(view, "rootView");
            k.m(interpolator, "interpolator");
            return animate(view, interpolator, j10, true);
        }

        public final boolean animateRemoval(View view, Hotspot hotspot, Interpolator interpolator) {
            k.m(view, "rootView");
            k.m(hotspot, "destination");
            k.m(interpolator, "interpolator");
            return animateRemoval$default(this, view, hotspot, interpolator, 0L, false, null, 56, null);
        }

        private final boolean animate(View view, Interpolator interpolator, long j10, boolean z2) {
            if (!occupiesSpace(view.getVisibility(), view.getLeft(), view.getTop(), view.getRight(), view.getBottom())) {
                return false;
            }
            addListener(view, createUpdateListener(interpolator, j10, z2), true);
            return true;
        }

        public final boolean animateAddition(View view, Hotspot hotspot, Interpolator interpolator, long j10) {
            k.m(view, "rootView");
            k.m(hotspot, "origin");
            k.m(interpolator, "interpolator");
            return animateAddition$default(this, view, hotspot, interpolator, j10, false, false, null, null, 240, null);
        }

        public final boolean animateRemoval(View view, Hotspot hotspot, Interpolator interpolator, long j10) {
            k.m(view, "rootView");
            k.m(hotspot, "destination");
            k.m(interpolator, "interpolator");
            return animateRemoval$default(this, view, hotspot, interpolator, j10, false, null, 48, null);
        }

        public final boolean animateAddition(View view, Hotspot hotspot, Interpolator interpolator, long j10, boolean z2) {
            k.m(view, "rootView");
            k.m(hotspot, "origin");
            k.m(interpolator, "interpolator");
            return animateAddition$default(this, view, hotspot, interpolator, j10, z2, false, null, null, 224, null);
        }

        public final boolean animateRemoval(View view, Hotspot hotspot, Interpolator interpolator, long j10, boolean z2) {
            k.m(view, "rootView");
            k.m(hotspot, "destination");
            k.m(interpolator, "interpolator");
            return animateRemoval$default(this, view, hotspot, interpolator, j10, z2, null, 32, null);
        }

        public final boolean animateAddition(View view, Hotspot hotspot, Interpolator interpolator, long j10, boolean z2, boolean z3) {
            k.m(view, "rootView");
            k.m(hotspot, "origin");
            k.m(interpolator, "interpolator");
            return animateAddition$default(this, view, hotspot, interpolator, j10, z2, z3, null, null, 192, null);
        }

        public final boolean animateRemoval(final View view, Hotspot hotspot, Interpolator interpolator, final long j10, boolean z2, final Runnable runnable) {
            k.m(view, "rootView");
            k.m(hotspot, "destination");
            k.m(interpolator, "interpolator");
            if (!occupiesSpace(view.getVisibility(), view.getLeft(), view.getTop(), view.getRight(), view.getBottom())) {
                return false;
            }
            ViewParent parent = view.getParent();
            k.k(parent, "null cannot be cast to non-null type android.view.ViewGroup");
            final ViewGroup viewGroup = (ViewGroup) parent;
            View.OnLayoutChangeListener onLayoutChangeListenerCreateUpdateListener = createUpdateListener(interpolator, j10, true);
            int childCount = viewGroup.getChildCount();
            for (int i6 = 0; i6 < childCount; i6++) {
                View childAt = viewGroup.getChildAt(i6);
                if (!k.d(childAt, view)) {
                    k.l(childAt, "child");
                    addListener(childAt, onLayoutChangeListenerCreateUpdateListener, false);
                }
            }
            final boolean z3 = viewGroup.getChildCount() > 1;
            if (z3) {
                viewGroup.removeView(view);
                viewGroup.getOverlay().add(view);
            }
            Runnable runnable2 = new Runnable() { // from class: com.android.systemui.animation.ViewHierarchyAnimator$Companion$animateRemoval$endRunnable$1
                @Override // java.lang.Runnable
                public final void run() {
                    if (z3) {
                        viewGroup.getOverlay().remove(view);
                    } else {
                        viewGroup.removeView(view);
                    }
                    Runnable runnable3 = runnable;
                    if (runnable3 != null) {
                        runnable3.run();
                    }
                }
            };
            Bound bound = Bound.LEFT;
            Bound bound2 = Bound.TOP;
            Bound bound3 = Bound.RIGHT;
            Bound bound4 = Bound.BOTTOM;
            Map<Bound, Integer> mapU0 = u.u0(new mm.f(bound, Integer.valueOf(view.getLeft())), new mm.f(bound2, Integer.valueOf(view.getTop())), new mm.f(bound3, Integer.valueOf(view.getRight())), new mm.f(bound4, Integer.valueOf(view.getBottom())));
            Map<Bound, Integer> mapProcessEndValuesForRemoval = processEndValuesForRemoval(hotspot, view, view.getLeft(), view.getTop(), view.getRight(), view.getBottom(), z2);
            LinkedHashSet linkedHashSet = new LinkedHashSet();
            if (view.getLeft() != ((Number) u.s0(mapProcessEndValuesForRemoval, bound)).intValue()) {
                linkedHashSet.add(bound);
            }
            if (view.getTop() != ((Number) a.y(mapProcessEndValuesForRemoval, bound2)).intValue()) {
                linkedHashSet.add(bound2);
            }
            if (view.getRight() != ((Number) a.y(mapProcessEndValuesForRemoval, bound3)).intValue()) {
                linkedHashSet.add(bound3);
            }
            if (view.getBottom() != ((Number) a.y(mapProcessEndValuesForRemoval, bound4)).intValue()) {
                linkedHashSet.add(bound4);
            }
            startAnimation(view, linkedHashSet, mapU0, mapProcessEndValuesForRemoval, interpolator, j10, true, runnable2);
            if (view instanceof ViewGroup) {
                ViewGroup viewGroup2 = (ViewGroup) view;
                shiftChildrenForRemoval(viewGroup2, hotspot, mapProcessEndValuesForRemoval, interpolator, j10);
                final float[] fArr = new float[viewGroup2.getChildCount()];
                int childCount2 = viewGroup2.getChildCount();
                for (int i10 = 0; i10 < childCount2; i10++) {
                    fArr[i10] = viewGroup2.getChildAt(i10).getAlpha();
                }
                ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(1.0f, 0.0f);
                valueAnimatorOfFloat.setInterpolator(o4.a.f18552h);
                valueAnimatorOfFloat.setDuration(j10 / ((long) 2));
                valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.android.systemui.animation.ViewHierarchyAnimator$Companion$animateRemoval$1
                    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                        int childCount3 = ((ViewGroup) view).getChildCount();
                        for (int i11 = 0; i11 < childCount3; i11++) {
                            View childAt2 = ((ViewGroup) view).getChildAt(i11);
                            Object animatedValue = valueAnimator.getAnimatedValue();
                            k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
                            childAt2.setAlpha(((Float) animatedValue).floatValue() * fArr[i11]);
                        }
                    }
                });
                valueAnimatorOfFloat.addListener(new AnimatorListenerAdapter() { // from class: com.android.systemui.animation.ViewHierarchyAnimator$Companion$animateRemoval$2
                    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                    public void onAnimationEnd(Animator animator) {
                        k.m(animator, "animation");
                        view.animate().alpha(0.0f).setInterpolator(o4.a.f18552h).setDuration(j10 / ((long) 2)).start();
                    }
                });
                valueAnimatorOfFloat.start();
            } else {
                long j11 = j10 / ((long) 2);
                view.animate().alpha(0.0f).setInterpolator(o4.a.f18552h).setDuration(j11).setStartDelay(j11).start();
            }
            return true;
        }

        public final boolean animateAddition(View view, Hotspot hotspot, Interpolator interpolator, long j10, boolean z2, boolean z3, Interpolator interpolator2) {
            k.m(view, "rootView");
            k.m(hotspot, "origin");
            k.m(interpolator, "interpolator");
            k.m(interpolator2, "fadeInInterpolator");
            return animateAddition$default(this, view, hotspot, interpolator, j10, z2, z3, interpolator2, null, 128, null);
        }

        public final boolean animateAddition(View view, Hotspot hotspot, Interpolator interpolator, long j10, boolean z2, boolean z3, Interpolator interpolator2, Runnable runnable) {
            k.m(view, "rootView");
            k.m(hotspot, "origin");
            k.m(interpolator, "interpolator");
            k.m(interpolator2, "fadeInInterpolator");
            if (occupiesSpace(view.getVisibility(), view.getLeft(), view.getTop(), view.getRight(), view.getBottom())) {
                return false;
            }
            addListener(view, createAdditionListener(hotspot, interpolator, j10, !z2, runnable), true);
            if (!z3) {
                return true;
            }
            if (view instanceof ViewGroup) {
                long j11 = j10 / ((long) 6);
                createAndStartFadeInAnimator(view, j11, 0L, interpolator2);
                long j12 = j10 / ((long) 3);
                ViewGroup viewGroup = (ViewGroup) view;
                int childCount = viewGroup.getChildCount();
                for (int i6 = 0; i6 < childCount; i6++) {
                    View childAt = viewGroup.getChildAt(i6);
                    k.l(childAt, "view");
                    createAndStartFadeInAnimator(childAt, j12, j11, interpolator2);
                }
            } else {
                createAndStartFadeInAnimator(view, j10 / ((long) 2), 0L, interpolator2);
            }
            return true;
        }
    }

    public static final class DimenHolder {
        private final int bottom;
        private final int left;
        private final int right;
        private final int top;

        public DimenHolder(int i6, int i10, int i11, int i12) {
            this.left = i6;
            this.top = i10;
            this.right = i11;
            this.bottom = i12;
        }

        public static /* synthetic */ DimenHolder copy$default(DimenHolder dimenHolder, int i6, int i10, int i11, int i12, int i13, Object obj) {
            if ((i13 & 1) != 0) {
                i6 = dimenHolder.left;
            }
            if ((i13 & 2) != 0) {
                i10 = dimenHolder.top;
            }
            if ((i13 & 4) != 0) {
                i11 = dimenHolder.right;
            }
            if ((i13 & 8) != 0) {
                i12 = dimenHolder.bottom;
            }
            return dimenHolder.copy(i6, i10, i11, i12);
        }

        public final int component1() {
            return this.left;
        }

        public final int component2() {
            return this.top;
        }

        public final int component3() {
            return this.right;
        }

        public final int component4() {
            return this.bottom;
        }

        public final DimenHolder copy(int i6, int i10, int i11, int i12) {
            return new DimenHolder(i6, i10, i11, i12);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof DimenHolder)) {
                return false;
            }
            DimenHolder dimenHolder = (DimenHolder) obj;
            return this.left == dimenHolder.left && this.top == dimenHolder.top && this.right == dimenHolder.right && this.bottom == dimenHolder.bottom;
        }

        public final int getBottom() {
            return this.bottom;
        }

        public final int getLeft() {
            return this.left;
        }

        public final int getRight() {
            return this.right;
        }

        public final int getTop() {
            return this.top;
        }

        public int hashCode() {
            return Integer.hashCode(this.bottom) + e.e(this.right, e.e(this.top, Integer.hashCode(this.left) * 31, 31), 31);
        }

        public String toString() {
            int i6 = this.left;
            int i10 = this.top;
            int i11 = this.right;
            int i12 = this.bottom;
            StringBuilder sbS = android.support.v4.media.e.s("DimenHolder(left=", i6, ", top=", i10, ", right=");
            sbS.append(i11);
            sbS.append(", bottom=");
            sbS.append(i12);
            sbS.append(")");
            return sbS.toString();
        }
    }

    public enum Hotspot {
        CENTER,
        LEFT,
        TOP_LEFT,
        TOP,
        TOP_RIGHT,
        RIGHT,
        BOTTOM_RIGHT,
        BOTTOM,
        BOTTOM_LEFT
    }

    static {
        Companion companion = new Companion(null);
        Companion = companion;
        DEFAULT_INTERPOLATOR = o4.a.f18546b;
        DEFAULT_ADDITION_INTERPOLATOR = o4.a.f18548d;
        DEFAULT_REMOVAL_INTERPOLATOR = o4.a.f18547c;
        DEFAULT_FADE_IN_INTERPOLATOR = o4.a.f18551g;
        Bound bound = Bound.LEFT;
        Bound bound2 = Bound.TOP;
        Bound bound3 = Bound.RIGHT;
        Bound bound4 = Bound.BOTTOM;
        PROPERTIES = u.u0(new mm.f(bound, companion.createViewProperty(bound)), new mm.f(bound2, companion.createViewProperty(bound2)), new mm.f(bound3, companion.createViewProperty(bound3)), new mm.f(bound4, companion.createViewProperty(bound4)));
    }
}
