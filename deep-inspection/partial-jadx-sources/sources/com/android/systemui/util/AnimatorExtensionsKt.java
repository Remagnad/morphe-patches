package com.android.systemui.util;

import androidx.core.animation.Animator;
import kotlin.jvm.internal.k;
import mm.n;
import um.c;

/* JADX INFO: loaded from: classes.dex */
public final class AnimatorExtensionsKt {

    /* JADX INFO: renamed from: com.android.systemui.util.AnimatorExtensionsKt$addListener$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements c {
        public static final AnonymousClass1 INSTANCE = new AnonymousClass1();

        public AnonymousClass1() {
            super(1);
        }

        public final void invoke(Animator animator) {
            gi.k.m(animator, "it");
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke((Animator) obj);
            return n.f17980a;
        }
    }

    /* JADX INFO: renamed from: com.android.systemui.util.AnimatorExtensionsKt$addListener$2, reason: invalid class name */
    public static final class AnonymousClass2 extends k implements c {
        public static final AnonymousClass2 INSTANCE = new AnonymousClass2();

        public AnonymousClass2() {
            super(1);
        }

        public final void invoke(Animator animator) {
            gi.k.m(animator, "it");
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke((Animator) obj);
            return n.f17980a;
        }
    }

    /* JADX INFO: renamed from: com.android.systemui.util.AnimatorExtensionsKt$addListener$3, reason: invalid class name */
    public static final class AnonymousClass3 extends k implements c {
        public static final AnonymousClass3 INSTANCE = new AnonymousClass3();

        public AnonymousClass3() {
            super(1);
        }

        public final void invoke(Animator animator) {
            gi.k.m(animator, "it");
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke((Animator) obj);
            return n.f17980a;
        }
    }

    /* JADX INFO: renamed from: com.android.systemui.util.AnimatorExtensionsKt$addListener$4, reason: invalid class name */
    public static final class AnonymousClass4 extends k implements c {
        public static final AnonymousClass4 INSTANCE = new AnonymousClass4();

        public AnonymousClass4() {
            super(1);
        }

        public final void invoke(Animator animator) {
            gi.k.m(animator, "it");
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke((Animator) obj);
            return n.f17980a;
        }
    }

    public static final Animator.AnimatorListener addListener(Animator animator, c cVar, c cVar2, c cVar3, c cVar4) {
        gi.k.m(animator, "<this>");
        gi.k.m(cVar, "onEnd");
        gi.k.m(cVar2, "onStart");
        gi.k.m(cVar3, "onCancel");
        gi.k.m(cVar4, "onRepeat");
        AnimatorExtensionsKt$addListener$listener$1 animatorExtensionsKt$addListener$listener$1 = new AnimatorExtensionsKt$addListener$listener$1(cVar4, cVar, cVar3, cVar2);
        animator.addListener(animatorExtensionsKt$addListener$listener$1);
        return animatorExtensionsKt$addListener$listener$1;
    }

    public static /* synthetic */ Animator.AnimatorListener addListener$default(Animator animator, c cVar, c cVar2, c cVar3, c cVar4, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            cVar = AnonymousClass1.INSTANCE;
        }
        if ((i6 & 2) != 0) {
            cVar2 = AnonymousClass2.INSTANCE;
        }
        if ((i6 & 4) != 0) {
            cVar3 = AnonymousClass3.INSTANCE;
        }
        if ((i6 & 8) != 0) {
            cVar4 = AnonymousClass4.INSTANCE;
        }
        gi.k.m(animator, "<this>");
        gi.k.m(cVar, "onEnd");
        gi.k.m(cVar2, "onStart");
        gi.k.m(cVar3, "onCancel");
        gi.k.m(cVar4, "onRepeat");
        AnimatorExtensionsKt$addListener$listener$1 animatorExtensionsKt$addListener$listener$1 = new AnimatorExtensionsKt$addListener$listener$1(cVar4, cVar, cVar3, cVar2);
        animator.addListener(animatorExtensionsKt$addListener$listener$1);
        return animatorExtensionsKt$addListener$listener$1;
    }

    public static final Animator.AnimatorListener doOnCancel(Animator animator, final c cVar) {
        gi.k.m(animator, "<this>");
        gi.k.m(cVar, "action");
        Animator.AnimatorListener animatorListener = new Animator.AnimatorListener() { // from class: com.android.systemui.util.AnimatorExtensionsKt$doOnCancel$$inlined$addListener$default$1
            public void onAnimationCancel(Animator animator2) {
                gi.k.m(animator2, "animator");
                cVar.invoke(animator2);
            }

            public void onAnimationEnd(Animator animator2) {
                gi.k.m(animator2, "animator");
            }

            public void onAnimationRepeat(Animator animator2) {
                gi.k.m(animator2, "animator");
            }

            public void onAnimationStart(Animator animator2) {
                gi.k.m(animator2, "animator");
            }
        };
        animator.addListener(animatorListener);
        return animatorListener;
    }

    public static final Animator.AnimatorListener doOnEnd(Animator animator, final c cVar) {
        gi.k.m(animator, "<this>");
        gi.k.m(cVar, "action");
        Animator.AnimatorListener animatorListener = new Animator.AnimatorListener() { // from class: com.android.systemui.util.AnimatorExtensionsKt$doOnEnd$$inlined$addListener$default$1
            public void onAnimationCancel(Animator animator2) {
                gi.k.m(animator2, "animator");
            }

            public void onAnimationEnd(Animator animator2) {
                gi.k.m(animator2, "animator");
                cVar.invoke(animator2);
            }

            public void onAnimationRepeat(Animator animator2) {
                gi.k.m(animator2, "animator");
            }

            public void onAnimationStart(Animator animator2) {
                gi.k.m(animator2, "animator");
            }
        };
        animator.addListener(animatorListener);
        return animatorListener;
    }

    public static final Animator.AnimatorListener doOnRepeat(Animator animator, final c cVar) {
        gi.k.m(animator, "<this>");
        gi.k.m(cVar, "action");
        Animator.AnimatorListener animatorListener = new Animator.AnimatorListener() { // from class: com.android.systemui.util.AnimatorExtensionsKt$doOnRepeat$$inlined$addListener$default$1
            public void onAnimationCancel(Animator animator2) {
                gi.k.m(animator2, "animator");
            }

            public void onAnimationEnd(Animator animator2) {
                gi.k.m(animator2, "animator");
            }

            public void onAnimationRepeat(Animator animator2) {
                gi.k.m(animator2, "animator");
                cVar.invoke(animator2);
            }

            public void onAnimationStart(Animator animator2) {
                gi.k.m(animator2, "animator");
            }
        };
        animator.addListener(animatorListener);
        return animatorListener;
    }

    public static final Animator.AnimatorListener doOnStart(Animator animator, final c cVar) {
        gi.k.m(animator, "<this>");
        gi.k.m(cVar, "action");
        Animator.AnimatorListener animatorListener = new Animator.AnimatorListener() { // from class: com.android.systemui.util.AnimatorExtensionsKt$doOnStart$$inlined$addListener$default$1
            public void onAnimationCancel(Animator animator2) {
                gi.k.m(animator2, "animator");
            }

            public void onAnimationEnd(Animator animator2) {
                gi.k.m(animator2, "animator");
            }

            public void onAnimationRepeat(Animator animator2) {
                gi.k.m(animator2, "animator");
            }

            public void onAnimationStart(Animator animator2) {
                gi.k.m(animator2, "animator");
                cVar.invoke(animator2);
            }
        };
        animator.addListener(animatorListener);
        return animatorListener;
    }
}
