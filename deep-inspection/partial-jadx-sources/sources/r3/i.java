package r3;

import android.animation.Animator;
import android.animation.ObjectAnimator;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Picture;
import android.graphics.RectF;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import androidx.appcompat.widget.d4;
import com.sec.android.app.launcher.R;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final class i extends r {
    public static final String[] E = {"android:visibility:visibility", "android:visibility:parent"};
    public int D;

    public i() {
        this.D = 3;
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0052  */
    /* JADX WARN: Code duplicated, block: B:7:0x002f  */
    public static g0 K(x xVar, x xVar2) {
        g0 g0Var = new g0();
        g0Var.f21130a = false;
        g0Var.f21131b = false;
        if (xVar != null) {
            HashMap map = xVar.f21183a;
            if (map.containsKey("android:visibility:visibility")) {
                g0Var.f21132c = ((Integer) map.get("android:visibility:visibility")).intValue();
                g0Var.f21134e = (ViewGroup) map.get("android:visibility:parent");
            } else {
                g0Var.f21132c = -1;
                g0Var.f21134e = null;
            }
        } else {
            g0Var.f21132c = -1;
            g0Var.f21134e = null;
        }
        if (xVar2 != null) {
            HashMap map2 = xVar2.f21183a;
            if (map2.containsKey("android:visibility:visibility")) {
                g0Var.f21133d = ((Integer) map2.get("android:visibility:visibility")).intValue();
                g0Var.f21135f = (ViewGroup) map2.get("android:visibility:parent");
            } else {
                g0Var.f21133d = -1;
                g0Var.f21135f = null;
            }
        } else {
            g0Var.f21133d = -1;
            g0Var.f21135f = null;
        }
        if (xVar != null && xVar2 != null) {
            int i6 = g0Var.f21132c;
            int i10 = g0Var.f21133d;
            if (i6 != i10 || g0Var.f21134e != g0Var.f21135f) {
                if (i6 != i10) {
                    if (i6 == 0) {
                        g0Var.f21131b = false;
                        g0Var.f21130a = true;
                    } else if (i10 == 0) {
                        g0Var.f21131b = true;
                        g0Var.f21130a = true;
                    }
                } else if (g0Var.f21135f == null) {
                    g0Var.f21131b = false;
                    g0Var.f21130a = true;
                } else if (g0Var.f21134e == null) {
                    g0Var.f21131b = true;
                    g0Var.f21130a = true;
                }
            }
        } else if (xVar == null && g0Var.f21133d == 0) {
            g0Var.f21131b = true;
            g0Var.f21130a = true;
        } else if (xVar2 == null && g0Var.f21132c == 0) {
            g0Var.f21131b = false;
            g0Var.f21130a = true;
        }
        return g0Var;
    }

    public final void I(x xVar) {
        View view = xVar.f21184b;
        int visibility = view.getVisibility();
        HashMap map = xVar.f21183a;
        map.put("android:visibility:visibility", Integer.valueOf(visibility));
        map.put("android:visibility:parent", view.getParent());
        int[] iArr = new int[2];
        view.getLocationOnScreen(iArr);
        map.put("android:visibility:screenLocation", iArr);
    }

    public final ObjectAnimator J(View view, float f10, float f11) {
        if (f10 == f11) {
            return null;
        }
        d4 d4Var = y.f21186a;
        view.setTransitionAlpha(f10);
        ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(view, y.f21186a, f11);
        objectAnimatorOfFloat.addListener(new h(view));
        a(new g(0, this, view));
        return objectAnimatorOfFloat;
    }

    @Override // r3.r
    public final void e(x xVar) {
        I(xVar);
    }

    @Override // r3.r
    public final void h(x xVar) {
        I(xVar);
        HashMap map = xVar.f21183a;
        d4 d4Var = y.f21186a;
        map.put("android:fade:transitionAlpha", Float.valueOf(xVar.f21184b.getTransitionAlpha()));
    }

    /* JADX WARN: Code duplicated, block: B:53:0x00a8  */
    /* JADX WARN: Code duplicated, block: B:77:0x01c5  */
    /* JADX WARN: Code duplicated, block: B:84:0x01f5  */
    /* JADX WARN: Code restructure failed: missing block: B:17:0x0044, code lost:
    
        if (K(o(r3, false), r(r3, false)).f21130a != false) goto L109;
     */
    @Override // r3.r
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final Animator l(ViewGroup viewGroup, x xVar, x xVar2) {
        boolean z2;
        x xVar3;
        View view;
        float f10;
        int i6;
        ViewGroup viewGroup2;
        Bitmap bitmapCreateBitmap;
        ObjectAnimator objectAnimatorJ;
        float f11;
        float fFloatValue;
        Float f12;
        g0 g0VarK = K(xVar, xVar2);
        if (g0VarK.f21130a && (g0VarK.f21134e != null || g0VarK.f21135f != null)) {
            boolean z3 = true;
            String str = "android:fade:transitionAlpha";
            if (!g0VarK.f21131b) {
                int i10 = g0VarK.f21133d;
                if ((this.D & 2) == 2 && xVar != null) {
                    View view2 = xVar2 != null ? xVar2.f21184b : null;
                    View view3 = xVar.f21184b;
                    View view4 = (View) view3.getTag(R.id.save_overlay_view);
                    if (view4 != null) {
                        xVar3 = xVar;
                        i10 = i10;
                        str = "android:fade:transitionAlpha";
                        f10 = 1.0f;
                        view = null;
                    } else {
                        if (view2 == null || view2.getParent() == null) {
                            if (view2 != null) {
                                view4 = view2;
                                view2 = null;
                                z2 = false;
                            } else {
                                z2 = true;
                                view2 = null;
                                view4 = null;
                            }
                        } else if (i10 == 4 || view3 == view2) {
                            view4 = null;
                            z2 = false;
                        } else {
                            z2 = true;
                            view2 = null;
                            view4 = null;
                        }
                        if (!z2) {
                            str = "android:fade:transitionAlpha";
                        } else if (view3.getParent() == null) {
                            view4 = view3;
                            str = "android:fade:transitionAlpha";
                        } else if (view3.getParent() instanceof View) {
                            View view5 = (View) view3.getParent();
                            if (K(r(view5, true), o(view5, true)).f21130a) {
                                view2 = view2;
                                i10 = i10;
                                str = "android:fade:transitionAlpha";
                                int id2 = view5.getId();
                                if (view5.getParent() == null && id2 != -1) {
                                    viewGroup.findViewById(id2);
                                }
                            } else {
                                Matrix matrix = new Matrix();
                                matrix.setTranslate(-view5.getScrollX(), -view5.getScrollY());
                                d4 d4Var = y.f21186a;
                                view3.transformMatrixToGlobal(matrix);
                                viewGroup.transformMatrixToLocal(matrix);
                                RectF rectF = new RectF(0.0f, 0.0f, view3.getWidth(), view3.getHeight());
                                matrix.mapRect(rectF);
                                int iRound = Math.round(rectF.left);
                                int iRound2 = Math.round(rectF.top);
                                int iRound3 = Math.round(rectF.right);
                                int iRound4 = Math.round(rectF.bottom);
                                ImageView imageView = new ImageView(view3.getContext());
                                imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
                                boolean z9 = !view3.isAttachedToWindow();
                                boolean zIsAttachedToWindow = viewGroup.isAttachedToWindow();
                                if (z9) {
                                    if (zIsAttachedToWindow) {
                                        viewGroup2 = (ViewGroup) view3.getParent();
                                        int iIndexOfChild = viewGroup2.indexOfChild(view3);
                                        viewGroup.getOverlay().add(view3);
                                        i6 = iIndexOfChild;
                                    } else {
                                        view2 = view2;
                                        i10 = i10;
                                        str = "android:fade:transitionAlpha";
                                        bitmapCreateBitmap = null;
                                    }
                                    if (bitmapCreateBitmap != null) {
                                        imageView.setImageBitmap(bitmapCreateBitmap);
                                    }
                                    imageView.measure(View.MeasureSpec.makeMeasureSpec(iRound3 - iRound, 1073741824), View.MeasureSpec.makeMeasureSpec(iRound4 - iRound2, 1073741824));
                                    imageView.layout(iRound, iRound2, iRound3, iRound4);
                                    view4 = imageView;
                                } else {
                                    i6 = 0;
                                    viewGroup2 = null;
                                }
                                i10 = i10;
                                int iRound5 = Math.round(rectF.width());
                                int iRound6 = Math.round(rectF.height());
                                if (iRound5 <= 0 || iRound6 <= 0) {
                                    bitmapCreateBitmap = null;
                                } else {
                                    float fMin = Math.min(1.0f, 1048576.0f / (iRound5 * iRound6));
                                    int iRound7 = Math.round(iRound5 * fMin);
                                    int iRound8 = Math.round(iRound6 * fMin);
                                    matrix.postTranslate(-rectF.left, -rectF.top);
                                    matrix.postScale(fMin, fMin);
                                    Picture picture = new Picture();
                                    Canvas canvasBeginRecording = picture.beginRecording(iRound7, iRound8);
                                    canvasBeginRecording.concat(matrix);
                                    view3.draw(canvasBeginRecording);
                                    picture.endRecording();
                                    bitmapCreateBitmap = Bitmap.createBitmap(picture);
                                }
                                if (z9) {
                                    viewGroup.getOverlay().remove(view3);
                                    viewGroup2.addView(view3, i6);
                                }
                                if (bitmapCreateBitmap != null) {
                                    imageView.setImageBitmap(bitmapCreateBitmap);
                                }
                                imageView.measure(View.MeasureSpec.makeMeasureSpec(iRound3 - iRound, 1073741824), View.MeasureSpec.makeMeasureSpec(iRound4 - iRound2, 1073741824));
                                imageView.layout(iRound, iRound2, iRound3, iRound4);
                                view4 = imageView;
                            }
                        } else {
                            str = "android:fade:transitionAlpha";
                        }
                        xVar3 = xVar;
                        view = view2;
                        f10 = 1.0f;
                        z3 = false;
                    }
                    HashMap map = xVar3.f21183a;
                    if (view4 != null) {
                        if (!z3) {
                            int[] iArr = (int[]) map.get("android:visibility:screenLocation");
                            int i11 = iArr[0];
                            int i12 = iArr[1];
                            int[] iArr2 = new int[2];
                            viewGroup.getLocationOnScreen(iArr2);
                            view4.offsetLeftAndRight((i11 - iArr2[0]) - view4.getLeft());
                            view4.offsetTopAndBottom((i12 - iArr2[1]) - view4.getTop());
                            viewGroup.getOverlay().add(view4);
                        }
                        d4 d4Var2 = y.f21186a;
                        Float f13 = (Float) map.get(str);
                        if (f13 != null) {
                            fFloatValue = f13.floatValue();
                            f11 = 0.0f;
                        } else {
                            f11 = 0.0f;
                            fFloatValue = f10;
                        }
                        objectAnimatorJ = J(view4, fFloatValue, f11);
                        if (!z3) {
                            if (objectAnimatorJ == null) {
                                viewGroup.getOverlay().remove(view4);
                            } else {
                                view3.setTag(R.id.save_overlay_view, view4);
                                a(new e0(this, viewGroup, view4, view3));
                            }
                        }
                    } else {
                        String str2 = str;
                        if (view != null) {
                            int visibility = view.getVisibility();
                            d4 d4Var3 = y.f21186a;
                            view.setTransitionVisibility(0);
                            Float f14 = (Float) map.get(str2);
                            objectAnimatorJ = J(view, f14 != null ? f14.floatValue() : f10, 0.0f);
                            if (objectAnimatorJ != null) {
                                f0 f0Var = new f0(view, i10);
                                objectAnimatorJ.addListener(f0Var);
                                objectAnimatorJ.addPauseListener(f0Var);
                                a(f0Var);
                            } else {
                                view.setTransitionVisibility(visibility);
                            }
                        }
                    }
                    return objectAnimatorJ;
                }
            } else if ((this.D & 1) == 1 && xVar2 != null) {
                View view6 = xVar2.f21184b;
                if (xVar == null) {
                    View view7 = (View) view6.getParent();
                }
                float fFloatValue2 = (xVar == null || (f12 = (Float) xVar.f21183a.get("android:fade:transitionAlpha")) == null) ? 0.0f : f12.floatValue();
                objectAnimatorJ = J(view6, fFloatValue2 != 1.0f ? fFloatValue2 : 0.0f, 1.0f);
                return objectAnimatorJ;
            }
        }
        return null;
    }

    @Override // r3.r
    public final /* bridge */ /* synthetic */ String[] q() {
        return E;
    }

    @Override // r3.r
    public final boolean s(x xVar, x xVar2) {
        if ((xVar != null || xVar2 != null) && (xVar == null || xVar2 == null || xVar2.f21183a.containsKey("android:visibility:visibility") == xVar.f21183a.containsKey("android:visibility:visibility"))) {
            g0 g0VarK = K(xVar, xVar2);
            if (g0VarK.f21130a && (g0VarK.f21132c == 0 || g0VarK.f21133d == 0)) {
                return true;
            }
        }
        return false;
    }

    public i(int i6) {
        this.D = 3;
        if ((i6 & (-4)) == 0) {
            this.D = i6;
            return;
        }
        throw new IllegalArgumentException("Only MODE_IN and MODE_OUT flags are allowed");
    }
}
