package tm;

import android.R;
import android.animation.ObjectAnimator;
import android.animation.StateListAnimator;
import android.content.ActivityNotFoundException;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.res.Configuration;
import android.content.res.TypedArray;
import android.graphics.Path;
import android.net.Uri;
import android.os.Bundle;
import android.support.v4.media.e;
import android.support.v4.media.j;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.util.TypedValue;
import android.view.HapticFeedbackConstants;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.widget.b3;
import bn.c;
import bn.p;
import com.android.systemui.flags.FlagManager;
import com.android.systemui.shared.system.MultiWindowManagerWrapper;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.transition.data.AppTransitionParams;
import com.samsung.app.honeyspace.edge.settings.PanelInfoManagerProvider;
import dagger.MembersInjector;
import dalvik.system.PathClassLoader;
import dn.n;
import eb.c4;
import f.s0;
import f3.d0;
import f3.f0;
import f3.g0;
import f3.n0;
import gi.k;
import hn.g;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.lang.reflect.Array;
import java.lang.reflect.GenericArrayType;
import java.lang.reflect.GenericDeclaration;
import java.lang.reflect.Method;
import java.lang.reflect.ParameterizedType;
import java.lang.reflect.Type;
import java.lang.reflect.TypeVariable;
import java.lang.reflect.WildcardType;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.NoSuchElementException;
import java.util.Set;
import java.util.concurrent.RejectedExecutionException;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.ContinuationInterceptor;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugProbesKt;
import kotlin.jvm.internal.c0;
import kotlin.jvm.internal.d;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CancellableContinuationImpl;
import kotlinx.coroutines.CompletableJob;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.JobKt__JobKt;
import kotlinx.coroutines.ThreadContextElementKt;
import nm.q;
import om.f;
import om.i;
import org.json.JSONObject;
import w8.h0;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a implements MembersInjector {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static Boolean f23324i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static Boolean f23325j;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static bk.b f23327l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static bk.b f23328m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static bk.a f23329n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static bk.a f23330o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static String f23331p;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Type[] f23322e = new Type[0];

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final int[] f23323h = {R.attr.stateListAnimator};

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final g[] f23326k = new g[0];

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final int[] f23332q = {com.sec.android.app.launcher.R.attr.colorPrimary};

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final int[] f23333r = {com.sec.android.app.launcher.R.attr.colorPrimaryVariant};

    public static bk.b A() {
        if (f23327l == null) {
            f23327l = new bk.b(1);
        }
        return f23327l;
    }

    public static Bundle B(int i6, Context context, int i10, int i11) {
        Bundle bundle = new Bundle();
        bundle.putInt("dead_zone_port_y1", i6);
        bundle.putInt("dead_zone_port_y2", i10);
        bundle.putInt("dead_zone_direction", i11);
        bundle.putString("dead_zone_process_name", context.getPackageName());
        return bundle;
    }

    public static Type C(Type type, Class cls, Class cls2) {
        if (cls2 == cls) {
            return type;
        }
        if (cls2.isInterface()) {
            Class<?>[] interfaces = cls.getInterfaces();
            int length = interfaces.length;
            for (int i6 = 0; i6 < length; i6++) {
                Class<?> cls3 = interfaces[i6];
                if (cls3 == cls2) {
                    return cls.getGenericInterfaces()[i6];
                }
                if (cls2.isAssignableFrom(cls3)) {
                    return C(cls.getGenericInterfaces()[i6], interfaces[i6], cls2);
                }
            }
        }
        if (!cls.isInterface()) {
            while (cls != Object.class) {
                Class<?> superclass = cls.getSuperclass();
                if (superclass == cls2) {
                    return cls.getGenericSuperclass();
                }
                if (cls2.isAssignableFrom(superclass)) {
                    return C(cls.getGenericSuperclass(), superclass, cls2);
                }
                cls = superclass;
            }
        }
        return cls2;
    }

    public static bk.b D() {
        if (f23328m == null) {
            f23328m = new bk.b();
        }
        return f23328m;
    }

    public static final Class E(c cVar) {
        k.m(cVar, "<this>");
        Class clsA = ((d) cVar).a();
        k.k(clsA, "null cannot be cast to non-null type java.lang.Class<T of kotlin.jvm.JvmClassMappingKt.<get-java>>");
        return clsA;
    }

    public static final Class F(c cVar) {
        k.m(cVar, "<this>");
        Class clsA = ((d) cVar).a();
        if (!clsA.isPrimitive()) {
            return clsA;
        }
        String name = clsA.getName();
        switch (name.hashCode()) {
            case -1325958191:
                return !name.equals("double") ? clsA : Double.class;
            case 104431:
                return !name.equals("int") ? clsA : Integer.class;
            case 3039496:
                return !name.equals("byte") ? clsA : Byte.class;
            case 3052374:
                return !name.equals("char") ? clsA : Character.class;
            case 3327612:
                return !name.equals(SALoggingUtils.SA_VALUE_LONG) ? clsA : Long.class;
            case 3625364:
                return !name.equals("void") ? clsA : Void.class;
            case 64711720:
                return !name.equals("boolean") ? clsA : Boolean.class;
            case 97526364:
                return !name.equals("float") ? clsA : Float.class;
            case 109413500:
                return !name.equals("short") ? clsA : Short.class;
            default:
                return clsA;
        }
    }

    public static Method G(PathClassLoader pathClassLoader, String str, String str2, Class... clsArr) {
        Class<?> cls;
        try {
            cls = Class.forName(str, true, pathClassLoader);
        } catch (ClassNotFoundException e3) {
            Log.e("SeslPathClassReflector", "Fail to get class", e3);
            cls = null;
        }
        if (cls == null) {
            return null;
        }
        try {
            return cls.getMethod(str2, clsArr);
        } catch (NoSuchMethodException e10) {
            Log.e("SeslPathClassReflector", str2.concat(" NoSuchMethodException"), e10);
            return null;
        }
    }

    public static bk.a H() {
        if (f23329n == null) {
            f23329n = new bk.a(8);
        }
        return f23329n;
    }

    public static ArrayList I(Context context, int i6) {
        Bundle bundle = new Bundle();
        bundle.putInt(SALogging.Constants.Detail.KEY_TYPE, i6);
        Bundle bundleCall = context.getContentResolver().call(PanelInfoManagerProvider.f8080e, "getPanelInfo", (String) null, bundle);
        if (bundleCall == null) {
            return new ArrayList();
        }
        bundleCall.setClassLoader(context.getClassLoader());
        ArrayList parcelableArrayList = bundleCall.getParcelableArrayList("panelInfoList");
        return parcelableArrayList == null ? new ArrayList() : parcelableArrayList;
    }

    public static final int K(Context context) {
        TypedValue typedValue = new TypedValue();
        context.getTheme().resolveAttribute(com.sec.android.app.launcher.R.attr.colorPrimary, typedValue, true);
        int i6 = typedValue.resourceId;
        if (i6 == 0) {
            return typedValue.data;
        }
        Object obj = n0.g.f17990a;
        return o0.c.a(context, i6);
    }

    public static Class L(Type type) {
        if (type instanceof Class) {
            return (Class) type;
        }
        if (type instanceof ParameterizedType) {
            Type rawType = ((ParameterizedType) type).getRawType();
            k9.a.h(rawType instanceof Class);
            return (Class) rawType;
        }
        if (type instanceof GenericArrayType) {
            return Array.newInstance((Class<?>) L(((GenericArrayType) type).getGenericComponentType()), 0).getClass();
        }
        if (type instanceof TypeVariable) {
            return Object.class;
        }
        if (type instanceof WildcardType) {
            return L(((WildcardType) type).getUpperBounds()[0]);
        }
        throw new IllegalArgumentException("Expected a Class, ParameterizedType, or GenericArrayType, but <" + type + "> is of type " + (type == null ? "null" : type.getClass().getName()));
    }

    public static Bundle M(Context context) {
        return B(0, context, 0, 0);
    }

    public static Type N(Type type, Class cls, Class cls2) {
        if (type instanceof WildcardType) {
            type = ((WildcardType) type).getUpperBounds()[0];
        }
        k9.a.h(cls2.isAssignableFrom(cls));
        return l0(type, cls, C(type, cls, cls2), new HashMap());
    }

    public static int O(Context context, String str) {
        try {
            return context.getPackageManager().getPackageInfo(str, 0).versionCode;
        } catch (PackageManager.NameNotFoundException e3) {
            Log.e("Edge.PackageUtils", e3.getMessage(), e3);
            return -1;
        }
    }

    public static void R(String str, String str2) {
        Log.i("[CmdV-1.1.8]".concat(str), str2);
    }

    public static final j1.d S(String str) {
        k.m(str, FlagManager.EXTRA_NAME);
        return new j1.d(str);
    }

    public static boolean T(Configuration configuration) {
        Method methodC = k9.c.C(Configuration.class, "hidden_semDesktopModeEnabled", new Class[0]);
        Object objM0 = methodC != null ? k9.c.m0(configuration, methodC, new Object[0]) : null;
        int iIntValue = objM0 instanceof Integer ? ((Integer) objM0).intValue() : -1;
        Method methodC2 = k9.c.C(Configuration.class, "hidden_SEM_DESKTOP_MODE_ENABLED", new Class[0]);
        Object objM1 = methodC2 != null ? k9.c.m0(null, methodC2, new Object[0]) : null;
        return iIntValue == (objM1 instanceof Integer ? ((Integer) objM1).intValue() : 0);
    }

    public static boolean U(MotionEvent motionEvent, int i6) {
        return (motionEvent.getSource() & i6) == i6;
    }

    public static boolean V(Context context) {
        try {
            context.getPackageManager().getApplicationInfo("com.sec.android.app.samsungapps", 128);
            return true;
        } catch (PackageManager.NameNotFoundException e3) {
            Log.e("Edge.PackageUtils", e3.getMessage(), e3);
            return false;
        }
    }

    public static boolean W() {
        List<String> mWDisableRequesters = MultiWindowManagerWrapper.getInstance().getMWDisableRequesters();
        if (mWDisableRequesters.isEmpty()) {
            return false;
        }
        for (String str : mWDisableRequesters) {
            k.l(str, "requester");
            if (n.h0(str, "SSRM", false)) {
                return true;
            }
        }
        return false;
    }

    public static final boolean X(Context context) {
        k.m(context, "<this>");
        return context.getResources().getConfiguration().getLayoutDirection() == 1;
    }

    public static final boolean Z(char c3) {
        return Character.isWhitespace(c3) || Character.isSpaceChar(c3);
    }

    public static final int a(int[] iArr, int i6) {
        int length = iArr.length - 1;
        int i10 = 0;
        while (i10 <= length) {
            int i11 = (i10 + length) >>> 1;
            int i12 = iArr[i11];
            if (i6 > i12) {
                i10 = i11 + 1;
            } else {
                if (i6 >= i12) {
                    return i11;
                }
                length = i11 - 1;
            }
        }
        return -(i10 + 1);
    }

    public static final c a0(p pVar) {
        k.m(pVar, "$this$kclass");
        bn.d dVar = ((c0) pVar).f16607e;
        if (dVar instanceof c) {
            return (c) dVar;
        }
        throw new IllegalStateException(("Only KClass supported as classifier, got " + dVar).toString());
    }

    public static final j1.d b(String str) {
        k.m(str, FlagManager.EXTRA_NAME);
        return new j1.d(str);
    }

    public static void b0(TextView textView) {
        if (textView != null) {
            float f10 = textView.getResources().getConfiguration().fontScale;
            textView.setTextSize(0, f10 > 1.3f ? (textView.getTextSize() / f10) * 1.3f : textView.getTextSize());
        }
    }

    public static final i c(i iVar) {
        f fVar = iVar.f19541e;
        fVar.b();
        fVar.f19537r = true;
        return iVar;
    }

    public static TypedArray c0(Context context, AttributeSet attributeSet, int[] iArr, int i6, int i10, int... iArr2) {
        g(context, attributeSet, i6, i10);
        j(context, attributeSet, iArr, i6, i10, iArr2);
        return context.obtainStyledAttributes(attributeSet, iArr, i6, i10);
    }

    public static final Set d(g gVar) {
        k.m(gVar, "$this$cachedSerialNames");
        if (gVar instanceof jn.k) {
            return ((jn.k) gVar).b();
        }
        HashSet hashSet = new HashSet(gVar.f());
        int iF = gVar.f();
        for (int i6 = 0; i6 < iF; i6++) {
            hashSet.add(gVar.g(i6));
        }
        return hashSet;
    }

    public static boolean e(r0.f[] fVarArr, r0.f[] fVarArr2) {
        if (fVarArr == null || fVarArr2 == null || fVarArr.length != fVarArr2.length) {
            return false;
        }
        for (int i6 = 0; i6 < fVarArr.length; i6++) {
            r0.f fVar = fVarArr[i6];
            char c3 = fVar.f21086a;
            r0.f fVar2 = fVarArr2[i6];
            if (c3 != fVar2.f21086a || fVar.f21087b.length != fVar2.f21087b.length) {
                return false;
            }
        }
        return true;
    }

    public static Type f(Type type) {
        if (type instanceof Class) {
            Class cls = (Class) type;
            return cls.isArray() ? new com.google.gson.internal.a(f(cls.getComponentType())) : cls;
        }
        if (type instanceof ParameterizedType) {
            ParameterizedType parameterizedType = (ParameterizedType) type;
            return new com.google.gson.internal.b(parameterizedType.getOwnerType(), parameterizedType.getRawType(), parameterizedType.getActualTypeArguments());
        }
        if (type instanceof GenericArrayType) {
            return new com.google.gson.internal.a(((GenericArrayType) type).getGenericComponentType());
        }
        if (!(type instanceof WildcardType)) {
            return type;
        }
        WildcardType wildcardType = (WildcardType) type;
        return new com.google.gson.internal.c(wildcardType.getUpperBounds(), wildcardType.getLowerBounds());
    }

    public static void g(Context context, AttributeSet attributeSet, int i6, int i10) {
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d6.a.I, i6, i10);
        boolean z2 = typedArrayObtainStyledAttributes.getBoolean(1, false);
        typedArrayObtainStyledAttributes.recycle();
        if (z2) {
            TypedValue typedValue = new TypedValue();
            if (!context.getTheme().resolveAttribute(com.sec.android.app.launcher.R.attr.isMaterialTheme, typedValue, true) || (typedValue.type == 18 && typedValue.data == 0)) {
                k(context, f23333r, "Theme.MaterialComponents");
            }
        }
        k(context, f23332q, "Theme.AppCompat");
    }

    public static void h(Type type) {
        k9.a.h(((type instanceof Class) && ((Class) type).isPrimitive()) ? false : true);
    }

    public static final void i(int i6) {
        if (new an.c(2, 36).v(i6)) {
            return;
        }
        StringBuilder sbF = b3.f("radix ", i6, " was not in valid range ");
        sbF.append(new an.c(2, 36));
        throw new IllegalArgumentException(sbF.toString());
    }

    public static boolean i0(Context context, String str) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        Intent intent = new Intent("android.intent.action.VIEW");
        ((fm.b) h0.f24859e.f24861b).getClass();
        intent.setFlags(268435456);
        try {
            try {
                intent.setData(Uri.parse("market://details?id=" + str));
                context.startActivity(intent);
                return true;
            } catch (ActivityNotFoundException unused) {
                intent.setData(Uri.parse("https://play.google.com/store/apps/details?id=" + str));
                context.startActivity(intent);
                return true;
            }
        } catch (ActivityNotFoundException unused2) {
            return false;
        }
    }

    public static void j(Context context, AttributeSet attributeSet, int[] iArr, int i6, int i10, int... iArr2) {
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d6.a.I, i6, i10);
        boolean z2 = false;
        if (!typedArrayObtainStyledAttributes.getBoolean(2, false)) {
            typedArrayObtainStyledAttributes.recycle();
            return;
        }
        if (iArr2.length != 0) {
            TypedArray typedArrayObtainStyledAttributes2 = context.obtainStyledAttributes(attributeSet, iArr, i6, i10);
            int length = iArr2.length;
            int i11 = 0;
            while (true) {
                if (i11 >= length) {
                    typedArrayObtainStyledAttributes2.recycle();
                    z2 = true;
                    break;
                } else {
                    if (typedArrayObtainStyledAttributes2.getResourceId(iArr2[i11], -1) == -1) {
                        typedArrayObtainStyledAttributes2.recycle();
                        break;
                    }
                    i11++;
                }
            }
        } else if (typedArrayObtainStyledAttributes.getResourceId(0, -1) != -1) {
            z2 = true;
            break;
        }
        typedArrayObtainStyledAttributes.recycle();
        if (!z2) {
            throw new IllegalArgumentException("This component requires that you specify a valid TextAppearance attribute. Update your app theme to inherit from Theme.MaterialComponents (or a descendant).");
        }
    }

    public static String j0(JSONObject jSONObject, String str) {
        return jSONObject.isNull(str) ? "" : jSONObject.optString(str, "");
    }

    /* JADX WARN: Code duplicated, block: B:11:0x001c A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:12:0x001d  */
    public static void k(Context context, int[] iArr, String str) {
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(iArr);
        boolean z2 = false;
        for (int i6 = 0; i6 < iArr.length; i6++) {
            if (!typedArrayObtainStyledAttributes.hasValue(i6)) {
                typedArrayObtainStyledAttributes.recycle();
                if (z2) {
                    throw new IllegalArgumentException(e.r("The style on this component requires your app theme to be ", str, " (or a descendant)."));
                }
            }
        }
        typedArrayObtainStyledAttributes.recycle();
        z2 = true;
        if (z2) {
            throw new IllegalArgumentException(e.r("The style on this component requires your app theme to be ", str, " (or a descendant)."));
        }
    }

    public static void k0(Context context) {
        context.getContentResolver().call(PanelInfoManagerProvider.f8080e, "refresh", (String) null, (Bundle) null);
    }

    /* JADX WARN: Code duplicated, block: B:31:0x0059  */
    /* JADX WARN: Code duplicated, block: B:42:0x0082  */
    /* JADX WARN: Code duplicated, block: B:44:0x0086  */
    /* JADX WARN: Code duplicated, block: B:47:0x0098  */
    /* JADX WARN: Code duplicated, block: B:49:0x00a0  */
    /* JADX WARN: Code duplicated, block: B:51:0x00a5  */
    /* JADX WARN: Code duplicated, block: B:53:0x00bb  */
    /* JADX WARN: Code duplicated, block: B:55:0x00c9 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:56:0x00cb  */
    /* JADX WARN: Code duplicated, block: B:60:0x00da  */
    /* JADX WARN: Code duplicated, block: B:61:0x00e4  */
    /* JADX WARN: Code duplicated, block: B:63:0x00e8  */
    /* JADX WARN: Code duplicated, block: B:65:0x00f5  */
    /* JADX WARN: Code duplicated, block: B:67:0x00ff  */
    /* JADX WARN: Code duplicated, block: B:69:0x0103  */
    /* JADX WARN: Code duplicated, block: B:70:0x010a  */
    /* JADX WARN: Code duplicated, block: B:72:0x011b  */
    /* JADX WARN: Code duplicated, block: B:78:0x012c  */
    /* JADX WARN: Code duplicated, block: B:79:0x0133  */
    /* JADX WARN: Code duplicated, block: B:94:0x00d5 A[SYNTHETIC] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v18 */
    /* JADX WARN: Type inference failed for: r11v0, types: [java.lang.reflect.Type] */
    /* JADX WARN: Type inference failed for: r11v1, types: [java.lang.reflect.Type] */
    /* JADX WARN: Type inference failed for: r11v10, types: [java.lang.Object, java.lang.reflect.Type] */
    /* JADX WARN: Type inference failed for: r11v16 */
    /* JADX WARN: Type inference failed for: r11v17 */
    /* JADX WARN: Type inference failed for: r11v19, types: [java.lang.reflect.Type[]] */
    /* JADX WARN: Type inference failed for: r11v2, types: [java.lang.reflect.WildcardType] */
    /* JADX WARN: Type inference failed for: r11v20 */
    /* JADX WARN: Type inference failed for: r11v3, types: [com.google.gson.internal.c] */
    /* JADX WARN: Type inference failed for: r11v4, types: [com.google.gson.internal.c] */
    /* JADX WARN: Type inference failed for: r11v5, types: [java.lang.reflect.ParameterizedType] */
    /* JADX WARN: Type inference failed for: r11v6, types: [java.lang.reflect.GenericArrayType] */
    /* JADX WARN: Type inference failed for: r11v7 */
    /* JADX WARN: Type inference failed for: r11v9 */
    /* JADX WARN: Type inference failed for: r12v0, types: [java.util.HashMap] */
    /* JADX WARN: Type inference failed for: r2v3 */
    public static Type l0(Type type, Class cls, Type type2, HashMap map) {
        Type[] lowerBounds;
        Type[] upperBounds;
        Type typeL0;
        Type[] upperBounds2;
        Type typeL1;
        Type[] lowerBounds2;
        Type typeL2;
        boolean z2;
        Type[] actualTypeArguments;
        int length;
        Type bVar;
        Type typeL3;
        Type genericComponentType;
        Type typeL4;
        TypeVariable typeVariable;
        TypeVariable typeVariable2 = null;
        do {
            int i6 = 0;
            if (!(type2 instanceof TypeVariable)) {
                if (!(type2 instanceof Class)) {
                    if (type2 instanceof GenericArrayType) {
                        if (type2 instanceof ParameterizedType) {
                            if (type2 instanceof WildcardType) {
                                break;
                            }
                            type2 = (WildcardType) type2;
                            lowerBounds = type2.getLowerBounds();
                            upperBounds = type2.getUpperBounds();
                            if (lowerBounds.length == 1) {
                                if (upperBounds.length != 1) {
                                    break;
                                }
                                if (typeL0 instanceof WildcardType) {
                                    upperBounds2 = ((WildcardType) typeL0).getUpperBounds();
                                } else {
                                    upperBounds2 = new Type[]{typeL0};
                                }
                                type2 = new com.google.gson.internal.c(upperBounds2, f23322e);
                                break;
                            }
                            typeL1 = l0(type, cls, lowerBounds[0], map);
                            if (typeL1 != lowerBounds[0]) {
                                break;
                            }
                            if (typeL1 instanceof WildcardType) {
                                lowerBounds2 = ((WildcardType) typeL1).getLowerBounds();
                            } else {
                                lowerBounds2 = new Type[]{typeL1};
                            }
                            type2 = new com.google.gson.internal.c(new Type[]{Object.class}, lowerBounds2);
                            break;
                        }
                        type2 = (ParameterizedType) type2;
                        Type ownerType = type2.getOwnerType();
                        typeL2 = l0(type, cls, ownerType, map);
                        z2 = !v(typeL2, ownerType);
                        actualTypeArguments = type2.getActualTypeArguments();
                        length = actualTypeArguments.length;
                        while (i6 < length) {
                            typeL3 = l0(type, cls, actualTypeArguments[i6], map);
                            if (v(typeL3, actualTypeArguments[i6])) {
                                if (!z2) {
                                    actualTypeArguments = (Type[]) actualTypeArguments.clone();
                                    z2 = true;
                                }
                                actualTypeArguments[i6] = typeL3;
                            }
                            i6++;
                        }
                        if (z2) {
                            break;
                        }
                        bVar = new com.google.gson.internal.b(typeL2, type2.getRawType(), actualTypeArguments);
                        type2 = bVar;
                        break;
                    }
                    type2 = (GenericArrayType) type2;
                    genericComponentType = type2.getGenericComponentType();
                    typeL4 = l0(type, cls, genericComponentType, map);
                    if (v(genericComponentType, typeL4)) {
                        bVar = new com.google.gson.internal.a(typeL4);
                        type2 = bVar;
                        break;
                    }
                    break;
                }
                Class cls2 = (Class) type2;
                if (!cls2.isArray()) {
                    if (type2 instanceof GenericArrayType) {
                        if (type2 instanceof ParameterizedType) {
                            if (type2 instanceof WildcardType) {
                                break;
                            }
                            type2 = (WildcardType) type2;
                            lowerBounds = type2.getLowerBounds();
                            upperBounds = type2.getUpperBounds();
                            if (lowerBounds.length == 1) {
                                if (upperBounds.length != 1 && (typeL0 = l0(type, cls, upperBounds[0], map)) != upperBounds[0]) {
                                    if (typeL0 instanceof WildcardType) {
                                        upperBounds2 = ((WildcardType) typeL0).getUpperBounds();
                                    } else {
                                        upperBounds2 = new Type[]{typeL0};
                                    }
                                    type2 = new com.google.gson.internal.c(upperBounds2, f23322e);
                                    break;
                                }
                                break;
                                break;
                            }
                            typeL1 = l0(type, cls, lowerBounds[0], map);
                            if (typeL1 != lowerBounds[0]) {
                                break;
                            }
                            if (typeL1 instanceof WildcardType) {
                                lowerBounds2 = ((WildcardType) typeL1).getLowerBounds();
                            } else {
                                lowerBounds2 = new Type[]{typeL1};
                            }
                            type2 = new com.google.gson.internal.c(new Type[]{Object.class}, lowerBounds2);
                            break;
                        }
                        type2 = (ParameterizedType) type2;
                        Type ownerType2 = type2.getOwnerType();
                        typeL2 = l0(type, cls, ownerType2, map);
                        z2 = !v(typeL2, ownerType2);
                        actualTypeArguments = type2.getActualTypeArguments();
                        length = actualTypeArguments.length;
                        while (i6 < length) {
                            typeL3 = l0(type, cls, actualTypeArguments[i6], map);
                            if (v(typeL3, actualTypeArguments[i6])) {
                                if (!z2) {
                                    actualTypeArguments = (Type[]) actualTypeArguments.clone();
                                    z2 = true;
                                }
                                actualTypeArguments[i6] = typeL3;
                            }
                            i6++;
                        }
                        if (z2) {
                            break;
                        }
                        bVar = new com.google.gson.internal.b(typeL2, type2.getRawType(), actualTypeArguments);
                        type2 = bVar;
                        break;
                    }
                    type2 = (GenericArrayType) type2;
                    genericComponentType = type2.getGenericComponentType();
                    typeL4 = l0(type, cls, genericComponentType, map);
                    if (v(genericComponentType, typeL4)) {
                        break;
                    }
                    bVar = new com.google.gson.internal.a(typeL4);
                    type2 = bVar;
                    break;
                }
                Class<?> componentType = cls2.getComponentType();
                Type typeL5 = l0(type, cls, componentType, map);
                if (!v(componentType, typeL5)) {
                    bVar = new com.google.gson.internal.a(typeL5);
                    type2 = bVar;
                    break;
                }
                type2 = cls2;
                break;
            }
            typeVariable = (TypeVariable) type2;
            Type type3 = (Type) map.get(typeVariable);
            if (type3 != null) {
                return type3 == Void.TYPE ? type2 : type3;
            }
            map.put(typeVariable, Void.TYPE);
            if (typeVariable2 == null) {
                typeVariable2 = typeVariable;
            }
            GenericDeclaration genericDeclaration = typeVariable.getGenericDeclaration();
            Class cls3 = genericDeclaration instanceof Class ? (Class) genericDeclaration : null;
            if (cls3 == null) {
                type2 = typeVariable;
            } else {
                Type typeC = C(type, cls, cls3);
                if (typeC instanceof ParameterizedType) {
                    TypeVariable[] typeParameters = cls3.getTypeParameters();
                    int length2 = typeParameters.length;
                    while (true) {
                        if (i6 >= length2) {
                            throw new NoSuchElementException();
                        }
                        if (typeVariable.equals(typeParameters[i6])) {
                            type2 = ((ParameterizedType) typeC).getActualTypeArguments()[i6];
                            break;
                        }
                        i6++;
                    }
                } else {
                    type2 = typeVariable;
                }
            }
        } while (type2 != typeVariable);
        if (typeVariable2 != null) {
            map.put(typeVariable2, type2);
        }
        return type2;
    }

    public static final int m0(float f10) {
        if (Float.isNaN(f10)) {
            throw new IllegalArgumentException("Cannot round NaN value.");
        }
        return Math.round(f10);
    }

    public static final g[] n(List list) {
        if (list == null || list.isEmpty()) {
            list = null;
        }
        if (list == null) {
            return f23326k;
        }
        Object[] array = list.toArray(new g[0]);
        if (array != null) {
            return (g[]) array;
        }
        throw new NullPointerException("null cannot be cast to non-null type kotlin.Array<T>");
    }

    public static int n0(int i6) {
        Method methodC = k9.c.C(HapticFeedbackConstants.class, "hidden_semGetVibrationIndex", Integer.TYPE);
        if (methodC == null) {
            return -1;
        }
        Object objM0 = k9.c.m0(null, methodC, Integer.valueOf(i6));
        if (objM0 instanceof Integer) {
            return ((Integer) objM0).intValue();
        }
        return -1;
    }

    public static float[] o(float[] fArr, int i6) {
        if (i6 < 0) {
            throw new IllegalArgumentException();
        }
        int length = fArr.length;
        if (length < 0) {
            throw new ArrayIndexOutOfBoundsException();
        }
        int i10 = i6 - 0;
        int iMin = Math.min(i10, length - 0);
        float[] fArr2 = new float[i10];
        System.arraycopy(fArr, 0, fArr2, 0, iMin);
        return fArr2;
    }

    public static void o0(Context context, String str) {
        k.m(context, "context");
        tf.d dVar = new tf.d(context);
        tf.a aVar = new tf.a();
        aVar.f23049a = str;
        tf.d.a(dVar, aVar);
    }

    public static void p(InputStream inputStream, ByteArrayOutputStream byteArrayOutputStream) throws IOException {
        byte[] bArr = new byte[AppTransitionParams.TransitionParams.FLAG_CROP];
        int i6 = inputStream.read(bArr);
        while (i6 >= 0) {
            byteArrayOutputStream.write(bArr, 0, i6);
            i6 = inputStream.read(bArr);
        }
    }

    public static void p0(Bundle bundle, Context context) {
        if (zn.a.f26464p == null) {
            zn.a.f26464p = new bk.a(4);
        }
        bk.a aVar = zn.a.f26464p;
        aVar.getClass();
        aVar.invokeStaticMethod("setDeadZoneHole", new Class[]{Context.class, Bundle.class}, context, bundle);
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0031  */
    /* JADX WARN: Code duplicated, block: B:21:0x0047  */
    /* JADX WARN: Code duplicated, block: B:49:0x0097 A[Catch: NumberFormatException -> 0x00bc, LOOP:3: B:29:0x006c->B:49:0x0097, LOOP_END, TryCatch #0 {NumberFormatException -> 0x00bc, blocks: (B:26:0x0059, B:29:0x006c, B:31:0x0072, B:36:0x0080, B:49:0x0097, B:51:0x009c, B:54:0x00ac, B:56:0x00b1), top: B:71:0x0059 }] */
    /* JADX WARN: Code duplicated, block: B:51:0x009c A[Catch: NumberFormatException -> 0x00bc, TryCatch #0 {NumberFormatException -> 0x00bc, blocks: (B:26:0x0059, B:29:0x006c, B:31:0x0072, B:36:0x0080, B:49:0x0097, B:51:0x009c, B:54:0x00ac, B:56:0x00b1), top: B:71:0x0059 }] */
    /* JADX WARN: Code duplicated, block: B:53:0x00ab  */
    /* JADX WARN: Code duplicated, block: B:54:0x00ac A[Catch: NumberFormatException -> 0x00bc, TryCatch #0 {NumberFormatException -> 0x00bc, blocks: (B:26:0x0059, B:29:0x006c, B:31:0x0072, B:36:0x0080, B:49:0x0097, B:51:0x009c, B:54:0x00ac, B:56:0x00b1), top: B:71:0x0059 }] */
    /* JADX WARN: Code duplicated, block: B:61:0x00cb  */
    /* JADX WARN: Code duplicated, block: B:75:0x00d9 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:84:0x0096 A[SYNTHETIC] */
    /* JADX WARN: Code restructure failed: missing block: B:41:0x008a, code lost:
    
        if (r13 == 0) goto L42;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static r0.f[] q(String str) {
        String strTrim;
        float[] fArrO;
        if (str == null) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        int i6 = 0;
        int i10 = 1;
        int i11 = 0;
        while (i10 < str.length()) {
            while (i10 < str.length()) {
                char cCharAt = str.charAt(i10);
                if ((cCharAt - 'Z') * (cCharAt - 'A') > 0) {
                    if ((cCharAt - 'z') * (cCharAt - 'a') > 0) {
                        continue;
                    } else if (cCharAt != 'e' && cCharAt != 'E') {
                        strTrim = str.substring(i6, i10).trim();
                        if (strTrim.length() <= 0) {
                            if (strTrim.charAt(i11) != 'z' || strTrim.charAt(i11) == 'Z') {
                                fArrO = new float[i11];
                            } else {
                                try {
                                    float[] fArr = new float[strTrim.length()];
                                    int length = strTrim.length();
                                    int i12 = 1;
                                    int i13 = i11;
                                    while (i12 < length) {
                                        int i14 = i13;
                                        int i15 = i14;
                                        int i16 = i15;
                                        int i17 = i12;
                                        while (i17 < strTrim.length()) {
                                            char cCharAt2 = strTrim.charAt(i17);
                                            if (cCharAt2 != ' ') {
                                                if (cCharAt2 == 'E' || cCharAt2 == 'e') {
                                                    i16 = 1;
                                                } else {
                                                    switch (cCharAt2) {
                                                        case '-':
                                                            if (i17 != i12) {
                                                            }
                                                            break;
                                                        case '.':
                                                            if (i15 != 0) {
                                                                i14 = 1;
                                                            } else {
                                                                i15 = 1;
                                                            }
                                                            break;
                                                    }
                                                    i16 = 0;
                                                }
                                                if (i13 != 0) {
                                                    if (i12 < i17) {
                                                        fArr[i11] = Float.parseFloat(strTrim.substring(i12, i17));
                                                        i11++;
                                                    }
                                                    if (i14 == 0) {
                                                        i17++;
                                                    }
                                                    i12 = i17;
                                                    i13 = 0;
                                                } else {
                                                    i17++;
                                                }
                                            }
                                            i13 = 1;
                                            i16 = 0;
                                            if (i13 != 0) {
                                                if (i12 < i17) {
                                                    fArr[i11] = Float.parseFloat(strTrim.substring(i12, i17));
                                                    i11++;
                                                }
                                                if (i14 == 0) {
                                                    i17++;
                                                }
                                                i12 = i17;
                                                i13 = 0;
                                            } else {
                                                i17++;
                                            }
                                        }
                                        if (i12 < i17) {
                                            fArr[i11] = Float.parseFloat(strTrim.substring(i12, i17));
                                            i11++;
                                        }
                                        if (i14 == 0) {
                                            i17++;
                                        }
                                        i12 = i17;
                                        i13 = 0;
                                    }
                                    fArrO = o(fArr, i11);
                                    i11 = 0;
                                } catch (NumberFormatException e3) {
                                    throw new RuntimeException(e.r("error in parsing \"", strTrim, "\""), e3);
                                }
                            }
                            arrayList.add(new r0.f(strTrim.charAt(i11), fArrO));
                        }
                        i11 = 0;
                        int i18 = i10;
                        i10++;
                        i6 = i18;
                    }
                } else if (cCharAt != 'e') {
                    continue;
                }
                i10++;
            }
            strTrim = str.substring(i6, i10).trim();
            if (strTrim.length() <= 0) {
                if (strTrim.charAt(i11) != 'z') {
                    fArrO = new float[i11];
                } else {
                    fArrO = new float[i11];
                }
                arrayList.add(new r0.f(strTrim.charAt(i11), fArrO));
            }
            i11 = 0;
            int i19 = i10;
            i10++;
            i6 = i19;
        }
        if (i10 - i6 == 1 && i6 < str.length()) {
            arrayList.add(new r0.f(str.charAt(i6), new float[0]));
        }
        return (r0.f[]) arrayList.toArray(new r0.f[arrayList.size()]);
    }

    public static void q0(View view, float f10) {
        int integer = view.getResources().getInteger(com.sec.android.app.launcher.R.integer.app_bar_elevation_anim_duration);
        StateListAnimator stateListAnimator = new StateListAnimator();
        long j10 = integer;
        stateListAnimator.addState(new int[]{R.attr.state_enabled, com.sec.android.app.launcher.R.attr.state_liftable, -2130969837}, ObjectAnimator.ofFloat(view, "elevation", 0.0f).setDuration(j10));
        stateListAnimator.addState(new int[]{R.attr.state_enabled}, ObjectAnimator.ofFloat(view, "elevation", f10).setDuration(j10));
        stateListAnimator.addState(new int[0], ObjectAnimator.ofFloat(view, "elevation", 0.0f).setDuration(0L));
        view.setStateListAnimator(stateListAnimator);
    }

    public static Path r(String str) {
        Path path = new Path();
        r0.f[] fVarArrQ = q(str);
        if (fVarArrQ == null) {
            return null;
        }
        try {
            r0.f.b(fVarArrQ, path);
            return path;
        } catch (RuntimeException e3) {
            throw new RuntimeException(e.q("Error in parsing ", str), e3);
        }
    }

    public static final void r0(ViewGroup viewGroup, float f10) {
        k.m(viewGroup, "view");
        ViewGroup.LayoutParams layoutParams = viewGroup.getLayoutParams();
        LinearLayout.LayoutParams layoutParams2 = layoutParams instanceof LinearLayout.LayoutParams ? (LinearLayout.LayoutParams) layoutParams : null;
        if (layoutParams2 != null) {
            layoutParams2.weight = f10;
        }
        viewGroup.setLayoutParams(layoutParams2);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public static final Object s(d0 d0Var, Continuation continuation) {
        f0 f0Var;
        d0 d0Var2;
        CompletableJob completableJob;
        if (continuation instanceof f0) {
            f0Var = (f0) continuation;
            int i6 = f0Var.f10198j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                f0Var.f10198j = i6 - Integer.MIN_VALUE;
            } else {
                f0Var = new f0(continuation);
            }
        } else {
            f0Var = new f0(continuation);
        }
        Object result = f0Var.f10197i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = f0Var.f10198j;
        if (i10 == 0) {
            uh.a.l0(result);
            CompletableJob completableJobJob$default = JobKt__JobKt.Job$default((Job) null, 1, (Object) null);
            Job job = (Job) f0Var.getContext().get(Job.Key);
            if (job != null) {
                job.invokeOnCompletion(new androidx.compose.ui.platform.e(15, completableJobJob$default));
            }
            s0 s0Var = d0Var.f10172c;
            if (s0Var == null) {
                k.Z("internalTransactionExecutor");
                throw null;
            }
            f0Var.f10195e = d0Var;
            f0Var.f10196h = completableJobJob$default;
            f0Var.f10198j = 1;
            CancellableContinuationImpl cancellableContinuationImpl = new CancellableContinuationImpl(IntrinsicsKt.intercepted(f0Var), 1);
            cancellableContinuationImpl.initCancellability();
            cancellableContinuationImpl.invokeOnCancellation(new androidx.compose.ui.platform.e(14, completableJobJob$default));
            try {
                s0Var.execute(new j(cancellableContinuationImpl, completableJobJob$default, 6));
            } catch (RejectedExecutionException e3) {
                cancellableContinuationImpl.cancel(new IllegalStateException("Unable to acquire a thread to perform the database transaction.", e3));
            }
            result = cancellableContinuationImpl.getResult();
            if (result == IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                DebugProbesKt.probeCoroutineSuspended(f0Var);
            }
            if (result == coroutine_suspended) {
                return coroutine_suspended;
            }
            d0Var2 = d0Var;
            completableJob = completableJobJob$default;
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            completableJob = f0Var.f10196h;
            d0Var2 = f0Var.f10195e;
            uh.a.l0(result);
        }
        ContinuationInterceptor continuationInterceptor = (ContinuationInterceptor) result;
        n0 n0Var = new n0(completableJob, continuationInterceptor);
        return continuationInterceptor.plus(n0Var).plus(ThreadContextElementKt.asContextElement(d0Var2.f10179j, Boxing.boxInt(System.identityHashCode(completableJob))));
    }

    public static final Set s0(Object... objArr) {
        int length;
        int length2 = objArr.length;
        q qVar = q.f18315e;
        if (length2 <= 0 || (length = objArr.length) == 0) {
            return qVar;
        }
        if (length == 1) {
            Set setSingleton = Collections.singleton(objArr[0]);
            k.l(setSingleton, "singleton(element)");
            return setSingleton;
        }
        LinkedHashSet linkedHashSet = new LinkedHashSet(zn.a.Q(objArr.length));
        for (Object obj : objArr) {
            linkedHashSet.add(obj);
        }
        return linkedHashSet;
    }

    public static r0.f[] t(r0.f[] fVarArr) {
        if (fVarArr == null) {
            return null;
        }
        r0.f[] fVarArr2 = new r0.f[fVarArr.length];
        for (int i6 = 0; i6 < fVarArr.length; i6++) {
            fVarArr2[i6] = new r0.f(fVarArr[i6]);
        }
        return fVarArr2;
    }

    public static final int u(char c3) {
        int iDigit = Character.digit((int) c3, 10);
        if (iDigit >= 0) {
            return iDigit;
        }
        throw new IllegalArgumentException("Char " + c3 + " is not a decimal digit");
    }

    public static String u0(Type type) {
        return type instanceof Class ? ((Class) type).getName() : type.toString();
    }

    public static boolean v(Type type, Type type2) {
        return type == type2 || (type != null && type.equals(type2));
    }

    public static void v0(Context context, ArrayList arrayList) {
        Bundle bundle = new Bundle();
        bundle.putInt(SALogging.Constants.Detail.KEY_TYPE, 2);
        bundle.putParcelableArrayList("panelInfoList", arrayList);
        context.getContentResolver().call(PanelInfoManagerProvider.f8080e, "updatePanelInfo", (String) null, bundle);
    }

    public static final boolean w(char c3, char c7, boolean z2) {
        if (c3 == c7) {
            return true;
        }
        if (!z2) {
            return false;
        }
        char upperCase = Character.toUpperCase(c3);
        char upperCase2 = Character.toUpperCase(c7);
        return upperCase == upperCase2 || Character.toLowerCase(upperCase) == Character.toLowerCase(upperCase2);
    }

    /* JADX WARN: Code duplicated, block: B:27:0x0073 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:28:0x0074 A[PHI: r7
      0x0074: PHI (r7v11 java.lang.Object) = (r7v8 java.lang.Object), (r7v1 java.lang.Object) binds: [B:26:0x0071, B:12:0x0028] A[DONT_GENERATE, DONT_INLINE], RETURN] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public static final Object w0(d0 d0Var, um.c cVar, Continuation continuation) {
        g0 g0Var;
        if (continuation instanceof g0) {
            g0Var = (g0) continuation;
            int i6 = g0Var.f10209j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                g0Var.f10209j = i6 - Integer.MIN_VALUE;
            } else {
                g0Var = new g0(continuation);
            }
        } else {
            g0Var = new g0(continuation);
        }
        Object objS = g0Var.f10208i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = g0Var.f10209j;
        if (i10 != 0) {
            if (i10 == 1) {
                cVar = g0Var.f10207h;
                d0Var = g0Var.f10206e;
                uh.a.l0(objS);
            } else {
                if (i10 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(objS);
            }
            return objS;
        }
        uh.a.l0(objS);
        n0 n0Var = (n0) g0Var.getContext().get(n0.f10257j);
        if (n0Var == null || (coroutineContext = n0Var.f10259h) == null) {
            g0Var.f10206e = d0Var;
            g0Var.f10207h = cVar;
            g0Var.f10209j = 1;
            objS = s(d0Var, g0Var);
            if (objS == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        f3.h0 h0Var = new f3.h0(d0Var, cVar, null);
        g0Var.f10206e = null;
        g0Var.f10207h = null;
        g0Var.f10209j = 2;
        objS = BuildersKt.withContext(coroutineContext, h0Var, g0Var);
        if (objS == coroutine_suspended) {
            return coroutine_suspended;
        }
        return objS;
        CoroutineContext coroutineContext = (CoroutineContext) objS;
        f3.h0 h0Var2 = new f3.h0(d0Var, cVar, null);
        g0Var.f10206e = null;
        g0Var.f10207h = null;
        g0Var.f10209j = 2;
        objS = BuildersKt.withContext(coroutineContext, h0Var2, g0Var);
        if (objS == coroutine_suspended) {
            return coroutine_suspended;
        }
        return objS;
    }

    public static boolean x(Type type, Type type2) {
        if (type == type2) {
            return true;
        }
        if (type instanceof Class) {
            return type.equals(type2);
        }
        if (type instanceof ParameterizedType) {
            if (!(type2 instanceof ParameterizedType)) {
                return false;
            }
            ParameterizedType parameterizedType = (ParameterizedType) type;
            ParameterizedType parameterizedType2 = (ParameterizedType) type2;
            return v(parameterizedType.getOwnerType(), parameterizedType2.getOwnerType()) && parameterizedType.getRawType().equals(parameterizedType2.getRawType()) && Arrays.equals(parameterizedType.getActualTypeArguments(), parameterizedType2.getActualTypeArguments());
        }
        if (type instanceof GenericArrayType) {
            if (type2 instanceof GenericArrayType) {
                return x(((GenericArrayType) type).getGenericComponentType(), ((GenericArrayType) type2).getGenericComponentType());
            }
            return false;
        }
        if (type instanceof WildcardType) {
            if (!(type2 instanceof WildcardType)) {
                return false;
            }
            WildcardType wildcardType = (WildcardType) type;
            WildcardType wildcardType2 = (WildcardType) type2;
            return Arrays.equals(wildcardType.getUpperBounds(), wildcardType2.getUpperBounds()) && Arrays.equals(wildcardType.getLowerBounds(), wildcardType2.getLowerBounds());
        }
        if (!(type instanceof TypeVariable) || !(type2 instanceof TypeVariable)) {
            return false;
        }
        TypeVariable typeVariable = (TypeVariable) type;
        TypeVariable typeVariable2 = (TypeVariable) type2;
        return typeVariable.getGenericDeclaration() == typeVariable2.getGenericDeclaration() && typeVariable.getName().equals(typeVariable2.getName());
    }

    public static String y(Context context, String str, String str2) {
        PackageManager packageManager = context.getPackageManager();
        try {
            return (String) packageManager.getApplicationLabel(packageManager.getApplicationInfo(str, 0));
        } catch (PackageManager.NameNotFoundException e3) {
            Log.e("Edge.PackageUtils", e3.getMessage(), e3);
            return str2;
        }
    }

    public static final ComponentName z(PackageManager packageManager, String str) {
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        Intent intent = new Intent();
        intent.addCategory("android.intent.category.LAUNCHER");
        intent.setAction("android.intent.action.MAIN");
        intent.setPackage(str);
        List<ResolveInfo> listQueryIntentActivities = packageManager.queryIntentActivities(intent, PackageManager.ResolveInfoFlags.of(0L));
        k.l(listQueryIntentActivities, "queryIntentActivities(in…r.ResolveInfoFlags.of(0))");
        ActivityInfo activityInfo = listQueryIntentActivities.isEmpty() ? null : listQueryIntentActivities.get(0).activityInfo;
        if (activityInfo != null) {
            return new ComponentName(activityInfo.packageName, activityInfo.name);
        }
        return null;
    }

    public abstract mm.f J(c4 c4Var);

    public int P(View view) {
        return 0;
    }

    public int Q() {
        return 0;
    }

    public abstract boolean Y(c4 c4Var);

    public void d0(int i6) {
    }

    public void e0(int i6, View view) {
    }

    public abstract void f0(int i6);

    public abstract void g0(View view, int i6, int i10, int i11);

    public abstract void h0(View view, float f10, float f11);

    public abstract int l(int i6, View view);

    public abstract int m(int i6, View view);

    public abstract boolean t0(int i6, View view);
}
