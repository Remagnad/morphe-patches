package com.honeyspace.ui.common.util;

import android.content.Context;
import android.view.ViewConfiguration;
import android.view.animation.AnimationUtils;
import android.view.animation.Interpolator;
import com.honeyspace.common.boost.DvfsManager;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class OverScroller {
    public static final Companion Companion = new Companion(null);
    private static final int DEFAULT_DURATION = 250;
    private static final int FLING_MODE = 1;
    private static final int SCROLL_MODE = 0;
    private Interpolator interpolator;
    private int mode;
    private final SplineOverScroller scrollerX;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }
    }

    public static final class SplineOverScroller {
        private static final int BALLISTIC = 2;
        private static final int CUBIC = 1;
        public static final Companion Companion = new Companion(null);
        private static final float DECELERATION_RATE = (float) (Math.log(0.78d) / Math.log(0.9d));
        private static final int DEFAULT_MODE = 1;
        private static final float END_TENSION = 1.0f;
        private static final float GRAVITY = 2000.0f;
        private static final float INFLEXION;
        private static final float[] INFLEXIONS;
        private static final int NB_SAMPLES = 100;
        private static final float P1;
        private static final float P2;
        private static final int SMOOTH_MODE = 1;
        private static final int SPLINE = 0;
        private static final float[] SPLINE_POSITION;
        private static final float[] SPLINE_TIME;
        private static final float START_TENSION = 0.5f;
        private float currVelocity;
        private int currentPosition;
        private float deceleration;
        private int duration;
        private final DvfsManager dvfsManager;

        /* JADX INFO: renamed from: final, reason: not valid java name */
        private int f9final;
        private boolean finished;
        private float flingFriction;
        private int over;
        private float physicalCoeff;
        private int splineDistance;
        private int splineDuration;
        private int start;
        private long startTime;
        private int state;
        private int velocity;

        public static final class Companion {
            private Companion() {
            }

            public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
                this();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public final float getDeceleration(int i6) {
                if (i6 > 0) {
                    return -2000.0f;
                }
                return SplineOverScroller.GRAVITY;
            }
        }

        static {
            float f10;
            float f11;
            float f12;
            float f13;
            float f14;
            float f15;
            float f16;
            float f17;
            float[] fArr = {0.35f, 0.26f};
            INFLEXIONS = fArr;
            float f18 = fArr[1];
            INFLEXION = f18;
            P1 = f18 * 0.5f;
            P2 = (1.0f - f18) * 1.0f;
            SPLINE_POSITION = new float[101];
            SPLINE_TIME = new float[101];
            float f19 = 0.0f;
            float f20 = 0.0f;
            for (int i6 = 0; i6 < 100; i6++) {
                float f21 = i6 / 100;
                float f22 = 1.0f;
                while (true) {
                    f10 = ((f22 - f19) / 2.0f) + f19;
                    f11 = 1.0f - f10;
                    f12 = f10 * 3.0f * f11;
                    f13 = f10 * f10 * f10;
                    float f23 = (((P2 * f10) + (P1 * f11)) * f12) + f13;
                    if (Math.abs(f23 - f21) < 1.0E-5d) {
                        break;
                    } else if (f23 > f21) {
                        f22 = f10;
                    } else {
                        f19 = f10;
                    }
                }
                SPLINE_POSITION[i6] = (((f11 * 0.5f) + f10) * f12) + f13;
                float f24 = 1.0f;
                while (true) {
                    f14 = ((f24 - f20) / 2.0f) + f20;
                    f15 = 1.0f - f14;
                    f16 = f14 * 3.0f * f15;
                    f17 = f14 * f14 * f14;
                    float f25 = (((f15 * 0.5f) + f14) * f16) + f17;
                    if (Math.abs(f25 - f21) >= 1.0E-5d) {
                        if (f25 > f21) {
                            f24 = f14;
                        } else {
                            f20 = f14;
                        }
                    }
                }
                SPLINE_TIME[i6] = (((f14 * P2) + (f15 * P1)) * f16) + f17;
            }
            float[] fArr2 = SPLINE_POSITION;
            SPLINE_TIME[100] = 1.0f;
            fArr2[100] = 1.0f;
        }

        public SplineOverScroller(Context context, DvfsManager dvfsManager) {
            k.m(context, "context");
            k.m(dvfsManager, "dvfsManager");
            this.dvfsManager = dvfsManager;
            this.flingFriction = ViewConfiguration.getScrollFriction();
            this.finished = true;
            this.physicalCoeff = context.getResources().getDisplayMetrics().density * 160.0f * 386.0878f * 0.84f;
        }

        private final void adjustDuration(int i6, int i10, int i11) {
            float fAbs = Math.abs((i11 - i6) / (i10 - i6));
            float f10 = 100;
            int i12 = (int) (f10 * fAbs);
            if (i12 < 100) {
                float f11 = i12 / f10;
                int i13 = i12 + 1;
                float f12 = i13 / f10;
                float[] fArr = SPLINE_TIME;
                float f13 = fArr[i12];
                this.duration *= (int) com.honeyspace.ui.common.parser.a.c(fArr[i13], f13, (fAbs - f11) / (f12 - f11), f13);
            }
        }

        private final void fitOnBounceCurve(int i6, int i10, int i11) {
            float f10 = this.deceleration;
            float f11 = (-i11) / f10;
            float f12 = i11;
            float fSqrt = (float) Math.sqrt((((double) ((((f12 * f12) / 2.0f) / Math.abs(f10)) + Math.abs(i10 - i6))) * 2.0d) / ((double) Math.abs(this.deceleration)));
            this.startTime -= (long) ((int) ((fSqrt - f11) * 1000.0f));
            this.start = i10;
            this.currentPosition = i10;
            this.velocity = (int) ((-this.deceleration) * fSqrt);
        }

        private final double getSplineDeceleration(int i6) {
            return Math.log((INFLEXION * Math.abs(i6)) / (this.flingFriction * this.physicalCoeff));
        }

        private final double getSplineFlingDistance(int i6) {
            double splineDeceleration = getSplineDeceleration(i6);
            float f10 = DECELERATION_RATE;
            return Math.exp((((double) f10) / (((double) f10) - 1.0d)) * splineDeceleration) * ((double) (this.flingFriction * this.physicalCoeff));
        }

        private final void onEdgeReached() {
            int i6 = this.velocity;
            float f10 = i6 * i6;
            float fAbs = f10 / (Math.abs(this.deceleration) * 2.0f);
            float fSignum = Math.signum(this.velocity);
            int i10 = this.over;
            if (fAbs > i10) {
                this.deceleration = ((-fSignum) * f10) / (i10 * 2.0f);
                fAbs = i10;
            }
            this.over = (int) fAbs;
            this.state = 2;
            int i11 = this.start;
            int i12 = this.velocity;
            if (i12 <= 0) {
                fAbs = -fAbs;
            }
            this.f9final = i11 + ((int) fAbs);
            this.duration = -((int) ((i12 * 1000.0f) / this.deceleration));
        }

        private final void startAfterEdge(int i6, int i10, int i11, int i12) {
            if (i6 > i10 && i6 < i11) {
                this.finished = true;
                return;
            }
            boolean z2 = i6 > i11;
            int i13 = z2 ? i11 : i10;
            int i14 = i6 - i13;
            if (i14 * i12 >= 0) {
                startBounceAfterEdge(i6, i13, i12);
            } else if (getSplineFlingDistance(i12) > Math.abs(i14)) {
                fling(i6, i12, z2 ? i10 : i6, z2 ? i6 : i11, this.over);
            } else {
                startSpringback(i6, i13);
            }
        }

        private final void startBounceAfterEdge(int i6, int i10, int i11) {
            this.deceleration = Companion.getDeceleration(i11 == 0 ? i6 - i10 : i11);
            fitOnBounceCurve(i6, i10, i11);
            onEdgeReached();
        }

        private final void startSpringback(int i6, int i10) {
            this.finished = false;
            this.state = 1;
            this.start = i6;
            this.currentPosition = i6;
            this.f9final = i10;
            int i11 = i6 - i10;
            this.deceleration = Companion.getDeceleration(i11);
            this.velocity = -i11;
            this.over = Math.abs(i11);
            this.duration = (int) (Math.sqrt((((double) i11) * (-2.0d)) / ((double) this.deceleration)) * 1000.0d);
        }

        public final boolean continueWhenFinished() {
            int i6 = this.state;
            if (i6 != 0) {
                if (i6 == 1) {
                    return false;
                }
                if (i6 == 2) {
                    this.startTime += (long) this.duration;
                    startSpringback(this.f9final, this.start);
                }
            } else {
                if (this.duration >= this.splineDuration) {
                    return false;
                }
                int i10 = this.f9final;
                this.start = i10;
                this.currentPosition = i10;
                int i11 = (int) this.currVelocity;
                this.velocity = i11;
                this.deceleration = Companion.getDeceleration(i11);
                this.startTime += (long) this.duration;
                onEdgeReached();
            }
            update();
            return true;
        }

        public final void finish() {
            this.currentPosition = this.f9final;
            this.finished = true;
            this.dvfsManager.releasePageSwipe();
        }

        public final void fling(int i6, int i10, int i11, int i12, int i13) {
            double splineFlingDistance;
            this.over = i13;
            this.finished = false;
            this.velocity = i10;
            float f10 = i10;
            this.currVelocity = f10;
            this.splineDuration = 0;
            this.duration = 0;
            this.startTime = AnimationUtils.currentAnimationTimeMillis();
            this.start = i6;
            this.currentPosition = i6;
            if (i6 > i12 || i6 < i11) {
                startAfterEdge(i6, i11, i12, i10);
                return;
            }
            this.state = 0;
            if (i10 != 0) {
                this.duration = this.splineDuration;
                splineFlingDistance = getSplineFlingDistance(i10);
            } else {
                splineFlingDistance = 0.0d;
            }
            int iSignum = (int) (splineFlingDistance * ((double) Math.signum(f10)));
            this.splineDistance = iSignum;
            int i14 = iSignum + i6;
            this.f9final = i14;
            if (i14 < i11) {
                adjustDuration(i6, i14, i11);
                this.f9final = i11;
            }
            int i15 = this.f9final;
            if (i15 > i12) {
                adjustDuration(i6, i15, i12);
                this.f9final = i12;
            }
        }

        public final int getCurrentPosition() {
            return this.currentPosition;
        }

        public final int getDuration() {
            return this.duration;
        }

        public final int getFinal() {
            return this.f9final;
        }

        public final boolean getFinished() {
            return this.finished;
        }

        public final long getStartTime() {
            return this.startTime;
        }

        public final void setCurrentPosition(int i6) {
            this.currentPosition = i6;
        }

        public final void setDuration(int i6) {
            this.duration = i6;
        }

        public final void setFinal(int i6) {
            this.f9final = i6;
        }

        public final void setFinished(boolean z2) {
            this.finished = z2;
        }

        public final void setStartTime(long j10) {
            this.startTime = j10;
        }

        public final void startScroll(int i6, int i10, int i11) {
            this.finished = false;
            this.start = i6;
            this.currentPosition = i6;
            this.f9final = i6 + i10;
            this.startTime = AnimationUtils.currentAnimationTimeMillis();
            this.duration = i11;
            this.deceleration = 0.0f;
            this.velocity = 0;
        }

        public final boolean update() {
            float fC;
            float f10;
            double d3;
            long jCurrentAnimationTimeMillis = AnimationUtils.currentAnimationTimeMillis() - this.startTime;
            if (jCurrentAnimationTimeMillis == 0) {
                return this.duration > 0;
            }
            int i6 = this.duration;
            if (jCurrentAnimationTimeMillis > i6) {
                return false;
            }
            int i10 = this.state;
            if (i10 == 0) {
                int i11 = this.splineDuration;
                float f11 = jCurrentAnimationTimeMillis / i11;
                float f12 = 100;
                int i12 = (int) (f12 * f11);
                if (i12 < 100) {
                    float f13 = i12 / f12;
                    int i13 = i12 + 1;
                    float f14 = i13 / f12;
                    float[] fArr = SPLINE_POSITION;
                    float f15 = fArr[i12];
                    f10 = (fArr[i13] - f15) / (f14 - f13);
                    fC = com.honeyspace.ui.common.parser.a.c(f11, f13, f10, f15);
                } else {
                    fC = 1.0f;
                    f10 = 0.0f;
                }
                int i14 = this.splineDistance;
                this.currVelocity = ((f10 * i14) / i11) * 1000.0f;
                d3 = fC * i14;
            } else if (i10 == 1) {
                float f16 = jCurrentAnimationTimeMillis / i6;
                float f17 = f16 * f16;
                float fSignum = Math.signum(this.velocity);
                int i15 = this.over;
                this.currVelocity = ((-f16) + f17) * fSignum * i15 * 6.0f;
                d3 = ((3.0f * f17) - ((2.0f * f16) * f17)) * i15 * fSignum;
            } else if (i10 != 2) {
                d3 = 0.0d;
            } else {
                float f18 = jCurrentAnimationTimeMillis / 1000.0f;
                int i16 = this.velocity;
                float f19 = this.deceleration;
                this.currVelocity = (f19 * f18) + i16;
                d3 = (((f19 * f18) * f18) / 2.0f) + (i16 * f18);
            }
            this.currentPosition = this.start + ((int) Math.round(d3));
            return true;
        }

        public final void updateScroll(float f10) {
            int i6 = this.start;
            this.currentPosition = Math.round(f10 * (this.f9final - i6)) + i6;
        }
    }

    public OverScroller(Context context, Interpolator interpolator, DvfsManager dvfsManager) {
        k.m(context, "context");
        k.m(interpolator, "interpolator");
        k.m(dvfsManager, "dvfsManager");
        this.interpolator = interpolator;
        this.scrollerX = new SplineOverScroller(context, dvfsManager);
    }

    public final void abortAnimation() {
        this.scrollerX.finish();
    }

    public final boolean computeScrollOffset() {
        if (isFinished()) {
            return false;
        }
        int i6 = this.mode;
        if (i6 == 0) {
            long jCurrentAnimationTimeMillis = AnimationUtils.currentAnimationTimeMillis() - this.scrollerX.getStartTime();
            int duration = this.scrollerX.getDuration();
            if (jCurrentAnimationTimeMillis < duration) {
                this.scrollerX.updateScroll(this.interpolator.getInterpolation(jCurrentAnimationTimeMillis / duration));
            } else {
                abortAnimation();
            }
        } else if (i6 == 1 && !this.scrollerX.getFinished() && !this.scrollerX.update() && !this.scrollerX.continueWhenFinished()) {
            this.scrollerX.finish();
        }
        return true;
    }

    public final void forceFinished(boolean z2) {
        this.scrollerX.setFinished(z2);
    }

    public final int getCurrX() {
        return this.scrollerX.getCurrentPosition();
    }

    public final int getDuration() {
        return this.scrollerX.getDuration();
    }

    public final boolean isFinished() {
        return this.scrollerX.getFinished();
    }

    public final void setCurrX(int i6) {
        this.scrollerX.setCurrentPosition(i6);
    }

    public final void startScroll(int i6, int i10) {
        startScroll(i6, i10, 250);
    }

    public final void startScroll(int i6, int i10, int i11) {
        this.mode = 0;
        this.scrollerX.startScroll(i6, i10, i11);
    }
}
