package androidx.appcompat.widget;

import android.graphics.PointF;
import android.graphics.Rect;
import android.util.Property;
import android.view.View;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class d4 extends Property {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1016a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ d4(Class cls, String str, int i6) {
        super(cls, str);
        this.f1016a = i6;
    }

    public final Float a(View view) {
        switch (this.f1016a) {
            case 6:
                d4 d4Var = r3.y.f21186a;
                return Float.valueOf(view.getTransitionAlpha());
            case 7:
            default:
                WeakHashMap weakHashMap = y0.y0.f25901a;
                return Float.valueOf(y0.l0.e(view));
            case 8:
                return Float.valueOf(view.getLayoutParams().width);
            case 9:
                return Float.valueOf(view.getLayoutParams().height);
            case 10:
                WeakHashMap weakHashMap2 = y0.y0.f25901a;
                return Float.valueOf(y0.l0.f(view));
        }
    }

    public final void b(View view, PointF pointF) {
        switch (this.f1016a) {
            case 3:
                int left = view.getLeft();
                int top = view.getTop();
                int iRound = Math.round(pointF.x);
                int iRound2 = Math.round(pointF.y);
                d4 d4Var = r3.y.f21186a;
                view.setLeftTopRightBottom(left, top, iRound, iRound2);
                break;
            case 4:
                int iRound3 = Math.round(pointF.x);
                int iRound4 = Math.round(pointF.y);
                int right = view.getRight();
                int bottom = view.getBottom();
                d4 d4Var2 = r3.y.f21186a;
                view.setLeftTopRightBottom(iRound3, iRound4, right, bottom);
                break;
            default:
                int iRound5 = Math.round(pointF.x);
                int iRound6 = Math.round(pointF.y);
                int width = view.getWidth() + iRound5;
                int height = view.getHeight() + iRound6;
                d4 d4Var3 = r3.y.f21186a;
                view.setLeftTopRightBottom(iRound5, iRound6, width, height);
                break;
        }
    }

    public final void c(View view, Float f10) {
        switch (this.f1016a) {
            case 6:
                float fFloatValue = f10.floatValue();
                d4 d4Var = r3.y.f21186a;
                view.setTransitionAlpha(fFloatValue);
                break;
            case 7:
            default:
                WeakHashMap weakHashMap = y0.y0.f25901a;
                y0.l0.k(view, y0.l0.f(view), view.getPaddingTop(), f10.intValue(), view.getPaddingBottom());
                break;
            case 8:
                view.getLayoutParams().width = f10.intValue();
                view.requestLayout();
                break;
            case 9:
                view.getLayoutParams().height = f10.intValue();
                view.requestLayout();
                break;
            case 10:
                int iIntValue = f10.intValue();
                int paddingTop = view.getPaddingTop();
                WeakHashMap weakHashMap2 = y0.y0.f25901a;
                y0.l0.k(view, iIntValue, paddingTop, y0.l0.e(view), view.getPaddingBottom());
                break;
        }
    }

    public final void d(r3.e eVar, PointF pointF) {
        switch (this.f1016a) {
            case 1:
                eVar.getClass();
                eVar.f21110a = Math.round(pointF.x);
                int iRound = Math.round(pointF.y);
                eVar.f21111b = iRound;
                int i6 = eVar.f21115f + 1;
                eVar.f21115f = i6;
                if (i6 == eVar.f21116g) {
                    int i10 = eVar.f21110a;
                    int i11 = eVar.f21112c;
                    int i12 = eVar.f21113d;
                    d4 d4Var = r3.y.f21186a;
                    eVar.f21114e.setLeftTopRightBottom(i10, iRound, i11, i12);
                    eVar.f21115f = 0;
                    eVar.f21116g = 0;
                }
                break;
            default:
                eVar.getClass();
                eVar.f21112c = Math.round(pointF.x);
                int iRound2 = Math.round(pointF.y);
                eVar.f21113d = iRound2;
                int i13 = eVar.f21116g + 1;
                eVar.f21116g = i13;
                if (eVar.f21115f == i13) {
                    int i14 = eVar.f21110a;
                    int i15 = eVar.f21111b;
                    int i16 = eVar.f21112c;
                    d4 d4Var2 = r3.y.f21186a;
                    eVar.f21114e.setLeftTopRightBottom(i14, i15, i16, iRound2);
                    eVar.f21115f = 0;
                    eVar.f21116g = 0;
                }
                break;
        }
    }

    @Override // android.util.Property
    public final Object get(Object obj) {
        switch (this.f1016a) {
            case 0:
                return Float.valueOf(((SwitchCompat) obj).E);
            case 1:
                return null;
            case 2:
                return null;
            case 3:
                return null;
            case 4:
                return null;
            case 5:
                return null;
            case 6:
                return a((View) obj);
            case 7:
                WeakHashMap weakHashMap = y0.y0.f25901a;
                return y0.m0.a((View) obj);
            case 8:
                return a((View) obj);
            case 9:
                return a((View) obj);
            case 10:
                return a((View) obj);
            default:
                return a((View) obj);
        }
    }

    @Override // android.util.Property
    public final void set(Object obj, Object obj2) {
        switch (this.f1016a) {
            case 0:
                ((SwitchCompat) obj).setThumbPosition(((Float) obj2).floatValue());
                break;
            case 1:
                d((r3.e) obj, (PointF) obj2);
                break;
            case 2:
                d((r3.e) obj, (PointF) obj2);
                break;
            case 3:
                b((View) obj, (PointF) obj2);
                break;
            case 4:
                b((View) obj, (PointF) obj2);
                break;
            case 5:
                b((View) obj, (PointF) obj2);
                break;
            case 6:
                c((View) obj, (Float) obj2);
                break;
            case 7:
                WeakHashMap weakHashMap = y0.y0.f25901a;
                y0.m0.c((View) obj, (Rect) obj2);
                break;
            case 8:
                c((View) obj, (Float) obj2);
                break;
            case 9:
                c((View) obj, (Float) obj2);
                break;
            case 10:
                c((View) obj, (Float) obj2);
                break;
            default:
                c((View) obj, (Float) obj2);
                break;
        }
    }
}
