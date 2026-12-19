package k9;

import a4.j;
import android.R;
import android.animation.Animator;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.Looper;
import android.os.PersistableBundle;
import android.os.Trace;
import android.os.UserHandle;
import android.provider.Settings;
import android.support.v4.media.e;
import android.util.AttributeSet;
import android.util.Log;
import android.util.Property;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.Window;
import android.widget.ImageView;
import androidx.appcompat.widget.b3;
import androidx.appcompat.widget.x2;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.a1;
import androidx.recyclerview.widget.p2;
import androidx.recyclerview.widget.t;
import androidx.recyclerview.widget.v;
import androidx.recyclerview.widget.w;
import androidx.recyclerview.widget.x1;
import com.facebook.shimmer.ShimmerFrameLayout;
import com.google.android.setupcompat.internal.TemplateLayout;
import com.honeyspace.transition.data.AppTransitionParams;
import com.samsung.android.sdk.cover.ScoverState;
import com.samsung.app.honeyspace.edge.controller.CocktailBarUiController;
import dagger.MembersInjector;
import f.s0;
import f3.d0;
import g0.f;
import gi.k;
import j4.d;
import java.io.FileInputStream;
import java.io.IOException;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Locale;
import java.util.Map;
import java.util.WeakHashMap;
import java.util.concurrent.Executor;
import java.util.logging.Level;
import java.util.logging.Logger;
import k0.i;
import k4.n;
import k4.q;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.ExecutorsKt;
import n0.g;
import v1.h;
import xn.s;
import y0.b1;
import y0.c1;
import y0.l0;
import y0.q0;
import y0.y0;
import y0.z1;

