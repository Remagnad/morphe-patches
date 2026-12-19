package x6;

import android.R;
import android.accessibilityservice.AccessibilityServiceInfo;
import android.animation.ValueAnimator;
import android.os.Handler;
import android.os.Message;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityManager;
import android.view.animation.AnimationUtils;
import com.google.android.material.snackbar.BaseTransientBottomBar$Behavior;
import java.util.List;
import java.util.WeakHashMap;
import y0.n0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class f implements Handler.Callback {
    /* JADX WARN: Code duplicated, block: B:25:0x00a3  */
    @Override // android.os.Handler.Callback
    public final boolean handleMessage(Message message) {
        List<AccessibilityServiceInfo> enabledAccessibilityServiceList;
        int i6 = message.what;
        int height = 0;
        int i10 = 1;
        if (i6 != 0) {
            if (i6 != 1) {
                return false;
            }
            m mVar = (m) message.obj;
            int i11 = message.arg1;
            AccessibilityManager accessibilityManager = mVar.f25213o;
            if (accessibilityManager == null || ((enabledAccessibilityServiceList = accessibilityManager.getEnabledAccessibilityServiceList(1)) != null && enabledAccessibilityServiceList.isEmpty())) {
                l lVar = mVar.f25201c;
                if (lVar.getVisibility() != 0) {
                    mVar.c(i11);
                } else if (lVar.getAnimationMode() == 1) {
                    ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(1.0f, 0.0f);
                    valueAnimatorOfFloat.setInterpolator(e6.a.f9219a);
                    valueAnimatorOfFloat.addUpdateListener(new b(mVar, 0));
                    valueAnimatorOfFloat.setInterpolator(AnimationUtils.loadInterpolator(mVar.f25200b, R.interpolator.accelerate_quad));
                    valueAnimatorOfFloat.setDuration(500L);
                    valueAnimatorOfFloat.addListener(new a(mVar, i11, height));
                    valueAnimatorOfFloat.start();
                } else {
                    ValueAnimator valueAnimator = new ValueAnimator();
                    int[] iArr = new int[2];
                    iArr[0] = 0;
                    int height2 = lVar.getHeight();
                    ViewGroup.LayoutParams layoutParams = lVar.getLayoutParams();
                    if (layoutParams instanceof ViewGroup.MarginLayoutParams) {
                        height2 += ((ViewGroup.MarginLayoutParams) layoutParams).bottomMargin;
                    }
                    iArr[1] = height2;
                    valueAnimator.setIntValues(iArr);
                    valueAnimator.setInterpolator(e6.a.f9220b);
                    valueAnimator.setDuration(250L);
                    valueAnimator.addListener(new a(mVar, i11, i10));
                    valueAnimator.addUpdateListener(new e(mVar));
                    valueAnimator.start();
                }
            } else {
                mVar.c(i11);
            }
            return true;
        }
        m mVar2 = (m) message.obj;
        l lVar2 = mVar2.f25201c;
        if (lVar2.getParent() == null) {
            ViewGroup.LayoutParams layoutParams2 = lVar2.getLayoutParams();
            if (layoutParams2 instanceof k0.f) {
                k0.f fVar = (k0.f) layoutParams2;
                BaseTransientBottomBar$Behavior baseTransientBottomBar$Behavior = new BaseTransientBottomBar$Behavior();
                r6.c cVar = baseTransientBottomBar$Behavior.f5225i;
                cVar.getClass();
                cVar.f21244h = mVar2.f25214p;
                baseTransientBottomBar$Behavior.f5022b = new w6.f(i10, mVar2);
                fVar.b(baseTransientBottomBar$Behavior);
                if (mVar2.b() == null) {
                    fVar.f16004g = 80;
                }
            }
            lVar2.f25195q = true;
            ViewGroup viewGroup = mVar2.f25199a;
            viewGroup.addView(lVar2);
            lVar2.f25195q = false;
            if (mVar2.b() != null) {
                int[] iArr2 = new int[2];
                mVar2.b().getLocationOnScreen(iArr2);
                int i12 = iArr2[1];
                int[] iArr3 = new int[2];
                viewGroup.getLocationOnScreen(iArr3);
                height = (viewGroup.getHeight() + iArr3[1]) - i12;
            }
            if (height != mVar2.f25210l) {
                mVar2.f25210l = height;
                mVar2.f();
            }
            lVar2.setVisibility(4);
        }
        WeakHashMap weakHashMap = y0.f25901a;
        if (n0.c(lVar2)) {
            mVar2.e();
        } else {
            mVar2.f25211m = true;
        }
        return true;
    }
}
