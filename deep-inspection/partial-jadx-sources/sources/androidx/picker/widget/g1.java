package androidx.picker.widget;

import android.content.Context;
import android.graphics.Rect;
import android.os.Bundle;
import android.text.format.DateUtils;
import android.view.View;
import android.view.accessibility.AccessibilityEvent;
import com.sec.android.app.launcher.R;
import dalvik.system.PathClassLoader;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class g1 extends androidx.customview.widget.b {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Rect f2609e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Calendar f2610h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ j1 f2611i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g1(j1 j1Var, View view) {
        super(view);
        this.f2611i = j1Var;
        this.f2609e = new Rect();
        this.f2610h = Calendar.getInstance();
    }

    public final String d(int i6) {
        j1 j1Var = this.f2611i;
        int i10 = j1Var.f2644m;
        int i11 = j1Var.f2642l;
        Calendar calendar = this.f2610h;
        calendar.set(i10, i11, i6);
        String dateTime = DateUtils.formatDateTime(j1Var.f2640k, calendar.getTimeInMillis(), 22);
        if (!j1Var.f2632e0 || j1Var.f2633g0 == null) {
            return dateTime;
        }
        int i12 = j1Var.f2644m;
        int i13 = j1Var.f2642l;
        boolean z2 = j1Var.f0;
        if (i6 <= 0) {
            i13 -= !z2;
            z2 = j1Var.f2641k0;
            if (i13 < 0) {
                i12--;
                i13 = 11;
            }
            i6 += j1Var.e(i13, i12, z2);
        } else {
            int i14 = j1Var.M;
            if (i6 > i14) {
                z2 = j1Var.f2643l0;
                i13 += !z2;
                if (i13 > 11) {
                    i12++;
                    i13 = 0;
                }
                i6 -= i14;
            }
        }
        PathClassLoader pathClassLoader = j1Var.f2633g0;
        j1Var.getClass();
        k9.c.p(pathClassLoader, null, i12, i13, i6, z2);
        PathClassLoader pathClassLoader2 = j1Var.f2633g0;
        j1Var.getClass();
        int iG0 = k9.c.g0(pathClassLoader2, null);
        PathClassLoader pathClassLoader3 = j1Var.f2633g0;
        j1Var.getClass();
        int iV = k9.c.V(pathClassLoader3, null);
        PathClassLoader pathClassLoader4 = j1Var.f2633g0;
        j1Var.getClass();
        int iA = k9.c.A(pathClassLoader4, null);
        Calendar calendar2 = Calendar.getInstance();
        calendar2.set(iG0, iV, iA);
        PathClassLoader pathClassLoader5 = j1Var.f2633g0;
        Context context = j1Var.getContext();
        Method methodG = tm.a.G(pathClassLoader5, "com.android.calendar.event.widget.datetimepicker.LunarDateUtils", "buildLunarDateString", Calendar.class, Context.class);
        if (methodG != null) {
            Object objM0 = k9.c.m0(null, methodG, calendar2, context);
            if (objM0 instanceof String) {
                return (String) objM0;
            }
        }
        return null;
    }

    public final String e(int i6, int i10) {
        return String.format(this.f2611i.getResources().getString(R.string.sesl_date_picker_week_select_content_description), d(i6), d(i10));
    }

    @Override // androidx.customview.widget.b
    public final int getVirtualViewAt(float f10, float f11) {
        j1 j1Var = this.f2611i;
        int iC = j1Var.c(f10, f11);
        if (j1Var.f2637i0 && iC < j1Var.N) {
            return Integer.MIN_VALUE;
        }
        if (j1Var.f2639j0 && iC > j1Var.O) {
            return Integer.MIN_VALUE;
        }
        j1Var.getClass();
        int iB = j1Var.b() + iC;
        if (j1Var.G != 3) {
            return iB;
        }
        int i6 = iB + 6;
        return i6 - (i6 % 7);
    }

    @Override // androidx.customview.widget.b
    public final void getVisibleVirtualViews(List list) {
        j1 j1Var = this.f2611i;
        int iB = j1Var.b();
        for (int i6 = 1; i6 <= 42; i6++) {
            int i10 = i6 - iB;
            if ((j1Var.G != 3 || i6 % 7 == 0) && ((!j1Var.f2637i0 || i10 >= j1Var.N) && (!j1Var.f2639j0 || i10 <= j1Var.O))) {
                ((ArrayList) list).add(Integer.valueOf(i6));
            }
        }
    }

    @Override // androidx.customview.widget.b
    public final boolean onPerformActionForVirtualView(int i6, int i10, Bundle bundle) {
        if (i10 != 16) {
            return false;
        }
        j1 j1Var = this.f2611i;
        int iB = i6 - j1Var.b();
        if ((j1Var.f2637i0 && iB < j1Var.N) || (j1Var.f2639j0 && iB > j1Var.O)) {
            return true;
        }
        if (iB > 0) {
            int i11 = j1Var.M;
            if (iB <= i11) {
                int i12 = j1Var.f2644m;
                int i13 = j1Var.f2642l;
                if (j1Var.f2629c0 != null) {
                    j1Var.playSoundEffect(0);
                    ((SeslDatePicker) j1Var.f2629c0).k(j1Var, i12, i13, iB);
                }
                j1Var.f2628b0.sendEventForVirtualView(j1Var.b() + iB, 1);
            } else if (j1Var.f2632e0) {
                int i14 = j1Var.f2642l + 1;
                if (i14 > 11) {
                    j1Var.j(j1Var.f2644m + 1, 0, iB - i11, false);
                } else {
                    j1Var.j(j1Var.f2644m, i14, iB - i11, false);
                }
            } else {
                Calendar calendar = Calendar.getInstance();
                calendar.clear();
                calendar.set(j1Var.f2644m, j1Var.f2642l, j1Var.M);
                calendar.add(5, iB - j1Var.M);
                j1Var.j(calendar.get(1), calendar.get(2), calendar.get(5), false);
            }
        } else if (j1Var.f2632e0) {
            int i15 = j1Var.f2642l;
            boolean z2 = j1Var.f0;
            int i16 = i15 - (!z2);
            if (i16 < 0) {
                j1Var.j(j1Var.f2644m - 1, i16, j1Var.e(11, j1Var.f2644m - 1, z2) + iB, true);
            } else {
                j1Var.j(j1Var.f2644m, i16, j1Var.e(i16, j1Var.f2644m, z2) + iB, true);
            }
        } else {
            Calendar calendar2 = Calendar.getInstance();
            calendar2.clear();
            calendar2.set(j1Var.f2644m, j1Var.f2642l, 1);
            calendar2.add(5, iB - 1);
            j1Var.j(calendar2.get(1), calendar2.get(2), calendar2.get(5), true);
        }
        return true;
    }

    @Override // androidx.customview.widget.b
    public final void onPopulateEventForVirtualView(int i6, AccessibilityEvent accessibilityEvent) {
        j1 j1Var = this.f2611i;
        int iB = i6 - j1Var.b();
        if (accessibilityEvent.getEventType() == 32768) {
            j1Var.f2645m0 = iB;
            j1Var.f2647n0 = false;
        }
        if (accessibilityEvent.getEventType() == 65536) {
            j1Var.f2645m0 = -1;
            j1Var.f2647n0 = true;
        }
        if (j1Var.G != 3) {
            accessibilityEvent.setContentDescription(d(iB));
            return;
        }
        int i10 = (((j1Var.H - (j1Var.K - 1)) - 1) + iB) % 7;
        if (i10 == 0) {
            i10 = 7;
        }
        accessibilityEvent.setContentDescription(e((iB - i10) + 1, (7 - i10) + iB));
    }

    @Override // androidx.customview.widget.b
    public final void onPopulateNodeForVirtualView(int i6, z0.g gVar) {
        j1 j1Var = this.f2611i;
        int iB = i6 - j1Var.b();
        int i10 = (int) (j1Var.f2640k.getResources().getDisplayMetrics().density * (-1.0f));
        int i11 = j1Var.f2646n;
        int i12 = j1Var.f2648o;
        int i13 = j1Var.L;
        int i14 = i12 / i13;
        int iB2 = j1Var.b() + (iB - 1);
        int i15 = iB2 / i13;
        int i16 = iB2 % i13;
        int i17 = (i15 * i11) + i10;
        int i18 = j1Var.G;
        Rect rect = this.f2609e;
        if (i18 == 3) {
            rect.set(0, i17, j1Var.f2648o, i11 + i17);
        } else {
            int i19 = (i16 * i14) + j1Var.I;
            rect.set(i19, i17, i14 + i19, i11 + i17);
        }
        if (j1Var.G == 3) {
            int i20 = (((j1Var.H - (j1Var.K - 1)) - 1) + iB) % 7;
            if (i20 == 0) {
                i20 = 7;
            }
            gVar.k(e((iB - i20) + 1, (7 - i20) + iB));
        } else {
            gVar.k(d(iB));
        }
        gVar.f(rect);
        gVar.a(16);
        int i21 = j1Var.J;
        if (i21 == -1 || iB != i21) {
            return;
        }
        gVar.a(4);
        gVar.i(true);
        gVar.g(true);
        gVar.f26202a.setChecked(true);
    }
}
