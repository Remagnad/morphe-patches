package com.honeyspace.transition.floating;

import android.animation.FloatArrayEvaluator;
import android.animation.ValueAnimator;
import android.graphics.Path;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class b implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f6432e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ FloatArrayEvaluator f6433h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ float[] f6434i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ float[] f6435j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Path f6436k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ IconShape.PathShape f6437l;

    public /* synthetic */ b(FloatArrayEvaluator floatArrayEvaluator, float[] fArr, float[] fArr2, Path path, IconShape.PathShape pathShape, int i6) {
        this.f6432e = i6;
        this.f6433h = floatArrayEvaluator;
        this.f6434i = fArr;
        this.f6435j = fArr2;
        this.f6436k = path;
        this.f6437l = pathShape;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        int i6 = this.f6432e;
        IconShape.PathShape pathShape = this.f6437l;
        switch (i6) {
            case 0:
                IconShape.Circle.newUpdateListener$lambda$0(this.f6433h, this.f6434i, this.f6435j, this.f6436k, (IconShape.Circle) pathShape, valueAnimator);
                break;
            default:
                IconShape.TearDrop.newUpdateListener$lambda$0(this.f6433h, this.f6434i, this.f6435j, this.f6436k, (IconShape.TearDrop) pathShape, valueAnimator);
                break;
        }
    }
}
