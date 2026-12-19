package androidx.recyclerview.widget;

import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.util.Log;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewParent;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class n0 extends u1 implements z1 {
    public Rect B;
    public long C;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public float f3307d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f3308e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public float f3309f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public float f3310g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public float f3311h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public float f3312i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public float f3313j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public float f3314k;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final l0 f3316m;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f3318o;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f3320q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public RecyclerView f3321r;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public VelocityTracker f3323t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public ArrayList f3324u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public ArrayList f3325v;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public f.u0 f3327y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public m0 f3328z;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f3304a = new ArrayList();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final float[] f3305b = new float[2];

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public t2 f3306c = null;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f3315l = -1;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f3317n = 0;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final ArrayList f3319p = new ArrayList();

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final y f3322s = new y(1, this);
    public View w = null;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f3326x = -1;
    public final j0 A = new j0(this);

    public n0(l0 l0Var) {
        this.f3316m = l0Var;
    }

    public static boolean q(View view, float f10, float f11, float f12, float f13) {
        return f10 >= f12 && f10 <= f12 + ((float) view.getWidth()) && f11 >= f13 && f11 <= f13 + ((float) view.getHeight());
    }

    @Override // androidx.recyclerview.widget.z1
    public final void b(View view) {
        s(view);
        t2 childViewHolder = this.f3321r.getChildViewHolder(view);
        if (childViewHolder == null) {
            return;
        }
        t2 t2Var = this.f3306c;
        if (t2Var != null && childViewHolder == t2Var) {
            t(null, 0);
            return;
        }
        n(childViewHolder, false);
        if (this.f3304a.remove(childViewHolder.itemView)) {
            this.f3316m.a(this.f3321r, childViewHolder);
        }
    }

    @Override // androidx.recyclerview.widget.z1
    public final void c(View view) {
    }

    @Override // androidx.recyclerview.widget.u1
    public final void f(Rect rect, View view, RecyclerView recyclerView, p2 p2Var) {
        rect.setEmpty();
    }

    @Override // androidx.recyclerview.widget.u1
    public final void g(Canvas canvas, RecyclerView recyclerView) {
        float f10;
        float f11;
        this.f3326x = -1;
        if (this.f3306c != null) {
            float[] fArr = this.f3305b;
            p(fArr, 2);
            float f12 = fArr[0];
            f11 = fArr[1];
            f10 = f12;
        } else {
            f10 = 0.0f;
            f11 = 0.0f;
        }
        t2 t2Var = this.f3306c;
        ArrayList arrayList = this.f3319p;
        int i6 = this.f3317n;
        l0 l0Var = this.f3316m;
        l0Var.getClass();
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            k0 k0Var = (k0) arrayList.get(i10);
            float f13 = k0Var.f3267e;
            float f14 = k0Var.f3269i;
            t2 t2Var2 = k0Var.f3271k;
            if (f13 == f14) {
                k0Var.f3275o = t2Var2.itemView.getTranslationX();
            } else {
                k0Var.f3275o = com.honeyspace.ui.common.parser.a.c(f14, f13, k0Var.f3279s, f13);
            }
            float f15 = k0Var.f3268h;
            float f16 = k0Var.f3270j;
            if (f15 == f16) {
                k0Var.f3276p = t2Var2.itemView.getTranslationY();
            } else {
                k0Var.f3276p = com.honeyspace.ui.common.parser.a.c(f16, f15, k0Var.f3279s, f15);
            }
            int iSave = canvas.save();
            l0Var.g(canvas, recyclerView, k0Var.f3271k, k0Var.f3275o, k0Var.f3276p, k0Var.f3272l, false);
            canvas.restoreToCount(iSave);
            i10++;
            arrayList = arrayList;
        }
        if (t2Var != null) {
            int iSave2 = canvas.save();
            l0Var.g(canvas, recyclerView, t2Var, f10, f11, i6, true);
            canvas.restoreToCount(iSave2);
        }
    }

    @Override // androidx.recyclerview.widget.u1
    public final void h(Canvas canvas, RecyclerView recyclerView) {
        float f10;
        boolean z2 = false;
        if (this.f3306c != null) {
            float[] fArr = this.f3305b;
            p(fArr, 1);
            f10 = fArr[0];
            float f11 = fArr[1];
        } else {
            f10 = 0.0f;
        }
        t2 t2Var = this.f3306c;
        ArrayList arrayList = this.f3319p;
        l0 l0Var = this.f3316m;
        l0Var.getClass();
        int size = arrayList.size();
        for (int i6 = 0; i6 < size; i6++) {
            k0 k0Var = (k0) arrayList.get(i6);
            int iSave = canvas.save();
            l0Var.h(canvas, recyclerView, k0Var.f3271k, k0Var.f3275o);
            canvas.restoreToCount(iSave);
        }
        if (t2Var != null) {
            int iSave2 = canvas.save();
            l0Var.h(canvas, recyclerView, t2Var, f10);
            canvas.restoreToCount(iSave2);
        }
        while (true) {
            size--;
            if (size < 0) {
                break;
            }
            k0 k0Var2 = (k0) arrayList.get(size);
            boolean z3 = k0Var2.f3278r;
            if (z3 && !k0Var2.f3274n) {
                arrayList.remove(size);
            } else if (!z3) {
                z2 = true;
            }
        }
        if (z2) {
            recyclerView.invalidate();
        }
    }

    public final void j(RecyclerView recyclerView) {
        RecyclerView recyclerView2 = this.f3321r;
        if (recyclerView2 == recyclerView) {
            return;
        }
        j0 j0Var = this.A;
        if (recyclerView2 != null) {
            recyclerView2.removeItemDecoration(this);
            this.f3321r.removeOnItemTouchListener(j0Var);
            this.f3321r.removeOnChildAttachStateChangeListener(this);
            ArrayList arrayList = this.f3319p;
            for (int size = arrayList.size() - 1; size >= 0; size--) {
                k0 k0Var = (k0) arrayList.get(0);
                k0Var.f3273m.cancel();
                this.f3316m.a(this.f3321r, k0Var.f3271k);
            }
            arrayList.clear();
            this.w = null;
            this.f3326x = -1;
            VelocityTracker velocityTracker = this.f3323t;
            if (velocityTracker != null) {
                velocityTracker.recycle();
                this.f3323t = null;
            }
            m0 m0Var = this.f3328z;
            if (m0Var != null) {
                m0Var.f3294e = false;
                this.f3328z = null;
            }
            if (this.f3327y != null) {
                this.f3327y = null;
            }
        }
        this.f3321r = recyclerView;
        if (recyclerView != null) {
            Resources resources = recyclerView.getResources();
            this.f3309f = resources.getDimension(R.dimen.item_touch_helper_swipe_escape_velocity);
            this.f3310g = resources.getDimension(R.dimen.item_touch_helper_swipe_escape_max_velocity);
            ViewConfiguration viewConfiguration = ViewConfiguration.get(this.f3321r.getContext());
            this.f3320q = viewConfiguration.getScaledTouchSlop();
            viewConfiguration.getScaledTouchSlop();
            viewConfiguration.getScaledPagingTouchSlop();
            this.f3321r.addItemDecoration(this);
            this.f3321r.addOnItemTouchListener(j0Var);
            this.f3321r.addOnChildAttachStateChangeListener(this);
            this.f3328z = new m0(this);
            this.f3327y = new f.u0(this.f3321r.getContext(), this.f3328z, 0);
        }
    }

    public final int k(t2 t2Var, int i6) {
        if ((i6 & 12) == 0) {
            return 0;
        }
        int i10 = this.f3311h > 0.0f ? 8 : 4;
        VelocityTracker velocityTracker = this.f3323t;
        l0 l0Var = this.f3316m;
        if (velocityTracker != null && this.f3315l > -1) {
            velocityTracker.computeCurrentVelocity(1000, l0Var.d(this.f3310g));
            float xVelocity = this.f3323t.getXVelocity(this.f3315l);
            float yVelocity = this.f3323t.getYVelocity(this.f3315l);
            int i11 = xVelocity <= 0.0f ? 4 : 8;
            float fAbs = Math.abs(xVelocity);
            if ((i11 & i6) != 0 && i10 == i11 && fAbs >= this.f3309f && fAbs > Math.abs(yVelocity)) {
                return i11;
            }
        }
        float fC = l0Var.c(t2Var) * this.f3321r.getWidth();
        if ((i6 & i10) == 0 || Math.abs(this.f3311h) <= fC) {
            return 0;
        }
        return i10;
    }

    /* JADX WARN: Code duplicated, block: B:34:0x006d  */
    public final void l(int i6, int i10, MotionEvent motionEvent) {
        t2 childViewHolder;
        int i11;
        View viewO;
        if (this.f3306c == null && i6 == 2 && this.f3317n != 2) {
            l0 l0Var = this.f3316m;
            if (l0Var.f() && this.f3321r.getScrollState() != 1) {
                x1 layoutManager = this.f3321r.getLayoutManager();
                int i12 = this.f3315l;
                if (i12 == -1) {
                    childViewHolder = null;
                } else {
                    int iFindPointerIndex = motionEvent.findPointerIndex(i12);
                    float x2 = motionEvent.getX(iFindPointerIndex) - this.f3307d;
                    float y2 = motionEvent.getY(iFindPointerIndex) - this.f3308e;
                    float fAbs = Math.abs(x2);
                    float fAbs2 = Math.abs(y2);
                    float f10 = this.f3320q;
                    if ((fAbs >= f10 || fAbs2 >= f10) && ((fAbs <= fAbs2 || !layoutManager.h()) && ((fAbs2 <= fAbs || !layoutManager.i()) && (viewO = o(motionEvent)) != null))) {
                        childViewHolder = this.f3321r.getChildViewHolder(viewO);
                    } else {
                        childViewHolder = null;
                    }
                }
                if (childViewHolder == null) {
                    return;
                }
                RecyclerView recyclerView = this.f3321r;
                int iB = l0Var.b(recyclerView, childViewHolder);
                WeakHashMap weakHashMap = y0.y0.f25901a;
                int iD = y0.l0.d(recyclerView);
                int i13 = iB & 3158064;
                if (i13 != 0) {
                    int i14 = iB & (~i13);
                    if (iD == 0) {
                        i11 = i13 >> 2;
                    } else {
                        int i15 = i13 >> 1;
                        i14 |= (-3158065) & i15;
                        i11 = (i15 & 3158064) >> 2;
                    }
                    iB = i14 | i11;
                }
                int i16 = (iB & 65280) >> 8;
                if (i16 == 0) {
                    return;
                }
                float x10 = motionEvent.getX(i10);
                float y10 = motionEvent.getY(i10);
                float f11 = x10 - this.f3307d;
                float f12 = y10 - this.f3308e;
                float fAbs3 = Math.abs(f11);
                float fAbs4 = Math.abs(f12);
                float f13 = this.f3320q;
                if (fAbs3 >= f13 || fAbs4 >= f13) {
                    if (fAbs3 > fAbs4) {
                        if (f11 < 0.0f && (i16 & 4) == 0) {
                            return;
                        }
                        if (f11 > 0.0f && (i16 & 8) == 0) {
                            return;
                        }
                    } else {
                        if (f12 < 0.0f && (i16 & 1) == 0) {
                            return;
                        }
                        if (f12 > 0.0f && (i16 & 2) == 0) {
                            return;
                        }
                    }
                    this.f3312i = 0.0f;
                    this.f3311h = 0.0f;
                    this.f3315l = motionEvent.getPointerId(0);
                    t(childViewHolder, 1);
                }
            }
        }
    }

    public final int m(t2 t2Var, int i6) {
        if ((i6 & 3) == 0) {
            return 0;
        }
        int i10 = this.f3312i > 0.0f ? 2 : 1;
        VelocityTracker velocityTracker = this.f3323t;
        l0 l0Var = this.f3316m;
        if (velocityTracker != null && this.f3315l > -1) {
            velocityTracker.computeCurrentVelocity(1000, l0Var.d(this.f3310g));
            float xVelocity = this.f3323t.getXVelocity(this.f3315l);
            float yVelocity = this.f3323t.getYVelocity(this.f3315l);
            int i11 = yVelocity <= 0.0f ? 1 : 2;
            float fAbs = Math.abs(yVelocity);
            if ((i11 & i6) != 0 && i11 == i10 && fAbs >= this.f3309f && fAbs > Math.abs(xVelocity)) {
                return i11;
            }
        }
        float fC = l0Var.c(t2Var) * this.f3321r.getHeight();
        if ((i6 & i10) == 0 || Math.abs(this.f3312i) <= fC) {
            return 0;
        }
        return i10;
    }

    public final void n(t2 t2Var, boolean z2) {
        k0 k0Var;
        ArrayList arrayList = this.f3319p;
        int size = arrayList.size();
        do {
            size--;
            if (size < 0) {
                return;
            } else {
                k0Var = (k0) arrayList.get(size);
            }
        } while (k0Var.f3271k != t2Var);
        k0Var.f3277q |= z2;
        if (!k0Var.f3278r) {
            k0Var.f3273m.cancel();
        }
        arrayList.remove(size);
    }

    public final View o(MotionEvent motionEvent) {
        k0 k0Var;
        View view;
        float x2 = motionEvent.getX();
        float y2 = motionEvent.getY();
        t2 t2Var = this.f3306c;
        if (t2Var != null) {
            View view2 = t2Var.itemView;
            if (q(view2, x2, y2, this.f3313j + this.f3311h, this.f3314k + this.f3312i)) {
                return view2;
            }
        }
        ArrayList arrayList = this.f3319p;
        int size = arrayList.size();
        do {
            size--;
            if (size < 0) {
                return this.f3321r.findChildViewUnder(x2, y2);
            }
            k0Var = (k0) arrayList.get(size);
            view = k0Var.f3271k.itemView;
        } while (!q(view, x2, y2, k0Var.f3275o, k0Var.f3276p));
        return view;
    }

    public final void p(float[] fArr, int i6) {
        if ((this.f3318o & 12) != 0) {
            fArr[0] = (this.f3313j + this.f3311h) - this.f3306c.itemView.getLeft();
            StringBuilder sbF = androidx.appcompat.widget.b3.f("getSelectedDxDy: #1 calledBy = ", i6, " outPosition[0] = ");
            sbF.append(fArr[0]);
            sbF.append(", mSelectedStartX = ");
            sbF.append(this.f3313j);
            sbF.append(", mDx = ");
            sbF.append(this.f3311h);
            sbF.append(", mSelected.itemView.getLeft() = ");
            sbF.append(this.f3306c.itemView.getLeft());
            Log.i("ItemTouchHelper", sbF.toString());
        } else {
            fArr[0] = this.f3306c.itemView.getTranslationX();
            StringBuilder sbF2 = androidx.appcompat.widget.b3.f("getSelectedDxDy: #2 calledBy = ", i6, " outPosition[0] = ");
            sbF2.append(this.f3306c.itemView.getTranslationX());
            Log.i("ItemTouchHelper", sbF2.toString());
        }
        if ((this.f3318o & 3) != 0) {
            fArr[1] = (this.f3314k + this.f3312i) - this.f3306c.itemView.getTop();
        } else {
            fArr[1] = this.f3306c.itemView.getTranslationY();
        }
    }

    public final void r(t2 t2Var) {
        ArrayList arrayList;
        int i6;
        int bottom;
        int iAbs;
        int top;
        int iAbs2;
        int left;
        int iAbs3;
        int right;
        int iAbs4;
        char c3;
        if (!this.f3321r.isLayoutRequested() && this.f3317n == 2) {
            l0 l0Var = this.f3316m;
            l0Var.getClass();
            int i10 = (int) (this.f3313j + this.f3311h);
            int i11 = (int) (this.f3314k + this.f3312i);
            if (Math.abs(i11 - t2Var.itemView.getTop()) >= t2Var.itemView.getHeight() * 0.5f || Math.abs(i10 - t2Var.itemView.getLeft()) >= t2Var.itemView.getWidth() * 0.5f) {
                ArrayList arrayList2 = this.f3324u;
                if (arrayList2 == null) {
                    this.f3324u = new ArrayList();
                    this.f3325v = new ArrayList();
                } else {
                    arrayList2.clear();
                    this.f3325v.clear();
                }
                int iRound = Math.round(this.f3313j + this.f3311h) - 0;
                int iRound2 = Math.round(this.f3314k + this.f3312i) - 0;
                int width = t2Var.itemView.getWidth() + iRound + 0;
                int height = t2Var.itemView.getHeight() + iRound2 + 0;
                int i12 = (iRound + width) / 2;
                int i13 = (iRound2 + height) / 2;
                x1 layoutManager = this.f3321r.getLayoutManager();
                int iA = layoutManager.A();
                int i14 = 0;
                while (i14 < iA) {
                    View viewZ = layoutManager.z(i14);
                    if (viewZ != t2Var.itemView && viewZ.getBottom() >= iRound2 && viewZ.getTop() <= height && viewZ.getRight() >= iRound && viewZ.getLeft() <= width) {
                        t2 childViewHolder = this.f3321r.getChildViewHolder(viewZ);
                        c3 = 2;
                        int iAbs5 = Math.abs(i12 - ((viewZ.getRight() + viewZ.getLeft()) / 2));
                        int iAbs6 = Math.abs(i13 - ((viewZ.getBottom() + viewZ.getTop()) / 2));
                        int i15 = (iAbs6 * iAbs6) + (iAbs5 * iAbs5);
                        int size = this.f3324u.size();
                        int i16 = 0;
                        int i17 = 0;
                        while (i16 < size) {
                            int i18 = size;
                            if (i15 <= ((Integer) this.f3325v.get(i16)).intValue()) {
                                break;
                            }
                            i17++;
                            i16++;
                            size = i18;
                        }
                        this.f3324u.add(i17, childViewHolder);
                        this.f3325v.add(i17, Integer.valueOf(i15));
                    } else {
                        c3 = 2;
                    }
                    i14++;
                    iRound = iRound;
                    iRound2 = iRound2;
                    width = width;
                }
                ArrayList arrayList3 = this.f3324u;
                if (arrayList3.size() == 0) {
                    return;
                }
                int width2 = t2Var.itemView.getWidth() + i10;
                int height2 = t2Var.itemView.getHeight() + i11;
                int left2 = i10 - t2Var.itemView.getLeft();
                int top2 = i11 - t2Var.itemView.getTop();
                int size2 = arrayList3.size();
                t2 t2Var2 = null;
                int i19 = 0;
                int i20 = -1;
                while (i19 < size2) {
                    t2 t2Var3 = (t2) arrayList3.get(i19);
                    if (left2 <= 0 || (right = t2Var3.itemView.getRight() - width2) >= 0) {
                        arrayList = arrayList3;
                        i6 = width2;
                    } else {
                        arrayList = arrayList3;
                        i6 = width2;
                        if (t2Var3.itemView.getRight() > t2Var.itemView.getRight() && (iAbs4 = Math.abs(right)) > i20) {
                            i20 = iAbs4;
                            t2Var2 = t2Var3;
                        }
                    }
                    if (left2 < 0 && (left = t2Var3.itemView.getLeft() - i10) > 0 && t2Var3.itemView.getLeft() < t2Var.itemView.getLeft() && (iAbs3 = Math.abs(left)) > i20) {
                        i20 = iAbs3;
                        t2Var2 = t2Var3;
                    }
                    if (top2 < 0 && (top = t2Var3.itemView.getTop() - i11) > 0 && t2Var3.itemView.getTop() < t2Var.itemView.getTop() && (iAbs2 = Math.abs(top)) > i20) {
                        i20 = iAbs2;
                        t2Var2 = t2Var3;
                    }
                    if (top2 > 0 && (bottom = t2Var3.itemView.getBottom() - height2) < 0 && t2Var3.itemView.getBottom() > t2Var.itemView.getBottom() && (iAbs = Math.abs(bottom)) > i20) {
                        i20 = iAbs;
                        t2Var2 = t2Var3;
                    }
                    i19++;
                    arrayList3 = arrayList;
                    width2 = i6;
                }
                if (t2Var2 == null) {
                    this.f3324u.clear();
                    this.f3325v.clear();
                    return;
                }
                int absoluteAdapterPosition = t2Var2.getAbsoluteAdapterPosition();
                t2Var.getAbsoluteAdapterPosition();
                l0Var.i(this.f3321r, t2Var, t2Var2);
                RecyclerView recyclerView = this.f3321r;
                x1 layoutManager2 = recyclerView.getLayoutManager();
                if (layoutManager2 instanceof LinearLayoutManager) {
                    LinearLayoutManager linearLayoutManager = (LinearLayoutManager) layoutManager2;
                    View view = t2Var.itemView;
                    View view2 = t2Var2.itemView;
                    linearLayoutManager.f("Cannot drop a view during a scroll or layout calculation");
                    linearLayoutManager.P0();
                    linearLayoutManager.i1();
                    int iK = x1.K(view);
                    int iK2 = x1.K(view2);
                    byte b3 = iK < iK2 ? (byte) 1 : (byte) -1;
                    if (linearLayoutManager.A) {
                        if (b3 == 1) {
                            linearLayoutManager.k1(iK2, linearLayoutManager.f3091x.h() - (linearLayoutManager.f3091x.e(view) + linearLayoutManager.f3091x.f(view2)));
                        } else {
                            linearLayoutManager.k1(iK2, linearLayoutManager.f3091x.h() - linearLayoutManager.f3091x.d(view2));
                        }
                    } else if (b3 == -1) {
                        linearLayoutManager.k1(iK2, linearLayoutManager.f3091x.f(view2));
                    } else {
                        linearLayoutManager.k1(iK2, linearLayoutManager.f3091x.d(view2) - linearLayoutManager.f3091x.e(view));
                    }
                } else {
                    if (layoutManager2.h()) {
                        View view3 = t2Var2.itemView;
                        if (view3.getLeft() - x1.F(view3) <= recyclerView.getPaddingLeft()) {
                            recyclerView.scrollToPosition(absoluteAdapterPosition);
                        }
                        View view4 = t2Var2.itemView;
                        if (x1.M(view4) + view4.getRight() >= recyclerView.getWidth() - recyclerView.getPaddingRight()) {
                            recyclerView.scrollToPosition(absoluteAdapterPosition);
                        }
                    }
                    if (layoutManager2.i()) {
                        View view5 = t2Var2.itemView;
                        if (view5.getTop() - x1.O(view5) <= recyclerView.getPaddingTop()) {
                            recyclerView.scrollToPosition(absoluteAdapterPosition);
                        }
                        View view6 = t2Var2.itemView;
                        if (x1.y(view6) + view6.getBottom() >= recyclerView.getHeight() - recyclerView.getPaddingBottom()) {
                            recyclerView.scrollToPosition(absoluteAdapterPosition);
                        }
                    }
                }
                t2Var.itemView.performHapticFeedback(tm.a.n0(41));
                this.f3306c.itemView.announceForAccessibility(this.f3321r.getContext().getString(R.string.dragndroplist_drag_move, Integer.valueOf(absoluteAdapterPosition + 1)));
            }
        }
    }

    public final void s(View view) {
        if (view == this.w) {
            this.w = null;
        }
    }

    /* JADX WARN: Code duplicated, block: B:44:0x00b3 A[PHI: r1 r2
      0x00b3: PHI (r1v20 int) = (r1v17 int), (r1v21 int) binds: [B:61:0x00e4, B:43:0x00b1] A[DONT_GENERATE, DONT_INLINE]
      0x00b3: PHI (r2v40 int) = (r2v35 int), (r2v43 int) binds: [B:61:0x00e4, B:43:0x00b1] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:45:0x00b6 A[PHI: r1 r2
      0x00b6: PHI (r1v18 int) = (r1v17 int), (r1v21 int) binds: [B:61:0x00e4, B:43:0x00b1] A[DONT_GENERATE, DONT_INLINE]
      0x00b6: PHI (r2v36 int) = (r2v35 int), (r2v43 int) binds: [B:61:0x00e4, B:43:0x00b1] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:63:0x00e7  */
    /* JADX WARN: Multi-variable type inference failed */
    public final void t(t2 t2Var, int i6) {
        l0 l0Var;
        t2 t2Var2;
        int i10;
        boolean z2;
        int i11;
        t2 t2Var3;
        int iM;
        int i12;
        int i13;
        int i14;
        int i15;
        int i16;
        int i17;
        float fSignum;
        float fSignum2;
        char c3;
        char c7;
        long jI;
        if (t2Var == this.f3306c && i6 == this.f3317n) {
            return;
        }
        this.C = Long.MIN_VALUE;
        int i18 = this.f3317n;
        n(t2Var, true);
        this.f3317n = i6;
        if (i6 == 2) {
            if (t2Var == null) {
                throw new IllegalArgumentException("Must pass a ViewHolder when dragging");
            }
            this.w = t2Var.itemView;
        }
        int i19 = (1 << ((i6 * 8) + 8)) - 1;
        t2 t2Var4 = this.f3306c;
        l0 l0Var2 = this.f3316m;
        if (t2Var4 != null) {
            if (t2Var4.itemView.getParent() != null) {
                if (i18 == 2) {
                    i12 = 0;
                } else {
                    if (this.f3317n == 2) {
                        iM = 0;
                    } else {
                        int iB = l0Var2.b(this.f3321r, t2Var4);
                        RecyclerView recyclerView = this.f3321r;
                        WeakHashMap weakHashMap = y0.y0.f25901a;
                        int iD = y0.l0.d(recyclerView);
                        int i20 = iB & 3158064;
                        if (i20 == 0) {
                            i14 = iB;
                        } else {
                            int i21 = (~i20) & iB;
                            if (iD == 0) {
                                i13 = i20 >> 2;
                            } else {
                                int i22 = i20 >> 1;
                                i21 |= i22 & (-3158065);
                                i13 = (i22 & 3158064) >> 2;
                            }
                            i14 = i13 | i21;
                        }
                        int i23 = (i14 & 65280) >> 8;
                        if (i23 == 0) {
                            iM = 0;
                        } else {
                            int i24 = (iB & 65280) >> 8;
                            if (Math.abs(this.f3311h) > Math.abs(this.f3312i)) {
                                iM = k(t2Var4, i23);
                                if (iM <= 0) {
                                    iM = m(t2Var4, i23);
                                    if (iM <= 0) {
                                        iM = 0;
                                    }
                                } else if ((i24 & iM) == 0) {
                                    int iD2 = y0.l0.d(this.f3321r);
                                    i15 = iM & 789516;
                                    if (i15 != 0) {
                                        i16 = iM & (~i15);
                                        if (iD2 == 0) {
                                            i17 = i15 << 2;
                                        } else {
                                            int i25 = i15 << 1;
                                            i16 |= i25 & (-789517);
                                            i17 = (i25 & 789516) << 2;
                                        }
                                        iM = i17 | i16;
                                    }
                                }
                            } else {
                                iM = m(t2Var4, i23);
                                if (iM <= 0) {
                                    iM = k(t2Var4, i23);
                                    if (iM <= 0) {
                                        iM = 0;
                                    } else if ((i24 & iM) == 0) {
                                        int iD3 = y0.l0.d(this.f3321r);
                                        i15 = iM & 789516;
                                        if (i15 != 0) {
                                            i16 = iM & (~i15);
                                            if (iD3 == 0) {
                                                i17 = i15 << 2;
                                            } else {
                                                int i26 = i15 << 1;
                                                i16 |= i26 & (-789517);
                                                i17 = (i26 & 789516) << 2;
                                            }
                                            iM = i17 | i16;
                                        }
                                    }
                                }
                            }
                        }
                    }
                    i12 = iM;
                }
                VelocityTracker velocityTracker = this.f3323t;
                if (velocityTracker != null) {
                    velocityTracker.recycle();
                    this.f3323t = null;
                }
                if (i12 == 1 || i12 == 2) {
                    fSignum = 0.0f;
                    fSignum2 = Math.signum(this.f3312i) * this.f3321r.getHeight();
                } else if (i12 == 4 || i12 == 8 || i12 == 16 || i12 == 32) {
                    fSignum2 = 0.0f;
                    fSignum = Math.signum(this.f3311h) * this.f3321r.getWidth();
                } else {
                    fSignum = 0.0f;
                    fSignum2 = 0.0f;
                }
                if (i18 == 2) {
                    c3 = 0;
                    this.f3306c.itemView.announceForAccessibility(this.f3321r.getContext().getString(R.string.dragndroplist_drag_release, Integer.valueOf(this.f3306c.getLayoutPosition() + 1)));
                    c7 = '\b';
                } else {
                    c3 = 0;
                    c7 = i12 > 0 ? (char) 2 : (char) 4;
                }
                float[] fArr = this.f3305b;
                p(fArr, 3);
                char c10 = c7;
                k0 k0Var = new k0(this, t2Var4, i18, fArr[c3], fArr[1], fSignum, fSignum2, i12, t2Var4);
                RecyclerView recyclerView2 = this.f3321r;
                l0Var2.getClass();
                t1 itemAnimator = recyclerView2.getItemAnimator();
                if (itemAnimator == null) {
                    jI = c10 == '\b' ? 200L : 250L;
                } else if (c10 == '\b') {
                    itemAnimator.h();
                    jI = 400;
                } else {
                    jI = itemAnimator.i();
                }
                Log.i("ItemTouchHelper", "select: setDuration = " + jI);
                ValueAnimator valueAnimator = k0Var.f3273m;
                valueAnimator.setDuration(jI);
                this.f3319p.add(k0Var);
                i10 = 0;
                k0Var.f3271k.setIsRecyclable(false);
                valueAnimator.start();
                t2Var2 = t2Var4;
                l0Var = l0Var2;
                t2Var3 = null;
                z2 = true;
            } else {
                t2Var2 = t2Var4;
                i10 = 0;
                s(t2Var2.itemView);
                l0Var = l0Var2;
                l0Var.a(this.f3321r, t2Var2);
                z2 = false;
                t2Var3 = null;
            }
            this.f3306c = t2Var3;
        } else {
            l0Var = l0Var2;
            t2Var2 = t2Var4;
            i10 = 0;
            z2 = false;
        }
        if (t2Var != null) {
            RecyclerView recyclerView3 = this.f3321r;
            int iB2 = l0Var.b(recyclerView3, t2Var);
            WeakHashMap weakHashMap2 = y0.y0.f25901a;
            int iD4 = y0.l0.d(recyclerView3);
            int i27 = iB2 & 3158064;
            if (i27 != 0) {
                int i28 = iB2 & (~i27);
                if (iD4 == 0) {
                    i11 = 2;
                } else {
                    i11 = 2;
                    int i29 = i27 >> 1;
                    i28 |= i29 & (-3158065);
                    i27 = i29 & 3158064;
                }
                iB2 = i28 | (i27 >> i11);
            }
            this.f3318o = (iB2 & i19) >> (this.f3317n * 8);
            this.f3313j = t2Var.itemView.getLeft();
            this.f3314k = t2Var.itemView.getTop();
            this.f3306c = t2Var;
        }
        ViewParent parent = this.f3321r.getParent();
        if (parent != null) {
            parent.requestDisallowInterceptTouchEvent(this.f3306c != null ? 1 : i10);
        }
        if (!z2) {
            this.f3321r.getLayoutManager().f3508l = true;
        }
        int i30 = this.f3317n;
        if (i30 == 0) {
            l0Var.j(t2Var2, i30);
        } else {
            l0Var.j(this.f3306c, i30);
        }
        if (i6 == 2) {
            this.f3306c.itemView.performHapticFeedback(i10);
            View view = this.f3306c.itemView;
            Context context = this.f3321r.getContext();
            Object[] objArr = new Object[1];
            objArr[i10] = Integer.valueOf(this.f3306c.getLayoutPosition() + 1);
            view.announceForAccessibility(context.getString(R.string.dragndroplist_drag_start, objArr));
        }
        this.f3321r.invalidate();
    }

    public final void u(int i6, int i10, MotionEvent motionEvent) {
        float x2 = motionEvent.getX(i10);
        float y2 = motionEvent.getY(i10);
        this.f3311h = x2 - this.f3307d;
        StringBuilder sb2 = new StringBuilder("updateDxDy: mDx = ");
        android.support.v4.media.e.z(sb2, this.f3311h, " = (x = ", x2, " - mInitialTouchX = ");
        sb2.append(this.f3307d);
        sb2.append(")");
        Log.i("ItemTouchHelper", sb2.toString());
        this.f3312i = y2 - this.f3308e;
        if ((i6 & 4) == 0) {
            this.f3311h = Math.max(0.0f, this.f3311h);
            Log.i("ItemTouchHelper", "updateDxDy: direction LEFT mDx = " + this.f3311h);
        }
        if ((i6 & 8) == 0) {
            this.f3311h = Math.min(0.0f, this.f3311h);
            Log.i("ItemTouchHelper", "updateDxDy: direction RIGHT mDx = " + this.f3311h);
        }
        if ((i6 & 1) == 0) {
            this.f3312i = Math.max(0.0f, this.f3312i);
        }
        if ((i6 & 2) == 0) {
            this.f3312i = Math.min(0.0f, this.f3312i);
        }
    }
}
