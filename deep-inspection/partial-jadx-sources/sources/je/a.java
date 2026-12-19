package je;

import android.animation.TimeInterpolator;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class a implements TimeInterpolator {
    @Override // android.animation.TimeInterpolator
    public final float getInterpolation(float f10) {
        return ((-((float) Math.cos(((double) f10) * 3.141592653589793d))) / 2.0f) + 0.5f;
    }
}
