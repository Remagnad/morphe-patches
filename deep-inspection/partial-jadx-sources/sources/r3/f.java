package r3;

import android.animation.Animator;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.TypeConverter;
import android.graphics.PointF;
import android.graphics.Rect;
import android.view.View;
import android.view.ViewGroup;
import androidx.appcompat.widget.d4;
import com.honeyspace.common.log.SALoggingUtils;
import java.util.HashMap;
import java.util.WeakHashMap;
import y0.n0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class f extends r {
    public static final String[] D = {"android:changeBounds:bounds", "android:changeBounds:clip", "android:changeBounds:parent", "android:changeBounds:windowX", "android:changeBounds:windowY"};
    public static final d4 E;
    public static final d4 F;
    public static final d4 G;
    public static final d4 H;
    public static final d4 I;

    static {
        new b(0);
        E = new d4(PointF.class, "topLeft", 1);
        F = new d4(PointF.class, "bottomRight", 2);
        G = new d4(PointF.class, "bottomRight", 3);
        H = new d4(PointF.class, "topLeft", 4);
        I = new d4(PointF.class, SALoggingUtils.SA_POSITION, 5);
    }

    public final void I(x xVar) {
        WeakHashMap weakHashMap = y0.f25901a;
        View view = xVar.f21184b;
        if (!n0.c(view) && view.getWidth() == 0 && view.getHeight() == 0) {
            return;
        }
        HashMap map = xVar.f21183a;
        map.put("android:changeBounds:bounds", new Rect(view.getLeft(), view.getTop(), view.getRight(), view.getBottom()));
        map.put("android:changeBounds:parent", view.getParent());
    }

    @Override // r3.r
    public final void e(x xVar) {
        I(xVar);
    }

    @Override // r3.r
    public final void h(x xVar) {
        I(xVar);
    }

    @Override // r3.r
    public final Animator l(ViewGroup viewGroup, x xVar, x xVar2) {
        int i6;
        f fVar;
        Animator animatorOfObject;
        if (xVar == null || xVar2 == null) {
            return null;
        }
        HashMap map = xVar.f21183a;
        HashMap map2 = xVar2.f21183a;
        ViewGroup viewGroup2 = (ViewGroup) map.get("android:changeBounds:parent");
        ViewGroup viewGroup3 = (ViewGroup) map2.get("android:changeBounds:parent");
        if (viewGroup2 == null || viewGroup3 == null) {
            return null;
        }
        Rect rect = (Rect) map.get("android:changeBounds:bounds");
        Rect rect2 = (Rect) map2.get("android:changeBounds:bounds");
        int i10 = rect.left;
        int i11 = rect2.left;
        int i12 = rect.top;
        int i13 = rect2.top;
        int i14 = rect.right;
        int i15 = rect2.right;
        int i16 = rect.bottom;
        int i17 = rect2.bottom;
        int i18 = i14 - i10;
        int i19 = i16 - i12;
        int i20 = i15 - i11;
        int i21 = i17 - i13;
        Rect rect3 = (Rect) map.get("android:changeBounds:clip");
        Rect rect4 = (Rect) map2.get("android:changeBounds:clip");
        if ((i18 == 0 || i19 == 0) && (i20 == 0 || i21 == 0)) {
            i6 = 0;
        } else {
            i6 = (i10 == i11 && i12 == i13) ? 0 : 1;
            if (i14 != i15 || i16 != i17) {
                i6++;
            }
        }
        if ((rect3 != null && !rect3.equals(rect4)) || (rect3 == null && rect4 != null)) {
            i6++;
        }
        int i22 = i6;
        if (i22 <= 0) {
            return null;
        }
        d4 d4Var = y.f21186a;
        View view = xVar2.f21184b;
        view.setLeftTopRightBottom(i10, i12, i14, i16);
        if (i22 != 2) {
            fVar = this;
            if (i10 == i11 && i12 == i13) {
                fVar.f21176z.getClass();
                animatorOfObject = ObjectAnimator.ofObject(view, G, (TypeConverter) null, e2.b.d(i14, i16, i15, i17));
            } else {
                fVar.f21176z.getClass();
                animatorOfObject = ObjectAnimator.ofObject(view, H, (TypeConverter) null, e2.b.d(i10, i12, i11, i13));
            }
        } else if (i18 == i20 && i19 == i21) {
            fVar = this;
            fVar.f21176z.getClass();
            animatorOfObject = ObjectAnimator.ofObject(view, I, (TypeConverter) null, e2.b.d(i10, i12, i11, i13));
        } else {
            fVar = this;
            e eVar = new e(view);
            fVar.f21176z.getClass();
            ObjectAnimator objectAnimatorOfObject = ObjectAnimator.ofObject(eVar, E, (TypeConverter) null, e2.b.d(i10, i12, i11, i13));
            fVar.f21176z.getClass();
            ObjectAnimator objectAnimatorOfObject2 = ObjectAnimator.ofObject(eVar, F, (TypeConverter) null, e2.b.d(i14, i16, i15, i17));
            AnimatorSet animatorSet = new AnimatorSet();
            animatorSet.playTogether(objectAnimatorOfObject, objectAnimatorOfObject2);
            animatorSet.addListener(new c(eVar));
            animatorOfObject = animatorSet;
        }
        if (view.getParent() instanceof ViewGroup) {
            ViewGroup viewGroup4 = (ViewGroup) view.getParent();
            viewGroup4.suppressLayout(true);
            fVar.a(new d(viewGroup4));
        }
        return animatorOfObject;
    }

    @Override // r3.r
    public final String[] q() {
        return D;
    }
}