/* JADX INFO: loaded from: classes.dex */
public abstract class a implements MembersInjector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static int f16191e = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static volatile d f16192h = null;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static volatile j4.c f16193i = null;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final i f16194j = new i(1);

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final int[] f16195k = {R.attr.theme, com.sec.android.app.launcher.R.attr.theme};

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final int[] f16196l = {com.sec.android.app.launcher.R.attr.materialThemeOverlay};

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static zj.a f16197m = null;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static boolean f16198n = false;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static long f16199o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static Method f16200p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static String f16201q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static PackageInfo f16202r;

    public static final View A(ViewGroup viewGroup, int i6) {
        View childAt = viewGroup.getChildAt(i6);
        if (childAt != null) {
            return childAt;
        }
        StringBuilder sbF = b3.f("Index: ", i6, ", Size: ");
        sbF.append(viewGroup.getChildCount());
        throw new IndexOutOfBoundsException(sbF.toString());
    }

    public static final b1 B(ViewGroup viewGroup) {
        k.m(viewGroup, "<this>");
        return new b1(0, viewGroup);
    }

    public static int C(int i6, View view) {
        Context context = view.getContext();
        TypedValue typedValueC0 = s.c0(view.getContext(), i6, view.getClass().getCanonicalName());
        int i10 = typedValueC0.resourceId;
        if (i10 == 0) {
            return typedValueC0.data;
        }
        Object obj = g.f17990a;
        return o0.c.a(context, i10);
    }

    public static int D(Context context, int i6, int i10) {
        TypedValue typedValueA0 = s.a0(context, i6);
        if (typedValueA0 == null) {
            return i10;
        }
        int i11 = typedValueA0.resourceId;
        if (i11 == 0) {
            return typedValueA0.data;
        }
        Object obj = g.f17990a;
        return o0.c.a(context, i11);
    }

    public static ColorStateList E(Context context, TypedArray typedArray, int i6) {
        int resourceId;
        ColorStateList colorStateListC;
        return (!typedArray.hasValue(i6) || (resourceId = typedArray.getResourceId(i6, 0)) == 0 || (colorStateListC = g.c(context, resourceId)) == null) ? typedArray.getColorStateList(i6) : colorStateListC;
    }

    public static ColorStateList F(Context context, x2 x2Var, int i6) {
        int i10;
        ColorStateList colorStateListC;
        return (!x2Var.l(i6) || (i10 = x2Var.i(i6, 0)) == 0 || (colorStateListC = g.c(context, i10)) == null) ? x2Var.b(i6) : colorStateListC;
    }

    public static int G(Context context) {
        try {
            return context.getPackageManager().getPackageInfo("com.sec.android.diagmonagent", 0).versionCode;
        } catch (PackageManager.NameNotFoundException unused) {
            s.o("DMA Client is not exist");
            return 0;
        }
    }

    public static final b1 H(ViewGroup viewGroup) {
        k.m(viewGroup, "<this>");
        return new b1(4, new c1(viewGroup, null));
    }

    public static Drawable I(Context context, TypedArray typedArray, int i6) {
        int resourceId;
        Drawable drawableE;
        return (!typedArray.hasValue(i6) || (resourceId = typedArray.getResourceId(i6, 0)) == 0 || (drawableE = c.E(context, resourceId)) == null) ? typedArray.getDrawable(i6) : drawableE;
    }

    public static int J() {
        zj.a aVar = f16197m;
        if (aVar != null) {
            return aVar.getEdgeArea();
        }
        u0("getEdgeArea");
        return 1;
    }

    public static int K() {
        Method methodD = c.D("com.samsung.android.widget.SemHoverPopupWindow", "hidden_TYPE_NONE", new Class[0]);
        Object objM0 = methodD != null ? c.m0(null, methodD, new Object[0]) : null;
        if (objM0 instanceof Integer) {
            return ((Integer) objM0).intValue();
        }
        return 0;
    }

    public static int L(Context context) {
        String strJ = h7.c.a(context).j(context, h7.a.CONFIG_LAYOUT_GRAVITY);
        if (strJ == null) {
            return 0;
        }
        String lowerCase = strJ.toLowerCase(Locale.ROOT);
        lowerCase.getClass();
        if (lowerCase.equals("center")) {
            return 17;
        }
        return !lowerCase.equals("start") ? 0 : 8388611;
    }

    public static long M(PackageInfo packageInfo) {
        return p0.a.b(packageInfo);
    }

    public static String N(FileInputStream fileInputStream) {
        int i6;
        try {
            MessageDigest messageDigest = MessageDigest.getInstance("MD5");
            byte[] bArr = new byte[1024];
            while (true) {
                int i10 = fileInputStream.read(bArr, 0, 1024);
                if (i10 <= 0) {
                    break;
                }
                messageDigest.update(bArr, 0, i10);
                try {
                    fileInputStream.close();
                } catch (IOException e3) {
                    e3.printStackTrace();
                }
            }
            byte[] bArrDigest = messageDigest.digest();
            StringBuffer stringBuffer = new StringBuffer();
            for (byte b3 : bArrDigest) {
                stringBuffer.append(Integer.toString((b3 & 255) + 256, 16).substring(1));
            }
            String string = stringBuffer.toString();
            try {
                return string;
            } catch (IOException e10) {
                return string;
            }
        } catch (IOException | NoSuchAlgorithmException e11) {
            e11.printStackTrace();
            return "";
        } finally {
            fileInputStream.close();
        }
    }

    public static String O(Context context) {
        if (f16201q == null) {
            PackageInfo packageInfoR = R(context);
            if (packageInfoR != null) {
                f16201q = packageInfoR.versionName;
            } else {
                f16201q = "";
            }
        }
        return f16201q;
    }

    public static int P(Context context) {
        try {
            return Settings.System.getInt(context.getContentResolver(), "pinned_edge_width");
        } catch (Settings.SettingNotFoundException e3) {
            Log.w("SeslDisplayUtils", "Failed get EdgeWidth " + e3.toString());
            return 0;
        }
    }

    public static final CoroutineDispatcher Q(d0 d0Var) {
        k.m(d0Var, "<this>");
        Map map = d0Var.f10180k;
        Object objFrom = map.get("QueryDispatcher");
        if (objFrom == null) {
            Executor executor = d0Var.f10171b;
            if (executor == null) {
                k.Z("internalQueryExecutor");
                throw null;
            }
            objFrom = ExecutorsKt.from(executor);
            map.put("QueryDispatcher", objFrom);
        }
        k.k(objFrom, "null cannot be cast to non-null type kotlinx.coroutines.CoroutineDispatcher");
        return (CoroutineDispatcher) objFrom;
    }

    public static PackageInfo R(Context context) {
        if (f16202r == null) {
            String packageName = context.getPackageName();
            PackageManager packageManager = context.getPackageManager();
            if (packageManager != null) {
                try {
                    f16202r = packageManager.getPackageInfo(packageName, AppTransitionParams.TransitionParams.FLAG_SCALE);
                } catch (PackageManager.NameNotFoundException unused) {
                    s.o(packageName + " is not found");
                }
            }
        }
        return f16202r;
    }

    public static final CoroutineDispatcher S(d0 d0Var) {
        k.m(d0Var, "<this>");
        Map map = d0Var.f10180k;
        Object objFrom = map.get("TransactionDispatcher");
        if (objFrom == null) {
            s0 s0Var = d0Var.f10172c;
            if (s0Var == null) {
                k.Z("internalTransactionExecutor");
                throw null;
            }
            objFrom = ExecutorsKt.from(s0Var);
            map.put("TransactionDispatcher", objFrom);
        }
        k.k(objFrom, "null cannot be cast to non-null type kotlinx.coroutines.CoroutineDispatcher");
        return (CoroutineDispatcher) objFrom;
    }

    public static SimpleDateFormat T(int i6, int i10) {
        String str;
        String str2;
        StringBuilder sb2 = new StringBuilder();
        if (i6 == 0) {
            str = "EEEE, MMMM d, yyyy";
        } else if (i6 == 1) {
            str = "MMMM d, yyyy";
        } else if (i6 == 2) {
            str = "MMM d, yyyy";
        } else {
            if (i6 != 3) {
                throw new IllegalArgumentException(e.l("Unknown DateFormat style: ", i6));
            }
            str = "M/d/yy";
        }
        sb2.append(str);
        sb2.append(" ");
        if (i10 == 0 || i10 == 1) {
            str2 = "h:mm:ss a z";
        } else if (i10 == 2) {
            str2 = "h:mm:ss a";
        } else {
            if (i10 != 3) {
                throw new IllegalArgumentException(e.l("Unknown DateFormat style: ", i10));
            }
            str2 = "h:mm a";
        }
        sb2.append(str2);
        return new SimpleDateFormat(sb2.toString(), Locale.US);
    }

    public static boolean U(Intent intent) {
        if (intent == null) {
            return false;
        }
        return intent.getBooleanExtra("isSetupFlow", false);
    }

    public static boolean V(int i6) {
        return i6 != 0 && r0.a.f(i6) > 0.5d;
    }

    public static boolean W() {
        try {
            if (f16200p == null) {
                return Trace.isEnabled();
            }
        } catch (NoClassDefFoundError | NoSuchMethodError unused) {
        }
        try {
            if (f16200p == null) {
                f16199o = Trace.class.getField("TRACE_TAG_APP").getLong(null);
                f16200p = Trace.class.getMethod("isTagEnabled", Long.TYPE);
            }
            return ((Boolean) f16200p.invoke(null, Long.valueOf(f16199o))).booleanValue();
        } catch (Exception e3) {
            if (!(e3 instanceof InvocationTargetException)) {
                Log.v("Trace", "Unable to call isTagEnabled via reflection", e3);
                return false;
            }
            Throwable cause = e3.getCause();
            if (cause instanceof RuntimeException) {
                throw ((RuntimeException) cause);
            }
            throw new RuntimeException(cause);
        }
    }

    public static boolean X(Context context) {
        return context.getResources().getConfiguration().fontScale >= 1.3f;
    }

    public static boolean Y(View view) {
        WeakHashMap weakHashMap = y0.f25901a;
        return l0.d(view) == 1;
    }

    public static boolean Z() {
        return J() == 0;
    }

    public static float a(float f10) {
        return f10 <= 0.04045f ? f10 / 12.92f : (float) Math.pow((f10 + 0.055f) / 1.055f, 2.4000000953674316d);
    }

    public static boolean a0(Context context) {
        TypedValue typedValue = new TypedValue();
        context.getTheme().resolveAttribute(com.sec.android.app.launcher.R.attr.isLightTheme, typedValue, true);
        return typedValue.data != 0;
    }

    public static float b(float f10) {
        return f10 <= 0.0031308f ? f10 * 12.92f : (float) ((Math.pow(f10, 0.4166666567325592d) * 1.0549999475479126d) - 0.054999999701976776d);
    }

    public static boolean b0(Context context) {
        try {
            return Settings.System.getInt(context.getContentResolver(), "panel_mode", 0) == 1;
        } catch (Exception e3) {
            Log.w("SeslDisplayUtils", "Failed get panel mode " + e3.toString());
            return false;
        }
    }

    /* JADX WARN: Code duplicated, block: B:172:0x0273  */
    /* JADX WARN: Code duplicated, block: B:192:0x02cc  */
    /* JADX WARN: Code duplicated, block: B:194:0x02cf  */
    /* JADX WARN: Code duplicated, block: B:196:0x02d5  */
    /* JADX WARN: Code duplicated, block: B:198:0x02f6  */
    /* JADX WARN: Code duplicated, block: B:285:0x04b8  */
    /* JADX WARN: Code duplicated, block: B:397:0x06b8  */
    /* JADX WARN: Code duplicated, block: B:398:0x06ba  */
    /* JADX WARN: Code duplicated, block: B:401:0x06c5  */
    /* JADX WARN: Code duplicated, block: B:402:0x06c8  */
    /* JADX WARN: Code duplicated, block: B:405:0x06ce  */
    /* JADX WARN: Code duplicated, block: B:406:0x06d1  */
    /* JADX WARN: Code duplicated, block: B:409:0x06d7  */
    /* JADX WARN: Code duplicated, block: B:411:0x06df  */
    /* JADX WARN: Code duplicated, block: B:413:0x06e6  */
    /* JADX WARN: Code duplicated, block: B:415:0x06e9  */
    /* JADX WARN: Code duplicated, block: B:417:0x06ed A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:427:0x0709 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:50:0x00d3  */
    /* JADX WARN: Code duplicated, block: B:60:0x00f3  */
    public static void c(f fVar, e0.d dVar, ArrayList arrayList, int i6) {
        int i10;
        g0.b[] bVarArr;
        int i11;
        int i12;
        boolean z2;
        boolean z3;
        boolean z9;
        boolean z10;
        boolean z11;
        boolean z12;
        boolean z13;
        g0.d[] dVarArr;
        int i13;
        g0.b[] bVarArr2;
        g0.e eVar;
        int i14;
        int i15;
        int i16;
        int i17;
        int i18;
        g0.e eVar2;
        e0.i iVar;
        e0.i iVar2;
        g0.d dVar2;
        g0.d dVar3;
        e0.i iVar3;
        g0.e eVar3;
        g0.d[] dVarArr2;
        g0.e eVar4;
        int i19;
        g0.d dVar4;
        g0.d dVar5;
        e0.i iVar4;
        g0.d dVar6;
        e0.i iVar5;
        g0.e eVar5;
        e0.i iVar6;
        int size;
        g0.d dVar7;
        g0.e eVar6;
        int i20;
        g0.e eVar7;
        int i21;
        f fVar2 = fVar;
        int i22 = 2;
        if (i6 == 0) {
            i10 = fVar2.f11411y0;
            bVarArr = fVar2.B0;
            i11 = 0;
        } else {
            i10 = fVar2.f11412z0;
            bVarArr = fVar2.A0;
            i11 = 2;
        }
        int i23 = 0;
        while (i23 < i10) {
            g0.b bVar = bVarArr[i23];
            boolean z14 = bVar.f11345q;
            int i24 = 3;
            int i25 = 8;
            int i26 = 1;
            g0.e eVar8 = bVar.f11329a;
            if (z14) {
                i12 = i23;
                z2 = true;
            } else {
                int i27 = bVar.f11340l;
                int i28 = i27 * 2;
                g0.e eVar9 = eVar8;
                g0.e eVar10 = eVar9;
                boolean z15 = false;
                while (!z15) {
                    bVar.f11337i += i26;
                    eVar9.f11386l0[i27] = null;
                    eVar9.f11384k0[i27] = null;
                    int i29 = eVar9.f0;
                    g0.d[] dVarArr3 = eVar9.P;
                    if (i29 != i25) {
                        eVar9.h(i27);
                        dVarArr3[i28].d();
                        int i30 = i28 + 1;
                        dVarArr3[i30].d();
                        dVarArr3[i28].d();
                        dVarArr3[i30].d();
                        if (bVar.f11330b == null) {
                            bVar.f11330b = eVar9;
                        }
                        bVar.f11332d = eVar9;
                        int i31 = eVar9.f11392o0[i27];
                        if (i31 == i24 && ((i21 = eVar9.f11397t[i27]) == 0 || i21 == i24 || i21 == i22)) {
                            bVar.f11338j++;
                            float f10 = eVar9.f11382j0[i27];
                            if (f10 > 0.0f) {
                                bVar.f11339k += f10;
                            }
                            if (eVar9.f0 != 8 && i31 == 3 && (i21 == 0 || i21 == 3)) {
                                if (f10 < 0.0f) {
                                    bVar.f11342n = true;
                                } else {
                                    bVar.f11343o = true;
                                }
                                if (bVar.f11336h == null) {
                                    bVar.f11336h = new ArrayList();
                                }
                                bVar.f11336h.add(eVar9);
                            }
                            if (bVar.f11334f == null) {
                                bVar.f11334f = eVar9;
                            }
                            g0.e eVar11 = bVar.f11335g;
                            if (eVar11 != null) {
                                eVar11.f11384k0[i27] = eVar9;
                            }
                            bVar.f11335g = eVar9;
                        }
                    }
                    g0.e eVar12 = eVar10;
                    if (eVar12 != eVar9) {
                        eVar12.f11386l0[i27] = eVar9;
                    }
                    g0.d dVar8 = dVarArr3[i28 + 1].f11360f;
                    if (dVar8 != null) {
                        eVar7 = dVar8.f11358d;
                        g0.d dVar9 = eVar7.P[i28].f11360f;
                        if (dVar9 == null || dVar9.f11358d != eVar9) {
                            eVar7 = null;
                        }
                    } else {
                        eVar7 = null;
                    }
                    if (eVar7 == null) {
                        eVar7 = eVar9;
                        z15 = true;
                    }
                    eVar10 = eVar9;
                    i23 = i23;
                    i26 = 1;
                    i25 = 8;
                    i22 = 2;
                    eVar9 = eVar7;
                    i24 = 3;
                }
                i12 = i23;
                g0.e eVar13 = bVar.f11330b;
                if (eVar13 != null) {
                    eVar13.P[i28].d();
                }
                g0.e eVar14 = bVar.f11332d;
                if (eVar14 != null) {
                    eVar14.P[i28 + 1].d();
                }
                bVar.f11331c = eVar9;
                if (i27 == 0 && bVar.f11341m) {
                    bVar.f11333e = eVar9;
                } else {
                    bVar.f11333e = eVar8;
                }
                bVar.f11344p = bVar.f11343o && bVar.f11342n;
                z2 = true;
            }
            bVar.f11345q = z2;
            if (arrayList == 0 || arrayList.contains(eVar8)) {
                g0.e eVar15 = bVar.f11331c;
                g0.e eVar16 = bVar.f11330b;
                g0.e eVar17 = bVar.f11332d;
                g0.e eVar18 = bVar.f11333e;
                float f11 = bVar.f11339k;
                boolean z16 = fVar2.f11392o0[i6] == 2;
                if (i6 == 0) {
                    int i32 = eVar18.f11378h0;
                    boolean z17 = i32 == 0;
                    z9 = i32 == 1;
                    if (i32 == 2) {
                        z10 = z17;
                        z11 = z9;
                        z12 = z10;
                        z13 = true;
                    } else {
                        z3 = z17;
                        z11 = z9;
                        z12 = z3;
                        z13 = false;
                    }
                } else {
                    int i33 = eVar18.f11380i0;
                    boolean z18 = i33 == 0;
                    boolean z19 = i33 == 1;
                    if (i33 == 2) {
                        z10 = z18;
                        z9 = z19;
                        z11 = z9;
                        z12 = z10;
                        z13 = true;
                    } else {
                        z3 = z18;
                        z9 = z19;
                        z11 = z9;
                        z12 = z3;
                        z13 = false;
                    }
                }
                g0.e eVar19 = eVar8;
                boolean z20 = false;
                while (true) {
                    dVarArr = fVar2.P;
                    if (z20) {
                        break;
                    }
                    boolean z21 = z20;
                    g0.d dVar10 = eVar19.P[i11];
                    int i34 = z13 ? 1 : 4;
                    int iD = dVar10.d();
                    int[] iArr = eVar19.f11392o0;
                    int i35 = i10;
                    g0.b[] bVarArr3 = bVarArr;
                    boolean z22 = iArr[i6] == 3 && eVar19.f11397t[i6] == 0;
                    g0.d dVar11 = dVar10.f11360f;
                    if (dVar11 != null && eVar19 != eVar8) {
                        iD = dVar11.d() + iD;
                    }
                    int i36 = iD;
                    if (z13 && eVar19 != eVar8 && eVar19 != eVar16) {
                        i34 = 8;
                    }
                    g0.d dVar12 = dVar10.f11360f;
                    if (dVar12 != null) {
                        if (eVar19 == eVar16) {
                            dVar.f(dVar10.f11363i, dVar12.f11363i, i36, 6);
                        } else {
                            dVar.f(dVar10.f11363i, dVar12.f11363i, i36, 8);
                        }
                        if (z22 && !z13) {
                            i34 = 5;
                        }
                        dVar.e(dVar10.f11363i, dVar10.f11360f.f11363i, i36, (eVar19 == eVar16 && z13 && eVar19.R[i6]) ? 5 : i34);
                    } else {
                        bVar = bVar;
                        eVar8 = eVar8;
                    }
                    g0.d[] dVarArr4 = eVar19.P;
                    if (z16) {
                        if (eVar19.f0 == 8 || iArr[i6] != 3) {
                            i20 = 0;
                        } else {
                            i20 = 0;
                            dVar.f(dVarArr4[i11 + 1].f11363i, dVarArr4[i11].f11363i, 0, 5);
                        }
                        dVar.f(dVarArr4[i11].f11363i, dVarArr[i11].f11363i, i20, 8);
                    }
                    g0.d dVar13 = dVarArr4[i11 + 1].f11360f;
                    if (dVar13 != null) {
                        eVar6 = dVar13.f11358d;
                        g0.d dVar14 = eVar6.P[i11].f11360f;
                        if (dVar14 == null || dVar14.f11358d != eVar19) {
                            eVar6 = null;
                        }
                    } else {
                        eVar6 = null;
                    }
                    if (eVar6 != null) {
                        eVar19 = eVar6;
                        z20 = z21;
                    } else {
                        z20 = true;
                    }
                    eVar18 = eVar18;
                    i10 = i35;
                    bVarArr = bVarArr3;
                    eVar8 = eVar8;
                    bVar = bVar;
                }
                g0.b bVar2 = bVar;
                g0.e eVar20 = eVar18;
                g0.e eVar21 = eVar8;
                i13 = i10;
                bVarArr2 = bVarArr;
                if (eVar17 != null) {
                    int i37 = i11 + 1;
                    if (eVar15.P[i37].f11360f != null) {
                        g0.d dVar15 = eVar17.P[i37];
                        if ((eVar17.f11392o0[i6] == 3 && eVar17.f11397t[i6] == 0) && !z13) {
                            g0.d dVar16 = dVar15.f11360f;
                            if (dVar16.f11358d == fVar2) {
                                dVar.e(dVar15.f11363i, dVar16.f11363i, -dVar15.d(), 5);
                            } else if (z13) {
                                dVar7 = dVar15.f11360f;
                                if (dVar7.f11358d == fVar2) {
                                    dVar.e(dVar15.f11363i, dVar7.f11363i, -dVar15.d(), 4);
                                }
                            }
                        } else if (z13) {
                            dVar7 = dVar15.f11360f;
                            if (dVar7.f11358d == fVar2) {
                                dVar.e(dVar15.f11363i, dVar7.f11363i, -dVar15.d(), 4);
                            }
                        }
                        dVar.g(dVar15.f11363i, eVar15.P[i37].f11360f.f11363i, -dVar15.d(), 6);
                    }
                }
                if (z16) {
                    int i38 = i11 + 1;
                    e0.i iVar7 = dVarArr[i38].f11363i;
                    g0.d dVar17 = eVar15.P[i38];
                    dVar.f(iVar7, dVar17.f11363i, dVar17.d(), 8);
                }
                ArrayList arrayList2 = bVar2.f11336h;
                if (arrayList2 != null && (size = arrayList2.size()) > 1) {
                    float f12 = (!bVar2.f11342n || bVar2.f11344p) ? f11 : bVar2.f11338j;
                    g0.e eVar22 = null;
                    int i39 = 0;
                    float f13 = 0.0f;
                    while (i39 < size) {
                        g0.e eVar23 = (g0.e) arrayList2.get(i39);
                        float f14 = eVar23.f11382j0[i6];
                        g0.d[] dVarArr5 = eVar23.P;
                        if (f14 < 0.0f) {
                            if (bVar2.f11344p) {
                                dVar.e(dVarArr5[i11 + 1].f11363i, dVarArr5[i11].f11363i, 0, 4);
                            } else {
                                f14 = 1.0f;
                            }
                            arrayList2 = arrayList2;
                            size = size;
                            i39++;
                            size = size;
                            arrayList2 = arrayList2;
                        }
                        if (f14 == 0.0f) {
                            dVar.e(dVarArr5[i11 + 1].f11363i, dVarArr5[i11].f11363i, 0, 8);
                            arrayList2 = arrayList2;
                            size = size;
                        } else {
                            if (eVar22 != null) {
                                g0.d[] dVarArr6 = eVar22.P;
                                e0.i iVar8 = dVarArr6[i11].f11363i;
                                int i40 = i11 + 1;
                                e0.i iVar9 = dVarArr6[i40].f11363i;
                                e0.i iVar10 = dVarArr5[i11].f11363i;
                                e0.i iVar11 = dVarArr5[i40].f11363i;
                                e0.c cVarL = dVar.l();
                                cVarL.f9139b = 0.0f;
                                if (f12 == 0.0f || f13 == f14) {
                                    cVarL.f9141d.c(iVar8, 1.0f);
                                    cVarL.f9141d.c(iVar9, -1.0f);
                                    cVarL.f9141d.c(iVar11, 1.0f);
                                    cVarL.f9141d.c(iVar10, -1.0f);
                                } else if (f13 == 0.0f) {
                                    cVarL.f9141d.c(iVar8, 1.0f);
                                    cVarL.f9141d.c(iVar9, -1.0f);
                                } else if (f14 == 0.0f) {
                                    cVarL.f9141d.c(iVar10, 1.0f);
                                    cVarL.f9141d.c(iVar11, -1.0f);
                                } else {
                                    float f15 = (f13 / f12) / (f14 / f12);
                                    cVarL.f9141d.c(iVar8, 1.0f);
                                    cVarL.f9141d.c(iVar9, -1.0f);
                                    cVarL.f9141d.c(iVar11, f15);
                                    cVarL.f9141d.c(iVar10, -f15);
                                }
                                dVar.c(cVarL);
                            } else {
                                f14 = f14;
                            }
                            f13 = f14;
                            eVar22 = eVar23;
                        }
                        i39++;
                        size = size;
                        arrayList2 = arrayList2;
                    }
                }
                if (eVar16 == null || !(eVar16 == eVar17 || z13)) {
                    eVar = eVar17;
                    i14 = i12;
                    g0.e eVar24 = eVar21;
                    if (!z12 || eVar16 == null) {
                        int i41 = 8;
                        if (z11 && eVar16 != null) {
                            int i42 = bVar2.f11338j;
                            boolean z23 = i42 > 0 && bVar2.f11337i == i42;
                            g0.e eVar25 = eVar16;
                            g0.e eVar26 = eVar25;
                            while (eVar25 != null) {
                                g0.e eVar27 = eVar25.f11386l0[i6];
                                while (eVar27 != null && eVar27.f0 == i41) {
                                    eVar27 = eVar27.f11386l0[i6];
                                }
                                if (eVar25 == eVar16 || eVar25 == eVar || eVar27 == null) {
                                    eVar26 = eVar26;
                                    i14 = i14;
                                    i18 = i41;
                                } else {
                                    g0.e eVar28 = eVar27 == eVar ? null : eVar27;
                                    g0.d[] dVarArr7 = eVar25.P;
                                    g0.d dVar18 = dVarArr7[i11];
                                    e0.i iVar12 = dVar18.f11363i;
                                    int i43 = i11 + 1;
                                    e0.i iVar13 = eVar26.P[i43].f11363i;
                                    int iD2 = dVar18.d();
                                    int iD3 = dVarArr7[i43].d();
                                    if (eVar28 != null) {
                                        dVar2 = eVar28.P[i11];
                                        iVar = dVar2.f11363i;
                                        eVar2 = eVar28;
                                        g0.d dVar19 = dVar2.f11360f;
                                        iVar2 = dVar19 != null ? dVar19.f11363i : null;
                                    } else {
                                        eVar2 = eVar28;
                                        g0.d dVar20 = eVar.P[i11];
                                        iVar = dVar20 != null ? dVar20.f11363i : null;
                                        iVar2 = dVarArr7[i43].f11363i;
                                        dVar2 = dVar20;
                                    }
                                    int iD4 = dVar2 != null ? dVar2.d() + iD3 : iD3;
                                    int iD5 = eVar26.P[i43].d() + iD2;
                                    int i44 = z23 ? 8 : 4;
                                    if (iVar12 == null || iVar13 == null || iVar == null || iVar2 == null) {
                                        i18 = 8;
                                    } else {
                                        i18 = 8;
                                        dVar.b(iVar12, iVar13, iD5, 0.5f, iVar, iVar2, iD4, i44);
                                    }
                                    eVar27 = eVar2;
                                }
                                eVar26 = eVar25.f0 != i18 ? eVar25 : eVar26;
                                eVar25 = eVar27;
                                i41 = i18;
                                i14 = i14;
                            }
                            i15 = i14;
                            g0.d dVar21 = eVar16.P[i11];
                            g0.d dVar22 = eVar24.P[i11].f11360f;
                            int i45 = i11 + 1;
                            g0.d dVar23 = eVar.P[i45];
                            g0.d dVar24 = eVar15.P[i45].f11360f;
                            if (dVar22 != null) {
                                if (eVar16 != eVar) {
                                    i17 = 5;
                                    dVar.e(dVar21.f11363i, dVar22.f11363i, dVar21.d(), 5);
                                } else {
                                    i17 = 5;
                                    if (dVar24 != null) {
                                        i16 = 5;
                                        dVar.b(dVar21.f11363i, dVar22.f11363i, dVar21.d(), 0.5f, dVar23.f11363i, dVar24.f11363i, dVar23.d(), 5);
                                    }
                                }
                                i16 = i17;
                            } else {
                                i16 = 5;
                            }
                            if (dVar24 != null && eVar16 != eVar) {
                                dVar.e(dVar23.f11363i, dVar24.f11363i, -dVar23.d(), i16);
                            }
                        }
                        if ((z12 || z11) && eVar16 != null && eVar16 != eVar) {
                            dVarArr2 = eVar16.P;
                            g0.d dVar25 = dVarArr2[i11];
                            if (eVar == null) {
                                eVar4 = eVar16;
                            } else {
                                eVar4 = eVar;
                            }
                            i19 = i11 + 1;
                            dVar4 = eVar4.P[i19];
                            dVar5 = dVar25.f11360f;
                            if (dVar5 != null) {
                                iVar4 = dVar5.f11363i;
                            } else {
                                iVar4 = null;
                            }
                            dVar6 = dVar4.f11360f;
                            if (dVar6 != null) {
                                iVar5 = dVar6.f11363i;
                            } else {
                                iVar5 = null;
                            }
                            eVar5 = eVar15;
                            if (eVar5 != eVar4) {
                                g0.d dVar26 = eVar5.P[i19].f11360f;
                                iVar6 = dVar26 != null ? dVar26.f11363i : null;
                            } else {
                                iVar6 = iVar5;
                            }
                            if (eVar16 == eVar4) {
                                dVar4 = dVarArr2[i19];
                            }
                            if (iVar4 == null && iVar6 != null) {
                                dVar.b(dVar25.f11363i, iVar4, dVar25.d(), 0.5f, iVar6, dVar4.f11363i, eVar4.P[i19].d(), 5);
                            }
                        }
                    } else {
                        int i46 = bVar2.f11338j;
                        boolean z24 = i46 > 0 && bVar2.f11337i == i46;
                        g0.e eVar29 = eVar16;
                        g0.e eVar30 = eVar29;
                        while (eVar30 != null) {
                            g0.e eVar31 = eVar30.f11386l0[i6];
                            while (eVar31 != null && eVar31.f0 == 8) {
                                eVar31 = eVar31.f11386l0[i6];
                            }
                            if (eVar31 != null || eVar30 == eVar) {
                                g0.d[] dVarArr8 = eVar30.P;
                                g0.d dVar27 = dVarArr8[i11];
                                e0.i iVar14 = dVar27.f11363i;
                                g0.d dVar28 = dVar27.f11360f;
                                e0.i iVar15 = dVar28 != null ? dVar28.f11363i : null;
                                if (eVar29 != eVar30) {
                                    iVar15 = eVar29.P[i11 + 1].f11363i;
                                } else if (eVar30 == eVar16) {
                                    g0.d dVar29 = eVar24.P[i11].f11360f;
                                    iVar15 = dVar29 != null ? dVar29.f11363i : null;
                                }
                                int iD6 = dVar27.d();
                                int i47 = i11 + 1;
                                int iD7 = dVarArr8[i47].d();
                                if (eVar31 != null) {
                                    dVar3 = eVar31.P[i11];
                                    iVar3 = dVar3.f11363i;
                                } else {
                                    dVar3 = eVar15.P[i47].f11360f;
                                    iVar3 = dVar3 != null ? dVar3.f11363i : null;
                                }
                                e0.i iVar16 = dVarArr8[i47].f11363i;
                                if (dVar3 != null) {
                                    iD7 = dVar3.d() + iD7;
                                }
                                int iD8 = eVar29.P[i47].d() + iD6;
                                if (iVar14 == null || iVar15 == null || iVar3 == null || iVar16 == null) {
                                    eVar3 = eVar31;
                                } else {
                                    if (eVar30 == eVar16) {
                                        iD8 = eVar16.P[i11].d();
                                    }
                                    if (eVar30 == eVar) {
                                        iD7 = eVar.P[i47].d();
                                    }
                                    int i48 = iD7;
                                    eVar3 = eVar31;
                                    dVar.b(iVar14, iVar15, iD8, 0.5f, iVar3, iVar16, i48, z24 ? 8 : 5);
                                }
                            } else {
                                eVar3 = eVar31;
                            }
                            eVar29 = eVar30.f0 != 8 ? eVar30 : eVar29;
                            eVar24 = eVar24;
                            eVar30 = eVar3;
                        }
                    }
                } else {
                    g0.d dVar30 = eVar21.P[i11];
                    int i49 = i11 + 1;
                    g0.d dVar31 = eVar15.P[i49];
                    g0.d dVar32 = dVar30.f11360f;
                    e0.i iVar17 = dVar32 != null ? dVar32.f11363i : null;
                    g0.d dVar33 = dVar31.f11360f;
                    e0.i iVar18 = dVar33 != null ? dVar33.f11363i : null;
                    g0.d dVar34 = eVar16.P[i11];
                    if (eVar17 != null) {
                        dVar31 = eVar17.P[i49];
                    }
                    if (iVar17 == null || iVar18 == null) {
                        eVar = eVar17;
                        i14 = i12;
                    } else {
                        eVar = eVar17;
                        i14 = i12;
                        dVar.b(dVar34.f11363i, iVar17, dVar34.d(), i6 == 0 ? eVar20.f11369c0 : eVar20.f11371d0, iVar18, dVar31.f11363i, dVar31.d(), 7);
                    }
                }
                eVar15 = eVar15;
                i15 = i14;
                if (z12) {
                    dVarArr2 = eVar16.P;
                    g0.d dVar210 = dVarArr2[i11];
                    if (eVar == null) {
                        eVar4 = eVar16;
                    } else {
                        eVar4 = eVar;
                    }
                    i19 = i11 + 1;
                    dVar4 = eVar4.P[i19];
                    dVar5 = dVar210.f11360f;
                    if (dVar5 != null) {
                        iVar4 = dVar5.f11363i;
                    } else {
                        iVar4 = null;
                    }
                    dVar6 = dVar4.f11360f;
                    if (dVar6 != null) {
                        iVar5 = dVar6.f11363i;
                    } else {
                        iVar5 = null;
                    }
                    eVar5 = eVar15;
                    if (eVar5 != eVar4) {
                        g0.d dVar211 = eVar5.P[i19].f11360f;
                        iVar6 = dVar211 != null ? dVar211.f11363i : null;
                    } else {
                        iVar6 = iVar5;
                    }
                    if (eVar16 == eVar4) {
                        dVar4 = dVarArr2[i19];
                    }
                    if (iVar4 == null) {
                    }
                } else {
                    dVarArr2 = eVar16.P;
                    g0.d dVar212 = dVarArr2[i11];
                    if (eVar == null) {
                        eVar4 = eVar16;
                    } else {
                        eVar4 = eVar;
                    }
                    i19 = i11 + 1;
                    dVar4 = eVar4.P[i19];
                    dVar5 = dVar212.f11360f;
                    if (dVar5 != null) {
                        iVar4 = dVar5.f11363i;
                    } else {
                        iVar4 = null;
                    }
                    dVar6 = dVar4.f11360f;
                    if (dVar6 != null) {
                        iVar5 = dVar6.f11363i;
                    } else {
                        iVar5 = null;
                    }
                    eVar5 = eVar15;
                    if (eVar5 != eVar4) {
                        g0.d dVar213 = eVar5.P[i19].f11360f;
                        iVar6 = dVar213 != null ? dVar213.f11363i : null;
                    } else {
                        iVar6 = iVar5;
                    }
                    if (eVar16 == eVar4) {
                        dVar4 = dVarArr2[i19];
                    }
                    if (iVar4 == null) {
                    }
                }
            } else {
                i13 = i10;
                bVarArr2 = bVarArr;
                i15 = i12;
            }
            i23 = i15 + 1;
            i22 = 2;
            fVar2 = fVar;
            i10 = i13;
            bVarArr = bVarArr2;
        }
    }

    public static int c0(float f10, int i6, int i10) {
        return r0.a.h(r0.a.j(i10, Math.round(Color.alpha(i10) * f10)), i6);
    }

    public static void d(View view) {
        int paddingEnd;
        if (view == null) {
            return;
        }
        Context context = view.getContext();
        h7.c cVarA = h7.c.a(context);
        h7.a aVar = h7.a.CONFIG_LAYOUT_MARGIN_START;
        boolean zM = cVarA.m(aVar);
        h7.c cVarA2 = h7.c.a(context);
        h7.a aVar2 = h7.a.CONFIG_LAYOUT_MARGIN_END;
        boolean zM2 = cVarA2.m(aVar2);
        if (t0(view)) {
            if (zM || zM2) {
                TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(new int[]{com.sec.android.app.launcher.R.attr.sudMarginStart, com.sec.android.app.launcher.R.attr.sudMarginEnd});
                int dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(0, 0);
                int dimensionPixelSize2 = typedArrayObtainStyledAttributes.getDimensionPixelSize(1, 0);
                typedArrayObtainStyledAttributes.recycle();
                int iE = zM ? ((int) h7.c.a(context).e(context, aVar, 0.0f)) - dimensionPixelSize : view.getPaddingStart();
                if (zM2) {
                    paddingEnd = ((int) h7.c.a(context).e(context, aVar2, 0.0f)) - dimensionPixelSize2;
                    if (view.getId() == com.sec.android.app.launcher.R.id.sud_layout_content) {
                        paddingEnd = ((int) h7.c.a(context).e(context, aVar, 0.0f)) - dimensionPixelSize2;
                    }
                } else {
                    paddingEnd = view.getPaddingEnd();
                    if (view.getId() == com.sec.android.app.launcher.R.id.sud_layout_content) {
                        paddingEnd = view.getPaddingStart();
                    }
                }
                if (iE == view.getPaddingStart() && paddingEnd == view.getPaddingEnd()) {
                    return;
                }
                if (view.getId() != com.sec.android.app.launcher.R.id.sud_layout_content) {
                    view.setPadding(iE, view.getPaddingTop(), paddingEnd, view.getPaddingBottom());
                } else {
                    ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
                    (layoutParams instanceof ViewGroup.MarginLayoutParams ? (ViewGroup.MarginLayoutParams) layoutParams : new ViewGroup.MarginLayoutParams(layoutParams)).setMargins(iE, view.getPaddingTop(), paddingEnd, view.getPaddingBottom());
                }
            }
        }
    }

    public static String d0(String str, Object... objArr) {
        String string;
        int iIndexOf;
        String strValueOf = String.valueOf(str);
        int i6 = 0;
        if (objArr == null) {
            objArr = new Object[]{"(Object[])null"};
        } else {
            for (int i10 = 0; i10 < objArr.length; i10++) {
                Object obj = objArr[i10];
                try {
                    string = String.valueOf(obj);
                } catch (Exception e3) {
                    String str2 = obj.getClass().getName() + '@' + Integer.toHexString(System.identityHashCode(obj));
                    Logger.getLogger("com.google.common.base.Strings").log(Level.WARNING, "Exception during lenientFormat for " + str2, (Throwable) e3);
                    StringBuilder sbT = e.t("<", str2, " threw ");
                    sbT.append(e3.getClass().getName());
                    sbT.append(">");
                    string = sbT.toString();
                }
                objArr[i10] = string;
            }
        }
        StringBuilder sb2 = new StringBuilder((objArr.length * 16) + strValueOf.length());
        int i11 = 0;
        while (i6 < objArr.length && (iIndexOf = strValueOf.indexOf("%s", i11)) != -1) {
            sb2.append((CharSequence) strValueOf, i11, iIndexOf);
            sb2.append(objArr[i6]);
            i11 = iIndexOf + 2;
            i6++;
        }
        sb2.append((CharSequence) strValueOf, i11, strValueOf.length());
        if (i6 < objArr.length) {
            sb2.append(" [");
            sb2.append(objArr[i6]);
            for (int i12 = i6 + 1; i12 < objArr.length; i12++) {
                sb2.append(", ");
                sb2.append(objArr[i12]);
            }
            sb2.append(']');
        }
        return sb2.toString();
    }

    public static boolean e(Bundle bundle, Bundle bundle2) {
        if (bundle == bundle2) {
            return true;
        }
        if (bundle == null) {
            return bundle2.getInt("android.media.browse.extra.PAGE", -1) == -1 && bundle2.getInt("android.media.browse.extra.PAGE_SIZE", -1) == -1;
        }
        if (bundle2 == null) {
            return bundle.getInt("android.media.browse.extra.PAGE", -1) == -1 && bundle.getInt("android.media.browse.extra.PAGE_SIZE", -1) == -1;
        }
        return bundle.getInt("android.media.browse.extra.PAGE", -1) == bundle2.getInt("android.media.browse.extra.PAGE", -1) && bundle.getInt("android.media.browse.extra.PAGE_SIZE", -1) == bundle2.getInt("android.media.browse.extra.PAGE_SIZE", -1);
    }

    public static h e0(ImageView imageView, l2.b bVar, ShimmerFrameLayout shimmerFrameLayout) {
        CoroutineDispatcher coroutineDispatcher = Dispatchers.getDefault();
        k.m(imageView, "<this>");
        k.m(coroutineDispatcher, "dispatcher");
        k.m(bVar, "iconFlow");
        k.m(shimmerFrameLayout, "shimmerLayout");
        boolean z2 = false;
        shimmerFrameLayout.setVisibility(0);
        i5.d dVar = shimmerFrameLayout.f4933h;
        ValueAnimator valueAnimator = dVar.f14082e;
        if (valueAnimator != null) {
            if (valueAnimator != null && valueAnimator.isStarted()) {
                z2 = true;
            }
            if (!z2 && dVar.getCallback() != null) {
                dVar.f14082e.start();
            }
        }
        return new h(2, shimmerFrameLayout, BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(coroutineDispatcher), null, null, new k2.e(bVar, coroutineDispatcher, imageView, shimmerFrameLayout, null), 3, null));
    }

    public static void f(String str, int i6, int i10, String str2) {
        String str3 = String.format("%s cannot be null.", str2);
        if (str == null) {
            throw new NullPointerException(str3);
        }
        int length = str.length();
        s.e(String.format("Length of %s should be in the range [%s-%s]", str2, Integer.valueOf(i6), Integer.valueOf(i10)), length <= i10 && length >= i6);
    }

    public static void f0(Context context, g7.a aVar) {
        if (context == null) {
            throw new NullPointerException("Context cannot be null.");
        }
        f7.f fVarA = f7.f.a(context);
        Bundle bundle = new Bundle();
        Bundle bundle2 = new Bundle();
        bundle2.putInt("CustomEvent_version", 1);
        bundle2.putLong("CustomEvent_timestamp", aVar.f11631e);
        bundle2.putBundle("CustomEvent_metricKey", g7.b.a(aVar.f11632h));
        PersistableBundle persistableBundle = new PersistableBundle(aVar.f11633i);
        j7.a aVar2 = f7.d.f10389a;
        Bundle bundle3 = new Bundle();
        bundle3.putAll(persistableBundle);
        bundle2.putBundle("CustomEvent_bundleValues", bundle3);
        Bundle bundle4 = new Bundle();
        bundle4.putAll(aVar.f11634j);
        bundle2.putBundle("CustomEvent_pii_bundleValues", bundle4);
        bundle.putParcelable("CustomEvent_bundle", bundle2);
        fVarA.b(1, bundle);
    }

    public static t g(zn.a aVar) {
        ArrayList arrayList;
        ArrayList arrayList2;
        v vVar;
        w wVar;
        ArrayList arrayList3;
        int i6;
        v vVar2;
        androidx.recyclerview.widget.s sVar;
        int i10;
        int i11;
        boolean z2;
        w wVar2;
        w wVar3;
        int i12;
        int i13;
        int i14;
        int i15;
        int i16;
        int i17;
        int iX = aVar.x();
        int iW = aVar.w();
        ArrayList arrayList4 = new ArrayList();
        ArrayList arrayList5 = new ArrayList();
        arrayList5.add(new v(iX, iW));
        int i18 = iX + iW;
        int i19 = 1;
        int i20 = (((i18 + 1) / 2) * 2) + 1;
        int[] iArr = new int[i20];
        int i21 = i20 / 2;
        int[] iArr2 = new int[i20];
        ArrayList arrayList6 = new ArrayList();
        while (!arrayList5.isEmpty()) {
            v vVar3 = (v) arrayList5.remove(arrayList5.size() - i19);
            int i22 = vVar3.f3480b;
            int i23 = vVar3.f3479a;
            int i24 = i22 - i23;
            if (i24 >= i19 && (i10 = vVar3.f3482d - vVar3.f3481c) >= i19) {
                int i25 = ((i10 + i24) + i19) / 2;
                int i26 = i19 + i21;
                iArr[i26] = i23;
                iArr2[i26] = i22;
                int i27 = 0;
                while (true) {
                    if (i27 >= i25) {
                        arrayList = arrayList5;
                        arrayList2 = arrayList6;
                        vVar = vVar3;
                        wVar = null;
                        break;
                    }
                    int i28 = Math.abs((vVar3.f3480b - vVar3.f3479a) - (vVar3.f3482d - vVar3.f3481c)) % 2 == i19 ? i19 : 0;
                    int i29 = (vVar3.f3480b - vVar3.f3479a) - (vVar3.f3482d - vVar3.f3481c);
                    int i30 = -i27;
                    int i31 = i30;
                    while (true) {
                        if (i31 > i27) {
                            arrayList = arrayList5;
                            arrayList2 = arrayList6;
                            i11 = i25;
                            z2 = false;
                            wVar2 = null;
                            break;
                        }
                        if (i31 == i30 || (i31 != i27 && iArr[i31 + 1 + i21] > iArr[(i31 - 1) + i21])) {
                            i15 = iArr[i31 + 1 + i21];
                            i16 = i15;
                        } else {
                            i15 = iArr[(i31 - 1) + i21];
                            i16 = i15 + 1;
                        }
                        i11 = i25;
                        arrayList = arrayList5;
                        int i32 = ((i16 - vVar3.f3479a) + vVar3.f3481c) - i31;
                        int i33 = (i27 == 0 || i16 != i15) ? i32 : i32 - 1;
                        arrayList2 = arrayList6;
                        while (i16 < vVar3.f3480b && i32 < vVar3.f3482d && aVar.d(i16, i32)) {
                            i16++;
                            i32++;
                        }
                        iArr[i31 + i21] = i16;
                        if (i28 != 0) {
                            int i34 = i29 - i31;
                            i17 = i28;
                            if (i34 >= i30 + 1 && i34 <= i27 - 1 && iArr2[i34 + i21] <= i16) {
                                wVar2 = new w();
                                wVar2.f3488a = i15;
                                wVar2.f3489b = i33;
                                wVar2.f3490c = i16;
                                wVar2.f3491d = i32;
                                z2 = false;
                                wVar2.f3492e = false;
                                break;
                            }
                        } else {
                            i17 = i28;
                        }
                        i31 += 2;
                        i25 = i11;
                        arrayList5 = arrayList;
                        arrayList6 = arrayList2;
                        i28 = i17;
                    }
                    if (wVar2 != null) {
                        wVar = wVar2;
                        vVar = vVar3;
                        break;
                    }
                    int i35 = (vVar3.f3480b - vVar3.f3479a) - (vVar3.f3482d - vVar3.f3481c);
                    boolean z3 = i35 % 2 == 0 ? true : z2;
                    int i36 = i30;
                    while (true) {
                        if (i36 > i27) {
                            vVar = vVar3;
                            wVar3 = null;
                            break;
                        }
                        if (i36 == i30 || (i36 != i27 && iArr2[i36 + 1 + i21] < iArr2[(i36 - 1) + i21])) {
                            i12 = iArr2[i36 + 1 + i21];
                            i13 = i12;
                        } else {
                            i12 = iArr2[(i36 - 1) + i21];
                            i13 = i12 - 1;
                        }
                        int i37 = vVar3.f3482d - ((vVar3.f3480b - i13) - i36);
                        int i38 = (i27 == 0 || i13 != i12) ? i37 : i37 + 1;
                        while (true) {
                            if (i13 > vVar3.f3479a && i37 > vVar3.f3481c) {
                                int i39 = i13 - 1;
                                vVar = vVar3;
                                int i40 = i37 - 1;
                                if (!aVar.d(i39, i40)) {
                                    break;
                                }
                                i13 = i39;
                                i37 = i40;
                                vVar3 = vVar;
                            } else {
                                vVar = vVar3;
                                break;
                            }
                        }
                        iArr2[i36 + i21] = i13;
                        if (z3 && (i14 = i35 - i36) >= i30 && i14 <= i27 && iArr[i14 + i21] >= i13) {
                            wVar3 = new w();
                            wVar3.f3488a = i13;
                            wVar3.f3489b = i37;
                            wVar3.f3490c = i12;
                            wVar3.f3491d = i38;
                            wVar3.f3492e = true;
                            break;
                        }
                        i36 += 2;
                        vVar3 = vVar;
                    }
                    if (wVar3 != null) {
                        wVar = wVar3;
                        break;
                    }
                    i27++;
                    i25 = i11;
                    arrayList5 = arrayList;
                    arrayList6 = arrayList2;
                    vVar3 = vVar;
                    i19 = 1;
                }
            } else {
                arrayList = arrayList5;
                arrayList2 = arrayList6;
                vVar = vVar3;
                wVar = null;
                break;
            }
            if (wVar != null) {
                if (wVar.a() > 0) {
                    int i41 = wVar.f3491d;
                    int i42 = wVar.f3489b;
                    int i43 = i41 - i42;
                    int i44 = wVar.f3490c;
                    int i45 = wVar.f3488a;
                    int i46 = i44 - i45;
                    if (!(i43 != i46)) {
                        sVar = new androidx.recyclerview.widget.s(i45, i42, i46);
                    } else if (wVar.f3492e) {
                        sVar = new androidx.recyclerview.widget.s(i45, i42, wVar.a());
                    } else {
                        sVar = i43 > i46 ? new androidx.recyclerview.widget.s(i45, i42 + 1, wVar.a()) : new androidx.recyclerview.widget.s(i45 + 1, i42, wVar.a());
                    }
                    arrayList4.add(sVar);
                }
                if (arrayList2.isEmpty()) {
                    vVar2 = new v();
                    arrayList6 = arrayList2;
                    i6 = 1;
                } else {
                    i6 = 1;
                    arrayList6 = arrayList2;
                    vVar2 = (v) arrayList6.remove(arrayList2.size() - 1);
                }
                vVar2.f3479a = vVar.f3479a;
                vVar2.f3481c = vVar.f3481c;
                vVar2.f3480b = wVar.f3488a;
                vVar2.f3482d = wVar.f3489b;
                arrayList3 = arrayList;
                arrayList3.add(vVar2);
                vVar.f3480b = vVar.f3480b;
                vVar.f3482d = vVar.f3482d;
                vVar.f3479a = wVar.f3490c;
                vVar.f3481c = wVar.f3491d;
                arrayList3.add(vVar);
            } else {
                arrayList3 = arrayList;
                arrayList6 = arrayList2;
                i6 = 1;
                arrayList6.add(vVar);
            }
            i19 = i6;
            arrayList5 = arrayList3;
        }
        Collections.sort(arrayList4, f16194j);
        return new t(aVar, arrayList4, iArr, iArr2);
    }

    public static g4.a g0(l4.c cVar, j jVar) {
        return new g4.a(q.a(cVar, jVar, 1.0f, qh.a.f20938j, false), 0);
    }

    public static void h(boolean z2) {
        if (!z2) {
            throw new IllegalArgumentException();
        }
    }

    public static g4.b h0(l4.b bVar, j jVar, boolean z2) {
        return new g4.b(q.a(bVar, jVar, z2 ? m4.g.c() : 1.0f, k4.i.f16087e, false));
    }

    public static void i(boolean z2, String str) {
        if (!z2) {
            throw new IllegalArgumentException(str);
        }
    }

    public static g4.a i0(l4.c cVar, j jVar) {
        return new g4.a(q.a(cVar, jVar, 1.0f, n.f16096e, false), 2);
    }

    public static void j(int i6) {
        if (i6 < 0) {
            throw new IllegalArgumentException();
        }
    }

    public static g4.a j0(l4.c cVar, j jVar) {
        return new g4.a(q.a(cVar, jVar, m4.g.c(), k4.v.f16112e, true), 3);
    }

    public static void k(String str) {
        if (Looper.getMainLooper() == Looper.myLooper()) {
            throw new IllegalStateException(str);
        }
    }

    public static PorterDuff.Mode k0(int i6, PorterDuff.Mode mode) {
        if (i6 == 3) {
            return PorterDuff.Mode.SRC_OVER;
        }
        if (i6 == 5) {
            return PorterDuff.Mode.SRC_IN;
        }
        if (i6 == 9) {
            return PorterDuff.Mode.SRC_ATOP;
        }
        switch (i6) {
            case 14:
                return PorterDuff.Mode.MULTIPLY;
            case 15:
                return PorterDuff.Mode.SCREEN;
            case 16:
                return PorterDuff.Mode.ADD;
            default:
                return mode;
        }
    }

    public static void l(Object obj, String str) {
        if (obj == null) {
            throw new NullPointerException(str);
        }
    }

    public static void l0(AnimatorSet animatorSet, ArrayList arrayList) {
        int size = arrayList.size();
        long jMax = 0;
        for (int i6 = 0; i6 < size; i6++) {
            Animator animator = (Animator) arrayList.get(i6);
            jMax = Math.max(jMax, animator.getDuration() + animator.getStartDelay());
        }
        ValueAnimator valueAnimatorOfInt = ValueAnimator.ofInt(0, 0);
        valueAnimatorOfInt.setDuration(jMax);
        arrayList.add(0, valueAnimatorOfInt);
        animatorSet.playTogether(arrayList);
    }

    public static void m(int i6) {
        zj.a aVar = f16197m;
        if (aVar == null) {
            u0("collapseTray");
        } else {
            aVar.collapseTray(i6);
        }
    }

    public static final void m0(View view, androidx.activity.q qVar) {
        k.m(view, "<this>");
        k.m(qVar, "onBackPressedDispatcherOwner");
        view.setTag(com.sec.android.app.launcher.R.id.view_tree_on_back_pressed_dispatcher_owner, qVar);
    }

    public static int n(p2 p2Var, a1 a1Var, View view, View view2, x1 x1Var, boolean z2) {
        if (x1Var.A() == 0 || p2Var.b() == 0 || view == null || view2 == null) {
            return 0;
        }
        if (!z2) {
            return Math.abs(x1.K(view) - x1.K(view2)) + 1;
        }
        return Math.min(a1Var.k(), a1Var.d(view2) - a1Var.f(view));
    }

    public static void n0(int i6) {
        zj.a aVar = f16197m;
        if (aVar == null) {
            u0("setCollapseWindow");
        } else {
            aVar.setCollapseWindow(i6);
        }
    }

    public static int o(p2 p2Var, a1 a1Var, View view, View view2, x1 x1Var, boolean z2, boolean z3) {
        if (x1Var.A() == 0 || p2Var.b() == 0 || view == null || view2 == null) {
            return 0;
        }
        int iMax = z3 ? Math.max(0, (p2Var.b() - Math.max(x1.K(view), x1.K(view2))) - 1) : Math.max(0, Math.min(x1.K(view), x1.K(view2)));
        if (z2) {
            return Math.round((iMax * (Math.abs(a1Var.d(view2) - a1Var.f(view)) / (Math.abs(x1.K(view) - x1.K(view2)) + 1))) + (a1Var.j() - a1Var.f(view)));
        }
        return iMax;
    }

    public static void o0(Window window, boolean z2) {
        window.getDecorView();
        new z1(window).m(z2);
    }

    public static int p(p2 p2Var, a1 a1Var, View view, View view2, x1 x1Var, boolean z2) {
        if (x1Var.A() == 0 || p2Var.b() == 0 || view == null || view2 == null) {
            return 0;
        }
        if (!z2) {
            return p2Var.b();
        }
        return (int) (((a1Var.d(view2) - a1Var.f(view)) / (Math.abs(x1.K(view) - x1.K(view2)) + 1)) * p2Var.b());
    }

    public static void p0(int i6) {
        zj.a aVar = f16197m;
        if (aVar == null) {
            u0("setMarginSettingView");
        } else {
            aVar.setMarginSettingView(i6);
        }
    }

    public static float q(float f10) {
        return (((((((int) (f10 / 2.5f)) * 2.5f) - 270.0f) + 360.0f) % 360.0f) * 1440.0f) / 360.0f;
    }

    public static void q0(View view, w6.h hVar) {
        o6.a aVar = hVar.f24705e.f24685b;
        if (aVar != null && aVar.f18596a) {
            float fI = 0.0f;
            for (ViewParent parent = view.getParent(); parent instanceof View; parent = parent.getParent()) {
                WeakHashMap weakHashMap = y0.f25901a;
                fI += q0.i((View) parent);
            }
            w6.g gVar = hVar.f24705e;
            if (gVar.f24696m != fI) {
                gVar.f24696m = fI;
                hVar.n();
            }
        }
    }

    public static ObjectAnimator r(RecyclerView recyclerView, View view) {
        k.m(recyclerView, "rv");
        k.m(view, "view");
        x1 layoutManager = recyclerView.getLayoutManager();
        boolean zH = layoutManager != null ? layoutManager.h() : false;
        ObjectAnimator objectAnimatorOfPropertyValuesHolder = ObjectAnimator.ofPropertyValuesHolder(view, PropertyValuesHolder.ofFloat((Property<?, Float>) View.ALPHA, view.getAlpha(), 0.0f), PropertyValuesHolder.ofFloat((Property<?, Float>) (zH ? View.TRANSLATION_Y : View.TRANSLATION_X), 0.0f, -(zH ? view.getHeight() : view.getWidth())));
        k.l(objectAnimatorOfPropertyValuesHolder, "ofPropertyValuesHolder(\n…rans.toFloat())\n        )");
        objectAnimatorOfPropertyValuesHolder.setDuration(300L);
        objectAnimatorOfPropertyValuesHolder.setInterpolator(je.b.f15498a);
        return objectAnimatorOfPropertyValuesHolder;
    }

    public static void r0(CocktailBarUiController cocktailBarUiController) {
        f16197m = cocktailBarUiController;
    }

    public static g.b s(int i6) {
        if (i6 != 0 && i6 == 1) {
            return new w6.d();
        }
        return new w6.j();
    }

    public static void s0(int i6) {
        zj.a aVar = f16197m;
        if (aVar == null) {
            u0("setVisibilitySettingView");
        } else {
            aVar.setVisibilitySettingView(i6);
        }
    }

    public static w6.e t() {
        return new w6.e(0);
    }

    public static boolean t0(View view) {
        if (view == null) {
            return false;
        }
        if (view instanceof e7.e) {
            return ((e7.e) view).i();
        }
        Context context = view.getContext();
        if (!h7.c.a(context).l()) {
            return false;
        }
        Activity activity = null;
        try {
            Activity activityG = e7.e.g(context);
            if (activityG != null) {
                try {
                    View viewFindViewById = activityG.findViewById(com.sec.android.app.launcher.R.id.suc_layout_status);
                    TemplateLayout templateLayout = viewFindViewById != null ? (TemplateLayout) viewFindViewById.getParent() : null;
                    if (templateLayout instanceof e7.e) {
                        return ((e7.e) templateLayout).i();
                    }
                } catch (ClassCastException | IllegalArgumentException unused) {
                }
            }
            activity = activityG;
        } catch (ClassCastException | IllegalArgumentException unused2) {
        }
        boolean zU = activity != null ? U(activity.getIntent()) : false;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(new int[]{com.sec.android.app.launcher.R.attr.sucUsePartnerResource});
        boolean z2 = typedArrayObtainStyledAttributes.getBoolean(0, true);
        typedArrayObtainStyledAttributes.recycle();
        return zU || z2;
    }

    public static Context u(Context context, String str, UserHandle userHandle) {
        Method methodC = c.C(Context.class, "hidden_createPackageContextAsUser", String.class, Integer.TYPE, UserHandle.class);
        if (methodC == null) {
            return null;
        }
        Object objM0 = c.m0(context, methodC, str, 0, userHandle);
        if (objM0 instanceof Context) {
            return (Context) objM0;
        }
        return null;
    }

    public static void u0(String str) {
        Log.i("Edge.CocktailBarUiControllerWrapper", str.concat(" : UI controller not available"));
    }

    public static float v(Context context, int i6) {
        return TypedValue.applyDimension(1, i6, context.getResources().getDisplayMetrics());
    }

    public static Bitmap v0(Drawable drawable, int i6, int i10, int i11) {
        if ((i11 & 1) != 0) {
            i6 = drawable.getIntrinsicWidth();
        }
        if ((i11 & 2) != 0) {
            i10 = drawable.getIntrinsicHeight();
        }
        k.m(drawable, "<this>");
        if (drawable instanceof BitmapDrawable) {
            BitmapDrawable bitmapDrawable = (BitmapDrawable) drawable;
            if (bitmapDrawable.getBitmap() == null) {
                throw new IllegalArgumentException("bitmap is null");
            }
            if (i6 == bitmapDrawable.getBitmap().getWidth() && i10 == bitmapDrawable.getBitmap().getHeight()) {
                Bitmap bitmap = bitmapDrawable.getBitmap();
                k.l(bitmap, "bitmap");
                return bitmap;
            }
            Bitmap bitmapCreateScaledBitmap = Bitmap.createScaledBitmap(bitmapDrawable.getBitmap(), i6, i10, true);
            k.l(bitmapCreateScaledBitmap, "createScaledBitmap(bitmap, width, height, true)");
            return bitmapCreateScaledBitmap;
        }
        Rect bounds = drawable.getBounds();
        k.l(bounds, "bounds");
        int i12 = bounds.left;
        int i13 = bounds.top;
        int i14 = bounds.right;
        int i15 = bounds.bottom;
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(i6, i10, Bitmap.Config.ARGB_8888);
        drawable.setBounds(0, 0, i6, i10);
        drawable.draw(new Canvas(bitmapCreateBitmap));
        drawable.setBounds(i12, i13, i14, i15);
        k.l(bitmapCreateBitmap, "bitmap");
        return bitmapCreateBitmap;
    }

    public static void w() {
        int i6 = f16191e;
        if (i6 > 0) {
            f16191e = i6 - 1;
        }
    }

    public static final boolean w0(String str, y3.n nVar) {
        try {
            boolean zBooleanValue = ((Boolean) nVar.mo181invoke()).booleanValue();
            if (zBooleanValue) {
                return zBooleanValue;
            }
            Log.e("ReflectionGuard", str);
            return zBooleanValue;
        } catch (ClassNotFoundException unused) {
            Log.e("ReflectionGuard", "ClassNotFound: ".concat(str));
            return false;
        } catch (NoSuchMethodException unused2) {
            Log.e("ReflectionGuard", "NoSuchMethod: ".concat(str));
            return false;
        }
    }

    public static boolean x(Object obj, Object obj2) {
        return obj == obj2 || (obj != null && obj.equals(obj2));
    }

    public static Context x0(Context context, AttributeSet attributeSet, int i6, int i10) {
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, f16196l, i6, i10);
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(0, 0);
        typedArrayObtainStyledAttributes.recycle();
        boolean z2 = (context instanceof j.f) && ((j.f) context).f14647a == resourceId;
        if (resourceId == 0 || z2) {
            return context;
        }
        j.f fVar = new j.f(context, resourceId);
        TypedArray typedArrayObtainStyledAttributes2 = context.obtainStyledAttributes(attributeSet, f16195k);
        int resourceId2 = typedArrayObtainStyledAttributes2.getResourceId(0, 0);
        int resourceId3 = typedArrayObtainStyledAttributes2.getResourceId(1, 0);
        typedArrayObtainStyledAttributes2.recycle();
        if (resourceId2 == 0) {
            resourceId2 = resourceId3;
        }
        if (resourceId2 != 0) {
            fVar.getTheme().applyStyle(resourceId2, true);
        }
        return fVar;
    }

    public static int y(float f10, int i6, int i10) {
        if (i6 == i10) {
            return i6;
        }
        float f11 = ((i6 >> 24) & ScoverState.TYPE_NFC_SMART_COVER) / 255.0f;
        float f12 = ((i6 >> 16) & ScoverState.TYPE_NFC_SMART_COVER) / 255.0f;
        float f13 = ((i6 >> 8) & ScoverState.TYPE_NFC_SMART_COVER) / 255.0f;
        float f14 = (i6 & ScoverState.TYPE_NFC_SMART_COVER) / 255.0f;
        float f15 = ((i10 >> 24) & ScoverState.TYPE_NFC_SMART_COVER) / 255.0f;
        float f16 = ((i10 >> 16) & ScoverState.TYPE_NFC_SMART_COVER) / 255.0f;
        float f17 = ((i10 >> 8) & ScoverState.TYPE_NFC_SMART_COVER) / 255.0f;
        float f18 = (i10 & ScoverState.TYPE_NFC_SMART_COVER) / 255.0f;
        float fA = a(f12);
        float fA2 = a(f13);
        float fA3 = a(f14);
        float fA4 = a(f16);
        float fA5 = a(f17);
        float fA6 = a(f18);
        float fC = com.honeyspace.ui.common.parser.a.c(f15, f11, f10, f11);
        float fC2 = com.honeyspace.ui.common.parser.a.c(fA4, fA, f10, fA);
        float fC3 = com.honeyspace.ui.common.parser.a.c(fA5, fA2, f10, fA2);
        float fC4 = com.honeyspace.ui.common.parser.a.c(fA6, fA3, f10, fA3);
        float fB = b(fC2) * 255.0f;
        float fB2 = b(fC3) * 255.0f;
        return Math.round(b(fC4) * 255.0f) | (Math.round(fB) << 16) | (Math.round(fC * 255.0f) << 24) | (Math.round(fB2) << 8);
    }

    public static void z() {
        zj.a aVar = f16197m;
        if (aVar == null) {
            u0("expandTray");
        } else {
            aVar.expandTray();
        }
    }
}
