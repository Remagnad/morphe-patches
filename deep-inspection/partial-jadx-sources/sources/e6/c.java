package e6;

import android.animation.Animator;
import android.animation.AnimatorInflater;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.TimeInterpolator;
import android.content.Context;
import android.content.res.TypedArray;
import android.util.Log;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.DecelerateInterpolator;
import androidx.collection.k;
import com.honeyspace.common.constants.ParserConstants;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final k f9225a = new k();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final k f9226b = new k();

    public static c a(Context context, TypedArray typedArray, int i6) {
        int resourceId;
        if (!typedArray.hasValue(i6) || (resourceId = typedArray.getResourceId(i6, 0)) == 0) {
            return null;
        }
        return b(context, resourceId);
    }

    public static c b(Context context, int i6) {
        try {
            Animator animatorLoadAnimator = AnimatorInflater.loadAnimator(context, i6);
            if (animatorLoadAnimator instanceof AnimatorSet) {
                return c(((AnimatorSet) animatorLoadAnimator).getChildAnimations());
            }
            if (animatorLoadAnimator == null) {
                return null;
            }
            ArrayList arrayList = new ArrayList();
            arrayList.add(animatorLoadAnimator);
            return c(arrayList);
        } catch (Exception e3) {
            Log.w("MotionSpec", "Can't load animation resource ID #0x" + Integer.toHexString(i6), e3);
            return null;
        }
    }

    public static c c(ArrayList arrayList) {
        c cVar = new c();
        int size = arrayList.size();
        for (int i6 = 0; i6 < size; i6++) {
            Animator animator = (Animator) arrayList.get(i6);
            if (!(animator instanceof ObjectAnimator)) {
                throw new IllegalArgumentException("Animator must be an ObjectAnimator: " + animator);
            }
            ObjectAnimator objectAnimator = (ObjectAnimator) animator;
            cVar.f9226b.put(objectAnimator.getPropertyName(), objectAnimator.getValues());
            String propertyName = objectAnimator.getPropertyName();
            long startDelay = objectAnimator.getStartDelay();
            long duration = objectAnimator.getDuration();
            TimeInterpolator interpolator = objectAnimator.getInterpolator();
            if ((interpolator instanceof AccelerateDecelerateInterpolator) || interpolator == null) {
                interpolator = a.f9220b;
            } else if (interpolator instanceof AccelerateInterpolator) {
                interpolator = a.f9221c;
            } else if (interpolator instanceof DecelerateInterpolator) {
                interpolator = a.f9222d;
            }
            d dVar = new d(startDelay, duration, interpolator);
            dVar.f9230d = objectAnimator.getRepeatCount();
            dVar.f9231e = objectAnimator.getRepeatMode();
            cVar.f9225a.put(propertyName, dVar);
        }
        return cVar;
    }

    public final d d(String str) {
        k kVar = this.f9225a;
        if (kVar.get(str) != null) {
            return (d) kVar.get(str);
        }
        throw new IllegalArgumentException();
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof c) {
            return this.f9225a.equals(((c) obj).f9225a);
        }
        return false;
    }

    public final int hashCode() {
        return this.f9225a.hashCode();
    }

    public final String toString() {
        return ParserConstants.NEW_LINE + c.class.getName() + '{' + Integer.toHexString(System.identityHashCode(this)) + " timings: " + this.f9225a + "}\n";
    }
}
