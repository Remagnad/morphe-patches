package zn;

import android.app.AppOpsManager;
import android.content.Context;
import android.content.res.ColorStateList;
import android.database.Cursor;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Binder;
import android.os.Bundle;
import android.os.Process;
import android.provider.Settings;
import android.util.Base64;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EdgeEffect;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import bn.p;
import bn.r;
import c1.d;
import cn.n;
import com.android.systemui.flags.FlagManager;
import com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseAnimationConfig;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.ui.common.util.TaskbarUtil;
import dagger.MembersInjector;
import e0.i;
import f3.d0;
import f3.l0;
import gi.k;
import hn.g;
import hn.h;
import hn.l;
import java.lang.reflect.Array;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;
import java.util.Set;
import java.util.concurrent.TimeUnit;
import javax.crypto.Cipher;
import javax.crypto.NoSuchPaddingException;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;
import jn.e1;
import jn.p0;
import jn.w0;
import jn.x;
import jn.x0;
import jn.y;
import jn.z;
import k3.j;
import k9.c;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.c0;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;
import nm.v;
import nm.w;
import w8.e;
import x0.f;
import xn.s;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a implements MembersInjector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final String[] f26455e = {"standard", "accelerate", "decelerate", "linear"};

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final boolean[] f26456h = new boolean[3];

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final Object[] f26457i = new Object[0];

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final float[][] f26458j = {new float[]{0.401288f, 0.650173f, -0.051461f}, new float[]{-0.250268f, 1.204414f, 0.045854f}, new float[]{-0.002079f, 0.048952f, 0.953127f}};

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final float[][] f26459k = {new float[]{1.8620678f, -1.0112547f, 0.14918678f}, new float[]{0.38752654f, 0.62144744f, -0.00897398f}, new float[]{-0.0158415f, -0.03412294f, 1.0499644f}};

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final float[] f26460l = {95.047f, 100.0f, 108.883f};

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final float[][] f26461m = {new float[]{0.41233894f, 0.35762063f, 0.18051042f}, new float[]{0.2126f, 0.7152f, 0.0722f}, new float[]{0.01932141f, 0.11916382f, 0.9503448f}};

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static bk.a f26462n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static bk.a f26463o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static bk.a f26464p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static bk.b f26465q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static bk.a f26466r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static fk.a f26467s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static zh.a f26468t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public static bk.a f26469u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static bk.a f26470v;
    public static bk.a w;

    public static final int A(int i6, int i10, int i11) {
        if (i11 > 0) {
            if (i6 >= i10) {
                return i10;
            }
            int i12 = i10 % i11;
            if (i12 < 0) {
                i12 += i11;
            }
            int i13 = i6 % i11;
            if (i13 < 0) {
                i13 += i11;
            }
            int i14 = (i12 - i13) % i11;
            if (i14 < 0) {
                i14 += i11;
            }
            return i10 - i14;
        }
        if (i11 >= 0) {
            throw new IllegalArgumentException("Step is zero.");
        }
        if (i6 <= i10) {
            return i10;
        }
        int i15 = -i11;
        int i16 = i6 % i15;
        if (i16 < 0) {
            i16 += i15;
        }
        int i17 = i10 % i15;
        if (i17 < 0) {
            i17 += i15;
        }
        int i18 = (i16 - i17) % i15;
        if (i18 < 0) {
            i18 += i15;
        }
        return i10 + i18;
    }

    public static String B(String str) {
        Method methodD = c.D("android.os.SemSystemProperties", "get", String.class);
        if (methodD != null) {
            Object objM0 = c.m0(null, methodD, str);
            if (objM0 instanceof String) {
                return (String) objM0;
            }
        }
        return null;
    }

    public static fk.a D() {
        if (f26467s == null) {
            f26467s = new fk.a();
        }
        return f26467s;
    }

    public static void E(mk.a aVar, String str, int i6) {
        long jCurrentTimeMillis = System.currentTimeMillis();
        mk.b bVar = (mk.b) aVar;
        bVar.getClass();
        l0 l0VarY = l0.Y(2, "SELECT * FROM apps WHERE packageName == ? AND userId == ?");
        l0VarY.i(1, str);
        l0VarY.x(2, i6);
        d0 d0Var = bVar.f17912a;
        d0Var.b();
        Cursor cursorT = T(d0Var, l0VarY);
        try {
            int iU = s.u(cursorT, ParserConstants.ATTR_PACKAGE_NAME);
            int iU2 = s.u(cursorT, ExternalMethodEvent.USER_ID);
            int iU3 = s.u(cursorT, "count");
            int iU4 = s.u(cursorT, "lastUpdate");
            int iU5 = s.u(cursorT, "id");
            ArrayList arrayList = new ArrayList(cursorT.getCount());
            while (cursorT.moveToNext()) {
                mk.c cVar = new mk.c(cursorT.getInt(iU2), cursorT.getInt(iU3), cursorT.getLong(iU4), cursorT.isNull(iU) ? null : cursorT.getString(iU));
                long j10 = jCurrentTimeMillis;
                cVar.f17919e = cursorT.getLong(iU5);
                arrayList.add(cVar);
                jCurrentTimeMillis = j10;
            }
            long j11 = jCurrentTimeMillis;
            cursorT.close();
            l0VarY.Z();
            if (!arrayList.isEmpty()) {
                mk.c cVar2 = (mk.c) arrayList.get(0);
                cVar2.f17917c++;
                cVar2.f17918d = j11;
                d0 d0Var2 = bVar.f17912a;
                d0Var2.b();
                d0Var2.c();
                try {
                    bVar.f17914c.j(cVar2);
                    d0Var2.p();
                    return;
                } finally {
                    d0Var2.l();
                }
            }
            mk.c cVar3 = new mk.c(i6, 1, j11, str);
            d0 d0Var3 = bVar.f17912a;
            d0Var3.b();
            d0Var3.c();
            try {
                e eVar = bVar.f17913b;
                j jVarC = eVar.c();
                try {
                    eVar.i(jVarC, cVar3);
                    jVarC.V();
                    eVar.h(jVarC);
                    d0Var3.p();
                    d0Var3.l();
                } catch (Throwable th2) {
                    eVar.h(jVarC);
                    throw th2;
                }
            } catch (Throwable th3) {
                d0Var3.l();
                throw th3;
            }
        } catch (Throwable th4) {
            cursorT.close();
            l0VarY.Z();
            throw th4;
        }
    }

    public static int F(float f10) {
        if (f10 < 1.0f) {
            return TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR;
        }
        if (f10 > 99.0f) {
            return -1;
        }
        float f11 = (f10 + 16.0f) / 116.0f;
        float f12 = (f10 > 8.0f ? 1 : (f10 == 8.0f ? 0 : -1)) > 0 ? f11 * f11 * f11 : f10 / 903.2963f;
        float f13 = f11 * f11 * f11;
        boolean z2 = f13 > 0.008856452f;
        float f14 = z2 ? f13 : ((f11 * 116.0f) - 16.0f) / 903.2963f;
        if (!z2) {
            f13 = ((f11 * 116.0f) - 16.0f) / 903.2963f;
        }
        float[] fArr = f26460l;
        return r0.a.c(f14 * fArr[0], f12 * fArr[1], f13 * fArr[2]);
    }

    public static boolean G(Context context) {
        return Settings.System.getString(context.getContentResolver(), "current_sec_active_themepackage") == null;
    }

    public static boolean H(Context context) {
        return Settings.System.getInt(context.getContentResolver(), "easy_mode_switch", 1) == 0;
    }

    public static boolean I(Context context) {
        if (!xj.a.f25722h || H(context)) {
            return false;
        }
        return u(context) == 1;
    }

    public static boolean J(View view) {
        Method methodT = c.T(View.class, "semIsHighContrastTextEnabled", new Class[0]);
        if (methodT != null) {
            Object objM0 = c.m0(view, methodT, new Object[0]);
            if (objM0 instanceof Boolean) {
                return ((Boolean) objM0).booleanValue();
            }
        }
        return false;
    }

    public static boolean K(Context context) {
        return Settings.System.getInt(context.getContentResolver(), "minimal_battery_use", 0) == 1;
    }

    public static boolean L(Context context) {
        return Settings.System.getInt(context.getContentResolver(), "new_dex", 0) == 1;
    }

    public static boolean M(Context context) {
        return Settings.Secure.getInt(context.getContentResolver(), TaskbarUtil.SHOP_DEMO, 0) == 1;
    }

    public static boolean N(Rect rect, View view) {
        Method methodC = c.C(View.class, "isVisibleToUser", Rect.class);
        if (methodC != null) {
            Object objM0 = c.m0(view, methodC, rect);
            if (objM0 instanceof Boolean) {
                return ((Boolean) objM0).booleanValue();
            }
        }
        return false;
    }

    public static final f O(Object[] objArr) {
        k.m(objArr, "array");
        return new f(objArr);
    }

    public static float P(int i6) {
        float f10 = i6 / 255.0f;
        return (f10 <= 0.04045f ? f10 / 12.92f : (float) Math.pow((f10 + 0.055f) / 1.055f, 2.4000000953674316d)) * 100.0f;
    }

    public static final int Q(int i6) {
        if (i6 < 0) {
            return i6;
        }
        if (i6 < 3) {
            return i6 + 1;
        }
        if (i6 < 1073741824) {
            return (int) ((i6 / 0.75f) + 1.0f);
        }
        return Integer.MAX_VALUE;
    }

    public static float R(EdgeEffect edgeEffect, float f10, float f11) {
        if (k.C()) {
            return c1.e.c(edgeEffect, f10, f11);
        }
        d.a(edgeEffect, f10, f11);
        return f10;
    }

    public static i1.b S(String str) {
        t.f fVar = t.f.f22676j;
        CoroutineScope CoroutineScope = CoroutineScopeKt.CoroutineScope(Dispatchers.getIO().plus(SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null)));
        k.m(str, FlagManager.EXTRA_NAME);
        k.m(CoroutineScope, "scope");
        return new i1.b(str, fVar, CoroutineScope);
    }

    public static final Cursor T(d0 d0Var, l0 l0Var) {
        k.m(d0Var, "db");
        k.m(l0Var, "sqLiteQuery");
        return d0Var.o(l0Var, null);
    }

    public static void U(LinearLayout linearLayout) {
        Method methodT = c.T(View.class, "requestAccessibilityFocus", new Class[0]);
        if (methodT != null) {
            Object objM0 = c.m0(linearLayout, methodT, new Object[0]);
            if (objM0 instanceof Boolean) {
                ((Boolean) objM0).booleanValue();
            }
        }
    }

    public static ColorStateList V(ColorStateList colorStateList) {
        return colorStateList != null ? colorStateList : ColorStateList.valueOf(0);
    }

    public static void W(EditText editText) {
        Method methodC = c.C(View.class, "hidden_semSetDirectPenInputEnabled", Boolean.TYPE);
        if (methodC != null) {
            c.m0(editText, methodC, Boolean.FALSE);
        }
    }

    public static void X(int i6, View view) {
        Method methodC = c.C(View.class, "hidden_semSetHoverPopupType", Integer.TYPE);
        if (methodC != null) {
            c.m0(view, methodC, Integer.valueOf(i6));
        }
    }

    public static final gn.b Y(mn.a aVar, p pVar, boolean z2) throws IllegalAccessException, InvocationTargetException {
        ArrayList arrayList;
        gn.b bVarR;
        gn.b dVar;
        gn.b x0Var;
        bn.c cVarA0 = tm.a.a0(pVar);
        c0 c0Var = (c0) pVar;
        boolean z3 = (c0Var.f16609i & 1) != 0;
        List list = c0Var.f16608h;
        ArrayList arrayList2 = new ArrayList(n.u0(list, 10));
        Iterator it = list.iterator();
        while (it.hasNext()) {
            p pVar2 = ((r) it.next()).f3911b;
            if (pVar2 == null) {
                throw new IllegalArgumentException(("Star projections in type arguments are not allowed, but had " + pVar).toString());
            }
            arrayList2.add(pVar2);
        }
        if (arrayList2.isEmpty()) {
            k.m(cVarA0, "$this$serializerOrNull");
            bVarR = k.r(cVarA0, new gn.b[0]);
            if (bVarR == null) {
                bVarR = (gn.b) w0.f15849a.get(cVarA0);
            }
            if (bVarR == null) {
                aVar.getClass();
                Object obj = aVar.f17983a.get(cVarA0);
                if (!(obj instanceof gn.b)) {
                    obj = null;
                }
                bVarR = (gn.b) obj;
            }
        } else {
            if (z2) {
                arrayList = new ArrayList(n.u0(arrayList2, 10));
                Iterator it2 = arrayList2.iterator();
                while (it2.hasNext()) {
                    arrayList.add(uh.a.Y(aVar, (p) it2.next()));
                }
            } else {
                arrayList = new ArrayList(n.u0(arrayList2, 10));
                Iterator it3 = arrayList2.iterator();
                while (true) {
                    if (it3.hasNext()) {
                        p pVar3 = (p) it3.next();
                        k.m(aVar, "$this$serializerOrNull");
                        k.m(pVar3, SALogging.Constants.Detail.KEY_TYPE);
                        gn.b bVarY = Y(aVar, pVar3, false);
                        if (bVarY != null) {
                            arrayList.add(bVarY);
                        } else {
                            bVarR = null;
                        }
                    }
                }
            }
            if (k.d(cVarA0, a0.a(Collection.class)) || k.d(cVarA0, a0.a(List.class)) || k.d(cVarA0, a0.a(List.class)) || k.d(cVarA0, a0.a(ArrayList.class))) {
                dVar = new jn.d((gn.b) arrayList.get(0), 0);
            } else if (k.d(cVarA0, a0.a(HashSet.class))) {
                dVar = new jn.d((gn.b) arrayList.get(0), 1);
            } else if (k.d(cVarA0, a0.a(Set.class)) || k.d(cVarA0, a0.a(Set.class)) || k.d(cVarA0, a0.a(LinkedHashSet.class))) {
                dVar = new jn.d((gn.b) arrayList.get(0), 2);
            } else if (k.d(cVarA0, a0.a(HashMap.class))) {
                dVar = new x((gn.b) arrayList.get(0), (gn.b) arrayList.get(1), 0);
            } else if (k.d(cVarA0, a0.a(Map.class)) || k.d(cVarA0, a0.a(Map.class)) || k.d(cVarA0, a0.a(LinkedHashMap.class))) {
                dVar = new x((gn.b) arrayList.get(0), (gn.b) arrayList.get(1), 1);
            } else {
                if (k.d(cVarA0, a0.a(Map.Entry.class))) {
                    gn.b bVar = (gn.b) arrayList.get(0);
                    gn.b bVar2 = (gn.b) arrayList.get(1);
                    k.m(bVar, "keySerializer");
                    k.m(bVar2, "valueSerializer");
                    x0Var = new jn.l0(bVar, bVar2, 0);
                } else if (k.d(cVarA0, a0.a(mm.f.class))) {
                    gn.b bVar3 = (gn.b) arrayList.get(0);
                    gn.b bVar4 = (gn.b) arrayList.get(1);
                    k.m(bVar3, "keySerializer");
                    k.m(bVar4, "valueSerializer");
                    x0Var = new jn.l0(bVar3, bVar4, 1);
                } else if (k.d(cVarA0, a0.a(mm.k.class))) {
                    gn.b bVar5 = (gn.b) arrayList.get(0);
                    gn.b bVar6 = (gn.b) arrayList.get(1);
                    gn.b bVar7 = (gn.b) arrayList.get(2);
                    k.m(bVar5, "aSerializer");
                    k.m(bVar6, "bSerializer");
                    k.m(bVar7, "cSerializer");
                    x0Var = new e1(bVar5, bVar6, bVar7);
                } else {
                    k.m(cVarA0, "rootClass");
                    if (tm.a.E(cVarA0).isArray()) {
                        bn.d dVar2 = ((c0) ((p) arrayList2.get(0))).f16607e;
                        if (dVar2 == null) {
                            throw new NullPointerException("null cannot be cast to non-null type kotlin.reflect.KClass<kotlin.Any>");
                        }
                        gn.b bVar8 = (gn.b) arrayList.get(0);
                        k.m(bVar8, "elementSerializer");
                        x0Var = new x0((bn.c) dVar2, bVar8);
                    } else {
                        Object[] array = arrayList.toArray(new gn.b[0]);
                        if (array == null) {
                            throw new NullPointerException("null cannot be cast to non-null type kotlin.Array<T>");
                        }
                        gn.b[] bVarArr = (gn.b[]) array;
                        dVar = k.r(cVarA0, (gn.b[]) Arrays.copyOf(bVarArr, bVarArr.length));
                    }
                }
                bVarR = x0Var;
            }
            bVarR = dVar;
        }
        if (bVarR == null) {
            bVarR = null;
        }
        if (bVarR != null) {
            return (!z3 || bVarR.getDescriptor().c()) ? bVarR : new p0(bVarR);
        }
        return null;
    }

    public static final void Z(int i6, View view) {
        k.m(view, "view");
        if (i6 != 0) {
            if (view instanceof TextView) {
                ((TextView) view).setTextColor(i6);
            } else {
                view.setBackgroundColor(i6);
            }
        }
    }

    public static final long a(int i6, int i10, int i11, int i12) {
        long j10;
        if (!(i10 >= i6)) {
            throw new IllegalArgumentException(("maxWidth(" + i10 + ") must be >= than minWidth(" + i6 + ')').toString());
        }
        if (!(i12 >= i11)) {
            throw new IllegalArgumentException(("maxHeight(" + i12 + ") must be >= than minHeight(" + i11 + ')').toString());
        }
        if (!(i6 >= 0 && i11 >= 0)) {
            throw new IllegalArgumentException(android.support.v4.media.e.n("minWidth(", i6, ") and minHeight(", i11, ") must be >= 0").toString());
        }
        int i13 = i12 == Integer.MAX_VALUE ? i11 : i12;
        int iA = w6.e.a(i13);
        int i14 = i10 == Integer.MAX_VALUE ? i6 : i10;
        int iA2 = w6.e.a(i14);
        if (iA + iA2 > 31) {
            throw new IllegalArgumentException(android.support.v4.media.e.n("Can't represent a width of ", i14, " and height of ", i13, " in Constraints"));
        }
        if (iA2 == 13) {
            j10 = 3;
        } else if (iA2 == 18) {
            j10 = 1;
        } else if (iA2 == 15) {
            j10 = 2;
        } else {
            if (iA2 != 16) {
                throw new IllegalStateException("Should only have the provided constants.");
            }
            j10 = 0;
        }
        int i15 = i10 == Integer.MAX_VALUE ? 0 : i10 + 1;
        int i16 = i12 != Integer.MAX_VALUE ? i12 + 1 : 0;
        int i17 = c0.a.f3913b[(int) j10];
        return (((long) i15) << 33) | (((long) i6) << 2) | j10 | (((long) i11) << i17) | (((long) i16) << (i17 + 31));
    }

    public static void a0(Context context, int i6) {
        Settings.Secure.putInt(context.getContentResolver(), "edge_enable", i6);
    }

    public static final y b(String str, gn.b bVar) {
        return new y(str, new z(bVar));
    }

    public static void b0(Context context, String str) {
        Settings.System.putString(context.getContentResolver(), "cocktail_bar_enabled_cocktails", str);
    }

    public static final void c0(int i6, ViewGroup viewGroup) {
        k.m(viewGroup, "view");
        ViewGroup.LayoutParams layoutParams = viewGroup.getLayoutParams();
        if (layoutParams instanceof FrameLayout.LayoutParams) {
            ViewGroup.LayoutParams layoutParams2 = viewGroup.getLayoutParams();
            k.k(layoutParams2, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
            ((FrameLayout.LayoutParams) layoutParams2).bottomMargin = i6;
        } else if (layoutParams instanceof LinearLayout.LayoutParams) {
            ViewGroup.LayoutParams layoutParams3 = viewGroup.getLayoutParams();
            k.k(layoutParams3, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
            ((LinearLayout.LayoutParams) layoutParams3).bottomMargin = i6;
        } else if (layoutParams instanceof RelativeLayout.LayoutParams) {
            ViewGroup.LayoutParams layoutParams4 = viewGroup.getLayoutParams();
            k.k(layoutParams4, "null cannot be cast to non-null type android.widget.RelativeLayout.LayoutParams");
            ((RelativeLayout.LayoutParams) layoutParams4).bottomMargin = i6;
        }
    }

    public static final void d0(View view, int i6) {
        k.m(view, "view");
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        if (layoutParams instanceof FrameLayout.LayoutParams) {
            ViewGroup.LayoutParams layoutParams2 = view.getLayoutParams();
            k.k(layoutParams2, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
            ((FrameLayout.LayoutParams) layoutParams2).setMarginEnd(i6);
        } else if (layoutParams instanceof LinearLayout.LayoutParams) {
            ViewGroup.LayoutParams layoutParams3 = view.getLayoutParams();
            k.k(layoutParams3, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
            ((LinearLayout.LayoutParams) layoutParams3).setMarginEnd(i6);
        } else if (layoutParams instanceof RelativeLayout.LayoutParams) {
            ViewGroup.LayoutParams layoutParams4 = view.getLayoutParams();
            k.k(layoutParams4, "null cannot be cast to non-null type android.widget.RelativeLayout.LayoutParams");
            ((RelativeLayout.LayoutParams) layoutParams4).setMarginEnd(i6);
        }
    }

    public static final h e(String str, g[] gVarArr, um.c cVar) {
        if (!(!dn.n.s0(str))) {
            throw new IllegalArgumentException("Blank serial names are prohibited".toString());
        }
        hn.a aVar = new hn.a(str);
        cVar.invoke(aVar);
        return new h(str, l.f13980a, aVar.f13949b.size(), nm.j.m1(gVarArr), aVar);
    }

    public static final void e0(View view, int i6) {
        k.m(view, "view");
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        if (layoutParams instanceof FrameLayout.LayoutParams) {
            ViewGroup.LayoutParams layoutParams2 = view.getLayoutParams();
            k.k(layoutParams2, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
            ((FrameLayout.LayoutParams) layoutParams2).setMarginStart(i6);
        } else if (layoutParams instanceof LinearLayout.LayoutParams) {
            ViewGroup.LayoutParams layoutParams3 = view.getLayoutParams();
            k.k(layoutParams3, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
            ((LinearLayout.LayoutParams) layoutParams3).setMarginStart(i6);
        } else if (layoutParams instanceof RelativeLayout.LayoutParams) {
            ViewGroup.LayoutParams layoutParams4 = view.getLayoutParams();
            k.k(layoutParams4, "null cannot be cast to non-null type android.widget.RelativeLayout.LayoutParams");
            ((RelativeLayout.LayoutParams) layoutParams4).setMarginStart(i6);
        }
    }

    public static final h f(String str, hn.k kVar, g[] gVarArr, um.c cVar) {
        k.m(str, "serialName");
        k.m(cVar, "builder");
        if (!(!dn.n.s0(str))) {
            throw new IllegalArgumentException("Blank serial names are prohibited".toString());
        }
        if (!(!k.d(kVar, l.f13980a))) {
            throw new IllegalArgumentException("For StructureKind.CLASS please use 'buildClassSerialDescriptor' instead".toString());
        }
        hn.a aVar = new hn.a(str);
        cVar.invoke(aVar);
        return new h(str, kVar, aVar.f13949b.size(), nm.j.m1(gVarArr), aVar);
    }

    public static final void f0(int i6, View view) {
        k.m(view, "view");
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        if (layoutParams instanceof FrameLayout.LayoutParams) {
            ViewGroup.LayoutParams layoutParams2 = view.getLayoutParams();
            k.k(layoutParams2, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
            ((FrameLayout.LayoutParams) layoutParams2).topMargin = i6;
        } else if (layoutParams instanceof LinearLayout.LayoutParams) {
            ViewGroup.LayoutParams layoutParams3 = view.getLayoutParams();
            k.k(layoutParams3, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
            ((LinearLayout.LayoutParams) layoutParams3).topMargin = i6;
        } else if (layoutParams instanceof RelativeLayout.LayoutParams) {
            ViewGroup.LayoutParams layoutParams4 = view.getLayoutParams();
            k.k(layoutParams4, "null cannot be cast to non-null type android.widget.RelativeLayout.LayoutParams");
            ((RelativeLayout.LayoutParams) layoutParams4).topMargin = i6;
        }
    }

    public static void g0(Context context, String str) {
        Settings.System.putString(context.getContentResolver(), "restore_panel_list", str);
    }

    public static void h(g0.f fVar, e0.d dVar, g0.e eVar) {
        eVar.f11391o = -1;
        eVar.f11393p = -1;
        int i6 = fVar.f11392o0[0];
        int[] iArr = eVar.f11392o0;
        if (i6 != 2 && iArr[0] == 4) {
            g0.d dVar2 = eVar.H;
            int i10 = dVar2.f11361g;
            int iO = fVar.o();
            g0.d dVar3 = eVar.J;
            int i11 = iO - dVar3.f11361g;
            dVar2.f11363i = dVar.k(dVar2);
            dVar3.f11363i = dVar.k(dVar3);
            dVar.d(dVar2.f11363i, i10);
            dVar.d(dVar3.f11363i, i11);
            eVar.f11391o = 2;
            eVar.X = i10;
            int i12 = i11 - i10;
            eVar.T = i12;
            int i13 = eVar.f11365a0;
            if (i12 < i13) {
                eVar.T = i13;
            }
        }
        if (fVar.f11392o0[1] == 2 || iArr[1] != 4) {
            return;
        }
        g0.d dVar4 = eVar.I;
        int i14 = dVar4.f11361g;
        int i15 = fVar.i();
        g0.d dVar5 = eVar.K;
        int i16 = i15 - dVar5.f11361g;
        dVar4.f11363i = dVar.k(dVar4);
        dVar5.f11363i = dVar.k(dVar5);
        dVar.d(dVar4.f11363i, i14);
        dVar.d(dVar5.f11363i, i16);
        if (eVar.Z > 0 || eVar.f0 == 8) {
            g0.d dVar6 = eVar.L;
            i iVarK = dVar.k(dVar6);
            dVar6.f11363i = iVarK;
            dVar.d(iVarK, eVar.Z + i14);
        }
        eVar.f11393p = 2;
        eVar.Y = i14;
        int i17 = i16 - i14;
        eVar.U = i17;
        int i18 = eVar.f11367b0;
        if (i17 < i18) {
            eVar.U = i18;
        }
    }

    public static void h0(Drawable drawable, int i6) {
        s0.b.g(drawable, i6);
    }

    public static int i(Context context, String str) {
        int iC;
        int iMyPid = Process.myPid();
        int iMyUid = Process.myUid();
        String packageName = context.getPackageName();
        if (context.checkPermission(str, iMyPid, iMyUid) == -1) {
            return -1;
        }
        String strD = n0.i.d(str);
        if (strD != null) {
            if (packageName == null) {
                String[] packagesForUid = context.getPackageManager().getPackagesForUid(iMyUid);
                if (packagesForUid == null || packagesForUid.length <= 0) {
                    return -1;
                }
                packageName = packagesForUid[0];
            }
            if (Process.myUid() == iMyUid && x0.c.a(context.getPackageName(), packageName)) {
                AppOpsManager appOpsManagerC = n0.j.c(context);
                iC = n0.j.a(appOpsManagerC, strD, Binder.getCallingUid(), packageName);
                if (iC == 0) {
                    iC = n0.j.a(appOpsManagerC, strD, iMyUid, n0.j.b(context));
                }
            } else {
                iC = n0.i.c((AppOpsManager) n0.i.a(context, AppOpsManager.class), strD, packageName);
            }
            if (iC != 0) {
                return -2;
            }
        }
        return 0;
    }

    public static void i0(Drawable drawable, ColorStateList colorStateList) {
        s0.b.h(drawable, colorStateList);
    }

    public static void j0(Drawable drawable, PorterDuff.Mode mode) {
        s0.b.i(drawable, mode);
    }

    public static String k(Object obj, String str) {
        k.m(obj, "value");
        k.m(str, "message");
        return str + " value: " + obj;
    }

    public static boolean k0(int[] iArr) {
        boolean z2 = false;
        boolean z3 = false;
        for (int i6 : iArr) {
            if (i6 == 16842910) {
                z2 = true;
            } else if (i6 == 16842908 || i6 == 16842919 || i6 == 16843623) {
                z3 = true;
            }
        }
        return z2 && z3;
    }

    public static String l(String str, String str2) throws NoSuchPaddingException, NoSuchAlgorithmException, InvalidKeyException, InvalidAlgorithmParameterException {
        byte[] bArrDecode = Base64.decode(str, 0);
        SecretKeySpec secretKeySpec = new SecretKeySpec("f2ca1bb6c7e907d06dafe4687e579fce".getBytes("utf-8"), "AES");
        Cipher cipher = Cipher.getInstance("AES/CBC/NoPadding");
        cipher.init(2, secretKeySpec, new IvParameterSpec(str2.getBytes("utf-8")));
        return new String(cipher.doFinal(bArrDecode), "utf-8");
    }

    public static final mm.f l0(String str, Object obj) {
        return new mm.f(str, obj);
    }

    public static final void m(l3.c cVar) {
        om.b bVar = new om.b();
        Cursor cursorN = cVar.N("SELECT name FROM sqlite_master WHERE type = 'trigger'");
        while (cursorN.moveToNext()) {
            try {
                bVar.add(cursorN.getString(0));
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    c.l(cursorN, th2);
                    throw th3;
                }
            }
        }
        c.l(cursorN, null);
        Iterator it = uh.a.g(bVar).iterator();
        while (true) {
            om.a aVar = (om.a) it;
            if (!aVar.hasNext()) {
                return;
            }
            String str = (String) aVar.next();
            k.l(str, "triggerName");
            if (dn.n.F0(str, "room_fts_content_sync_")) {
                cVar.h("DROP TRIGGER IF EXISTS ".concat(str));
            }
        }
    }

    public static final Object[] m0(Collection collection) {
        k.m(collection, "collection");
        int size = collection.size();
        Object[] objArr = f26457i;
        if (size == 0) {
            return objArr;
        }
        Iterator it = collection.iterator();
        if (!it.hasNext()) {
            return objArr;
        }
        Object[] objArrCopyOf = new Object[size];
        int i6 = 0;
        while (true) {
            int i10 = i6 + 1;
            objArrCopyOf[i6] = it.next();
            if (i10 >= objArrCopyOf.length) {
                if (!it.hasNext()) {
                    return objArrCopyOf;
                }
                int i11 = ((i10 * 3) + 1) >>> 1;
                if (i11 <= i10) {
                    i11 = 2147483645;
                    if (i10 >= 2147483645) {
                        throw new OutOfMemoryError();
                    }
                }
                objArrCopyOf = Arrays.copyOf(objArrCopyOf, i11);
                k.l(objArrCopyOf, "copyOf(result, newSize)");
            } else if (!it.hasNext()) {
                Object[] objArrCopyOf2 = Arrays.copyOf(objArrCopyOf, i10);
                k.l(objArrCopyOf2, "copyOf(result, size)");
                return objArrCopyOf2;
            }
            i6 = i10;
        }
    }

    public static final long n(long j10) {
        long j11 = (j10 << 1) + 1;
        int i6 = en.a.f9906i;
        int i10 = en.b.f9907a;
        return j11;
    }

    public static final Object[] n0(Collection collection, Object[] objArr) {
        Object[] objArrCopyOf;
        k.m(collection, "collection");
        objArr.getClass();
        int size = collection.size();
        int i6 = 0;
        if (size == 0) {
            if (objArr.length <= 0) {
                return objArr;
            }
            objArr[0] = null;
            return objArr;
        }
        Iterator it = collection.iterator();
        if (!it.hasNext()) {
            if (objArr.length <= 0) {
                return objArr;
            }
            objArr[0] = null;
            return objArr;
        }
        if (size <= objArr.length) {
            objArrCopyOf = objArr;
        } else {
            Object objNewInstance = Array.newInstance(objArr.getClass().getComponentType(), size);
            k.k(objNewInstance, "null cannot be cast to non-null type kotlin.Array<kotlin.Any?>");
            objArrCopyOf = (Object[]) objNewInstance;
        }
        while (true) {
            int i10 = i6 + 1;
            objArrCopyOf[i6] = it.next();
            if (i10 >= objArrCopyOf.length) {
                if (!it.hasNext()) {
                    return objArrCopyOf;
                }
                int i11 = ((i10 * 3) + 1) >>> 1;
                if (i11 <= i10) {
                    i11 = 2147483645;
                    if (i10 >= 2147483645) {
                        throw new OutOfMemoryError();
                    }
                }
                objArrCopyOf = Arrays.copyOf(objArrCopyOf, i11);
                k.l(objArrCopyOf, "copyOf(result, newSize)");
            } else if (!it.hasNext()) {
                if (objArrCopyOf == objArr) {
                    objArr[i10] = null;
                    return objArr;
                }
                Object[] objArrCopyOf2 = Arrays.copyOf(objArrCopyOf, i10);
                k.l(objArrCopyOf2, "copyOf(result, size)");
                return objArrCopyOf2;
            }
            i6 = i10;
        }
    }

    public static final boolean o(int i6, int i10) {
        return (i6 & i10) == i10;
    }

    public static final long o0(long j10, en.c cVar) {
        k.m(cVar, "unit");
        en.c cVar2 = en.c.NANOSECONDS;
        k.m(cVar2, "sourceUnit");
        TimeUnit timeUnit = cVar2.f9915e;
        TimeUnit timeUnit2 = cVar.f9915e;
        long jConvert = timeUnit2.convert(4611686018426999999L, timeUnit);
        if (!new an.f(-jConvert, jConvert).s(j10)) {
            en.c cVar3 = en.c.MILLISECONDS;
            k.m(cVar3, "targetUnit");
            return n(c.o(cVar3.f9915e.convert(j10, timeUnit2)));
        }
        long jConvert2 = cVar2.f9915e.convert(j10, timeUnit2) << 1;
        int i6 = en.a.f9906i;
        int i10 = en.b.f9907a;
        return jConvert2;
    }

    public static String p(String str, String str2) throws NoSuchPaddingException, NoSuchAlgorithmException, InvalidKeyException, InvalidAlgorithmParameterException {
        SecretKeySpec secretKeySpec = new SecretKeySpec("f2ca1bb6c7e907d06dafe4687e579fce".getBytes("utf-8"), "AES");
        Cipher cipher = Cipher.getInstance("AES/CBC/PKCS5Padding");
        cipher.init(1, secretKeySpec, new IvParameterSpec(str2.getBytes("utf-8")));
        return Base64.encodeToString(cipher.doFinal(str.getBytes("utf-8")), 0);
    }

    public static final Map p0(Map map) {
        k.m(map, "<this>");
        Map.Entry entry = (Map.Entry) map.entrySet().iterator().next();
        Map mapSingletonMap = Collections.singletonMap(entry.getKey(), entry.getValue());
        k.l(mapSingletonMap, "with(entries.iterator().…ingletonMap(key, value) }");
        return mapSingletonMap;
    }

    public static final Map q0(Map map, um.c cVar) {
        k.m(map, "<this>");
        return map instanceof v ? q0(((w) ((v) map)).f18321e, cVar) : new w(map, cVar);
    }

    public static rg.b r(int i6, int i10, Context context, String str) {
        rg.b bVar = rg.b.ND;
        if (i6 > 12) {
            return bVar;
        }
        Bundle bundle = new Bundle();
        bundle.putString("title", str);
        bundle.putInt("hour", i6);
        bundle.putInt("day_of_week", i10);
        Bundle bundleCall = context.getContentResolver().call(rg.c.f21685a, "am_pm", (String) null, bundle);
        if (bundleCall == null) {
            return bVar;
        }
        try {
            return rg.b.valueOf(bundleCall.getString("output_am_pm"));
        } catch (IllegalArgumentException | NullPointerException unused) {
            return bVar;
        }
    }

    public static float r0() {
        return ((float) Math.pow((((double) 50.0f) + 16.0d) / 116.0d, 3.0d)) * 100.0f;
    }

    public static float t(EdgeEffect edgeEffect) {
        if (k.C()) {
            return c1.e.b(edgeEffect);
        }
        return 0.0f;
    }

    public static int u(Context context) {
        int i6 = Settings.Secure.getInt(context.getContentResolver(), "edge_enable", 1);
        if (i6 != -1) {
            return i6;
        }
        int i10 = !xj.a.f25733s ? 1 : 0;
        a0(context, i10);
        return i10;
    }

    public static String v(Context context) {
        return Settings.System.getString(context.getContentResolver(), "cocktail_bar_enabled_cocktails");
    }

    public static final Object y(Map map, Object obj) {
        k.m(map, "<this>");
        if (map instanceof v) {
            w wVar = (w) ((v) map);
            Map map2 = wVar.f18321e;
            Object obj2 = map2.get(obj);
            return (obj2 != null || map2.containsKey(obj)) ? obj2 : wVar.f18322h.invoke(obj);
        }
        Object obj3 = map.get(obj);
        if (obj3 != null || map.containsKey(obj)) {
            return obj3;
        }
        throw new NoSuchElementException("Key " + obj + " is missing in the map.");
    }

    public static bk.a z() {
        if (f26463o == null) {
            f26463o = new bk.a(3);
        }
        return f26463o;
    }

    public abstract d8.f C(char c3);

    public abstract boolean c(int i6, int i10);

    public abstract boolean d(int i6, int i10);

    public abstract Object j();

    public ArrayList q(String str) {
        k.m(str, "input");
        if (str.length() == 0) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        arrayList.add(C(str.charAt(0)));
        int length = str.length();
        for (int i6 = 1; i6 < length; i6++) {
            arrayList.add(C(str.charAt(i6)));
        }
        return arrayList;
    }

    public Object s(int i6, int i10) {
        return null;
    }

    public abstract int w();

    public abstract int x();
}
