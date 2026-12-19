package k9;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import android.media.AudioManager;
import android.os.Bundle;
import android.provider.Settings;
import android.support.v4.media.e;
import android.text.SpannableString;
import android.text.TextPaint;
import android.text.TextUtils;
import android.text.style.ForegroundColorSpan;
import android.text.style.StyleSpan;
import android.text.util.Linkify;
import android.util.AttributeSet;
import android.util.Base64;
import android.util.DisplayMetrics;
import android.util.JsonReader;
import android.util.Log;
import android.util.TypedValue;
import android.util.Xml;
import android.view.ContextThemeWrapper;
import android.view.LayoutInflater;
import android.view.accessibility.AccessibilityManager;
import android.widget.CompoundButton;
import android.widget.TextView;
import androidx.appcompat.widget.b3;
import androidx.appcompat.widget.h2;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import com.google.api.client.http.HttpStatusCodes;
import com.honeyspace.common.utils.OverlayAppsHelper;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.samsung.app.honeyspace.edge.settings.PanelManagerProvider;
import com.sec.android.app.launcher.R;
import d9.f1;
import dagger.MembersInjector;
import dalvik.system.PathClassLoader;
import dn.n;
import f3.b0;
import g0.g;
import gi.k;
import hj.r0;
import hk.d;
import hk.f;
import hk.o;
import hk.p;
import hk.q;
import hk.y;
import java.io.Closeable;
import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.StringTokenizer;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import nm.m;
import org.json.JSONArray;
import org.json.JSONObject;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;
import q7.x;
import ui.h;
import ui.i;

/* JADX INFO: loaded from: classes.dex */
public abstract class c implements MembersInjector {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static float f16209j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static float f16210k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static float f16211l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static float f16212m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static SharedPreferences f16213n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static bk.a f16214o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static bk.b f16215p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static dk.a f16216q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static AlertDialog f16217r;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final int[] f16206e = new int[0];

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final long[] f16207h = new long[0];

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final Object[] f16208i = new Object[0];

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final byte[] f16218s = {65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 43, 47};

    public static int A(PathClassLoader pathClassLoader, Object obj) {
        Method methodG = tm.a.G(pathClassLoader, "com.samsung.android.calendar.secfeature.lunarcalendar.SolarLunarConverter", "getDay", new Class[0]);
        if (methodG == null) {
            return 19;
        }
        Object objM0 = m0(obj, methodG, new Object[0]);
        if (objM0 instanceof Integer) {
            return ((Integer) objM0).intValue();
        }
        return 19;
    }

    public static final void A0(Object[] objArr, int i6, int i10) {
        k.m(objArr, "<this>");
        while (i6 < i10) {
            objArr[i6] = null;
            i6++;
        }
    }

    public static Field B(Class cls, String str) {
        Field declaredField;
        try {
            declaredField = cls.getDeclaredField(str);
            if (declaredField != null) {
                try {
                    declaredField.setAccessible(true);
                } catch (NoSuchFieldException unused) {
                    Log.w("SeslBaseReflector", "Reflector did not find field = ".concat(str));
                }
            }
        } catch (NoSuchFieldException unused2) {
            declaredField = null;
        }
        return declaredField;
    }

    public static char[] B0(TextPaint textPaint, String str, char[] cArr) {
        Method methodC = C(TextUtils.class, "hidden_semGetPrefixCharForSpan", TextPaint.class, CharSequence.class, char[].class);
        if (methodC == null) {
            return new char[0];
        }
        Object objM0 = m0(null, methodC, textPaint, str, cArr);
        if (objM0 instanceof char[]) {
            return (char[]) objM0;
        }
        return null;
    }

    public static Method C(Class cls, String str, Class... clsArr) {
        Method declaredMethod;
        try {
            declaredMethod = cls.getDeclaredMethod(str, clsArr);
            if (declaredMethod != null) {
                try {
                    declaredMethod.setAccessible(true);
                } catch (NoSuchMethodException unused) {
                    Log.w("SeslBaseReflector", "Reflector did not find method = ".concat(str));
                }
            }
        } catch (NoSuchMethodException unused2) {
            declaredMethod = null;
        }
        return declaredMethod;
    }

    public static void C0(int i6, TextView textView, boolean z2) {
        Method methodC = C(TextView.class, "hidden_semSetButtonShapeEnabled", Boolean.TYPE, Integer.TYPE);
        if (methodC != null) {
            m0(textView, methodC, Boolean.valueOf(z2), Integer.valueOf(i6));
        }
    }

    public static Method D(String str, String str2, Class... clsArr) {
        Class clsW = w(str);
        Method declaredMethod = null;
        if (clsW != null) {
            try {
                declaredMethod = clsW.getDeclaredMethod(str2, clsArr);
                if (declaredMethod != null) {
                    declaredMethod.setAccessible(true);
                }
            } catch (NoSuchMethodException unused) {
                Log.w("SeslBaseReflector", "Reflector did not find method = ".concat(str2));
            }
        }
        return declaredMethod;
    }

    public static void D0(TextView textView, boolean z2) {
        Method methodC = C(TextView.class, "hidden_semSetButtonShapeEnabled", Boolean.TYPE);
        if (methodC != null) {
            m0(textView, methodC, Boolean.valueOf(z2));
        }
    }

    public static Drawable E(Context context, int i6) {
        return h2.a().c(context, i6);
    }

    public static void E0(Field field, Object obj, Integer num) {
        try {
            field.set(obj, num);
        } catch (IllegalAccessException e3) {
            Log.e("SeslBaseReflector", field.getName() + " IllegalAccessException", e3);
        } catch (IllegalArgumentException e10) {
            Log.e("SeslBaseReflector", field.getName() + " IllegalArgumentException", e10);
        }
    }

    public static int F(Context context) {
        return Settings.System.getInt(context.getContentResolver(), "active_edge_area", 1);
    }

    public static final void F0(CompoundButton compoundButton, boolean z2) {
        k.m(compoundButton, "<this>");
        Object systemService = compoundButton.getContext().getSystemService("accessibility");
        AccessibilityManager accessibilityManager = systemService instanceof AccessibilityManager ? (AccessibilityManager) systemService : null;
        if (accessibilityManager == null || !accessibilityManager.isEnabled()) {
            return;
        }
        if (z2) {
            compoundButton.setFocusable(true);
            compoundButton.setClickable(true);
        } else {
            compoundButton.setFocusable(false);
            compoundButton.setClickable(false);
        }
    }

    public static int G(Context context) {
        return Settings.System.getInt(context.getContentResolver(), "edge_show_screen", 0);
    }

    public static void G0(Context context, boolean z2) {
        SharedPreferences.Editor editorEdit = c0(context).edit();
        editorEdit.putBoolean("edge_handle_setting_value", z2);
        editorEdit.apply();
    }

    public static Field H(String str) {
        try {
            return AudioManager.class.getField(str);
        } catch (NoSuchFieldException unused) {
            Log.w("SeslBaseReflector", "Reflector did not find field = ".concat(str));
            return null;
        }
    }

    public static void H0(Context context, boolean z2) {
        SharedPreferences.Editor editorEdit = c0(context).edit();
        editorEdit.putBoolean("edge_handler_long_press", z2);
        editorEdit.apply();
    }

    public static float I(Context context) {
        if (f16210k <= 0.0f) {
            f.b().c(context);
            l0(context, true);
        }
        return f16210k;
    }

    public static void I0(Context context, float f10) {
        d.a().b(context.getContentResolver(), 2, "edge_handler_position_percent", f10);
    }

    public static float J(Context context) {
        if (f16212m <= 0.0f) {
            f.b().c(context);
            j0(context);
        }
        return f16212m;
    }

    public static void J0(Context context, float f10) {
        d.a().b(context.getContentResolver(), 3, "edge_handle_size_percent", f10);
    }

    public static float K(Context context) {
        if (f16211l <= 0.0f) {
            f.b().c(context);
            l0(context, true);
        }
        return f16211l;
    }

    public static void K0(Context context, int i6) {
        d.a().c(context.getContentResolver(), 3, "edge_handle_transparency", i6);
    }

    public static float L(Context context) {
        return Settings.System.getFloat(context.getContentResolver(), "edge_handler_position_percent", J(context));
    }

    public static void L0(Context context, boolean z2) {
        SharedPreferences.Editor editorEdit = c0(context).edit();
        editorEdit.putBoolean("edge_vibration", z2);
        editorEdit.apply();
    }

    public static float M(Context context) {
        float f10 = Settings.Secure.getFloat(context.getContentResolver(), "edge_handle_size_percent", I(context));
        if (f10 != -1.0f) {
            return f10;
        }
        float fI = I(context);
        J0(context, I(context));
        return fI;
    }

    public static void M0(Context context, int i6) {
        SharedPreferences.Editor editorEdit = c0(context).edit();
        editorEdit.putInt("edge_handler_width", i6);
        editorEdit.apply();
    }

    public static float N(Context context) {
        if (f16209j <= 0.0f) {
            f.b().c(context);
            l0(context, true);
        }
        return f16209j;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static final void N0(TextView textView, String str, int i6) {
        int iQ0;
        k.m(textView, "<this>");
        k.m(str, OverlayAppsHelper.DATA_SEARCH);
        boolean z2 = false;
        if ((str.length() == 0) == true) {
            textView.setText(textView.getText().toString());
            return;
        }
        String string = textView.getText().toString();
        SpannableString spannableString = new SpannableString(string);
        StringTokenizer stringTokenizer = new StringTokenizer(str);
        while (stringTokenizer.hasMoreTokens()) {
            String strNextToken = stringTokenizer.nextToken();
            String strSubstring = string;
            int i10 = z2 ? 1 : 0;
            while (true) {
                TextPaint paint = textView.getPaint();
                k.l(strNextToken, "token");
                char[] charArray = strNextToken.toCharArray();
                k.l(charArray, "this as java.lang.String).toCharArray()");
                char[] cArrB0 = B0(paint, strSubstring, charArray);
                if (cArrB0 != null) {
                    if (((cArrB0.length == 0 ? (char) 1 : z2 ? 1 : 0) ^ 1) != 0) {
                        StringBuilder sb2 = new StringBuilder();
                        sb2.append((CharSequence) "");
                        int length = cArrB0.length;
                        int i11 = z2 ? 1 : 0;
                        int i12 = i11;
                        while (i11 < length) {
                            char c3 = cArrB0[i11];
                            i12++;
                            if (i12 > 1) {
                                sb2.append((CharSequence) ", ");
                            }
                            sb2.append(c3);
                            i11++;
                        }
                        sb2.append((CharSequence) "");
                        strNextToken = sb2.toString();
                        k.l(strNextToken, "joinTo(StringBuilder(), …ed, transform).toString()");
                    }
                }
                Locale locale = Locale.getDefault();
                k.l(locale, "getDefault()");
                String lowerCase = strSubstring.toLowerCase(locale);
                k.l(lowerCase, "this as java.lang.String).toLowerCase(locale)");
                if (strSubstring.length() == lowerCase.length()) {
                    Locale locale2 = Locale.getDefault();
                    k.l(locale2, "getDefault()");
                    String lowerCase2 = strNextToken.toLowerCase(locale2);
                    k.l(lowerCase2, "this as java.lang.String).toLowerCase(locale)");
                    iQ0 = j2.a.a(lowerCase, lowerCase2);
                } else {
                    iQ0 = n.q0(strSubstring, strNextToken, z2 ? 1 : 0, z2, 6);
                }
                if (iQ0 < 0) {
                    break;
                }
                int length2 = strNextToken.length() + iQ0;
                int i13 = iQ0 + i10;
                i10 += length2;
                int length3 = spannableString.length();
                if (i10 <= length3) {
                    length3 = i10;
                }
                spannableString.setSpan(new ForegroundColorSpan(i6), i13, length3, 17);
                spannableString.setSpan(new StyleSpan(1), i13, length3, 33);
                int length4 = strSubstring.length();
                if (length2 > length4) {
                    length2 = length4;
                }
                strSubstring = strSubstring.substring(length2);
                k.l(strSubstring, "this as java.lang.String).substring(startIndex)");
                Locale locale3 = Locale.getDefault();
                k.l(locale3, "getDefault()");
                String lowerCase3 = strSubstring.toLowerCase(locale3);
                k.l(lowerCase3, "this as java.lang.String).toLowerCase(locale)");
                Locale locale4 = Locale.getDefault();
                k.l(locale4, "getDefault()");
                String lowerCase4 = strNextToken.toLowerCase(locale4);
                k.l(lowerCase4, "this as java.lang.String).toLowerCase(locale)");
                if (!n.h0(lowerCase3, lowerCase4, false) || i10 >= 200) {
                    z2 = false;
                    break;
                }
                z2 = false;
            }
        }
        textView.setText(spannableString);
    }

    public static int O(Context context) {
        int i6 = Settings.Secure.getInt(context.getContentResolver(), "edge_handle_transparency", 70);
        if (i6 != -1) {
            return i6;
        }
        K0(context, 70);
        return 70;
    }

    public static final void O0(TextView textView) {
        float f10 = textView.getResources().getConfiguration().fontScale;
        if (f10 > 1.3f) {
            textView.setTextSize(0, (textView.getTextSize() / f10) * 1.3f);
        }
    }

    public static int P(Context context) {
        return c0(context).getInt("edge_handler_width", xj.a.f25729o ? 1 : 0);
    }

    public static void P0(Context context) {
        if (xj.a.w) {
            Rect rect = F(context) == 1 ? p.f13904b : p.f13905c;
            int iF0 = f0(context, L(context), M(context));
            int iN = y.n(context, M(context));
            int i6 = iF0 + iN;
            if (iF0 <= rect.bottom && i6 >= rect.top) {
                StringBuilder sbS = e.s("Handle top : ", iF0, ", Handle bottom : ", i6, ", Notch top : ");
                sbS.append(rect.top);
                sbS.append(", Notch bottom : ");
                sbS.append(rect.bottom);
                Log.i("Edge.HandleSettingUtils", sbS.toString());
                int iF = y.f(context) + y.a(context);
                I0(context, y.o(context, a0(iF0, i6, iN, rect, iF, y.c(context) + iF)));
            }
        }
    }

    public static int Q(Context context, int i6) {
        if (i6 == 0) {
            return context.getResources().getDimensionPixelSize(R.dimen.trigger_width_thin);
        }
        return 2 == i6 ? context.getResources().getDimensionPixelSize(R.dimen.trigger_width_thick) : context.getResources().getDimensionPixelSize(R.dimen.trigger_width_middle);
    }

    public static void Q0(XmlResourceParser xmlResourceParser) throws XmlPullParserException, IOException {
        int i6 = 1;
        while (i6 > 0) {
            int next = xmlResourceParser.next();
            if (next == 2) {
                i6++;
            } else if (next == 3) {
                i6--;
            }
        }
    }

    public static dk.a R() {
        if (f16216q == null) {
            f16216q = new dk.a();
        }
        return f16216q;
    }

    public static int R0(int i6) {
        return (int) (((long) Integer.rotateLeft((int) (((long) i6) * (-862048943)), 15)) * 461845907);
    }

    public static bk.a S() {
        if (f16214o == null) {
            f16214o = new bk.a(9);
        }
        return f16214o;
    }

    public static final String S0(Throwable th2) {
        k.m(th2, "<this>");
        StringWriter stringWriter = new StringWriter();
        PrintWriter printWriter = new PrintWriter(stringWriter);
        th2.printStackTrace(printWriter);
        printWriter.flush();
        String string = stringWriter.toString();
        k.l(string, "sw.toString()");
        return string;
    }

    public static Method T(Class cls, String str, Class... clsArr) {
        try {
            return cls.getMethod(str, clsArr);
        } catch (NoSuchMethodException unused) {
            Log.w("SeslBaseReflector", "Reflector did not find method = ".concat(str));
            return null;
        }
    }

    public static final an.a T0(an.c cVar, int i6) {
        k.m(cVar, "<this>");
        boolean z2 = i6 > 0;
        Integer numValueOf = Integer.valueOf(i6);
        k.m(numValueOf, "step");
        if (z2) {
            if (cVar.f535i <= 0) {
                i6 = -i6;
            }
            return new an.a(cVar.f533e, cVar.f534h, i6);
        }
        throw new IllegalArgumentException("Step must be positive, was: " + numValueOf + '.');
    }

    public static Method U(String str, String str2, Class... clsArr) {
        Class clsW = w(str);
        if (clsW != null) {
            try {
                return clsW.getMethod(str2, clsArr);
            } catch (NoSuchMethodException unused) {
                Log.w("SeslBaseReflector", "Reflector did not find method = ".concat(str2));
            }
        }
        return null;
    }

    public static final void U0(r0 r0Var, List list, int i6) {
        k.m(r0Var, "<this>");
        k.m(list, "list");
        if (list.isEmpty()) {
            return;
        }
        List listS0 = m.S0(list, i6 == 1 ? 3 : 4);
        int i10 = 0;
        for (Object obj : listS0) {
            int i11 = i10 + 1;
            if (i10 < 0) {
                uh.a.k0();
                throw null;
            }
            ((AppsEdgeItem) obj).setPosition(i10);
            i10 = i11;
        }
        r0Var.b(listS0);
    }

    public static int V(PathClassLoader pathClassLoader, Object obj) {
        Method methodG = tm.a.G(pathClassLoader, "com.samsung.android.calendar.secfeature.lunarcalendar.SolarLunarConverter", "getMonth", new Class[0]);
        if (methodG == null) {
            return 10;
        }
        Object objM0 = m0(obj, methodG, new Object[0]);
        if (objM0 instanceof Integer) {
            return ((Integer) objM0).intValue();
        }
        return 10;
    }

    public static JSONArray V0(JsonReader jsonReader) {
        JSONArray jSONArray = new JSONArray();
        try {
            jsonReader.beginArray();
            boolean z2 = false;
            while (jsonReader.hasNext() && !z2) {
                int i6 = lh.a.f17099a[jsonReader.peek().ordinal()];
                if (i6 == 1) {
                    jSONArray.put(jsonReader.nextString());
                } else if (i6 == 2) {
                    jSONArray.put(new BigDecimal(jsonReader.nextString()));
                } else if (i6 == 3) {
                    jSONArray.put(W0(jsonReader));
                } else if (i6 == 4) {
                    z2 = true;
                }
            }
            jsonReader.endArray();
        } catch (Exception e3) {
            e3.printStackTrace();
        }
        return jSONArray;
    }

    public static q0.c W(TypedArray typedArray, XmlPullParser xmlPullParser, Resources.Theme theme, String str, int i6) {
        q0.c cVarC;
        if (h0(xmlPullParser, str)) {
            TypedValue typedValue = new TypedValue();
            typedArray.getValue(i6, typedValue);
            int i10 = typedValue.type;
            if (i10 >= 28 && i10 <= 31) {
                return new q0.c((Shader) null, (ColorStateList) null, typedValue.data);
            }
            try {
                cVarC = q0.c.c(typedArray.getResources(), typedArray.getResourceId(i6, 0), theme);
            } catch (Exception e3) {
                Log.e("ComplexColorCompat", "Failed to inflate ComplexColor.", e3);
                cVarC = null;
            }
            if (cVarC != null) {
                return cVarC;
            }
        }
        return new q0.c((Shader) null, (ColorStateList) null, 0);
    }

    public static JSONObject W0(JsonReader jsonReader) {
        JSONObject jSONObject = new JSONObject();
        try {
            jsonReader.beginObject();
            String strNextName = "";
            boolean z2 = false;
            while (jsonReader.hasNext() && !z2) {
                try {
                    switch (lh.a.f17099a[jsonReader.peek().ordinal()]) {
                        case 1:
                            jSONObject.put(strNextName, jsonReader.nextString());
                            break;
                        case 2:
                            jSONObject.put(strNextName, new BigDecimal(jsonReader.nextString()));
                            break;
                        case 3:
                            jSONObject.put(strNextName, W0(jsonReader));
                            break;
                        case 4:
                        default:
                            jsonReader.skipValue();
                            break;
                        case 5:
                            strNextName = jsonReader.nextName();
                            break;
                        case 6:
                            jSONObject.put(strNextName, jsonReader.nextBoolean());
                            break;
                        case 7:
                            jsonReader.nextNull();
                            jSONObject.put(strNextName, (Object) null);
                            break;
                        case 8:
                            jSONObject.put(strNextName, V0(jsonReader));
                            break;
                        case 9:
                            z2 = true;
                            break;
                    }
                } catch (Exception e3) {
                    e3.printStackTrace();
                }
            }
            jsonReader.endObject();
        } catch (IOException e10) {
            e10.printStackTrace();
        }
        return jSONObject;
    }

    public static float X(TypedArray typedArray, XmlPullParser xmlPullParser, String str, int i6, float f10) {
        return !h0(xmlPullParser, str) ? f10 : typedArray.getFloat(i6, f10);
    }

    public static final an.c X0(int i6, int i10) {
        if (i10 > Integer.MIN_VALUE) {
            return new an.c(i6, i10 - 1);
        }
        an.c cVar = an.c.f540j;
        return an.c.f540j;
    }

    public static int Y(TypedArray typedArray, XmlPullParser xmlPullParser, String str, int i6, int i10) {
        return !h0(xmlPullParser, str) ? i10 : typedArray.getInt(i6, i10);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r6v2 */
    /* JADX WARN: Type inference failed for: r6v3 */
    /* JADX WARN: Type inference failed for: r6v4, types: [ui.b] */
    /* JADX WARN: Type inference failed for: r6v5, types: [ui.h] */
    /* JADX WARN: Type inference failed for: r6v8 */
    public static Object Y0(h hVar, List list, Continuation continuation) {
        ui.a aVar;
        ?? r10;
        Iterator it;
        if (continuation instanceof ui.a) {
            aVar = (ui.a) continuation;
            int i6 = aVar.f24104j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                aVar.f24104j = i6 - Integer.MIN_VALUE;
            } else {
                aVar = new ui.a(continuation);
            }
        } else {
            aVar = new ui.a(continuation);
        }
        Object obj = aVar.f24103i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = aVar.f24104j;
        if (i10 == 0) {
            uh.a.l0(obj);
            Iterator it2 = list.iterator();
            r10 = hVar;
            it = it2;
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            it = aVar.f24102h;
            ui.b bVar = aVar.f24101e;
            uh.a.l0(obj);
            r10 = bVar;
        }
        while (it.hasNext()) {
            i iVar = (i) it.next();
            aVar.f24101e = r10;
            aVar.f24102h = it;
            aVar.f24104j = 1;
            r10 = (h) r10;
            if (r10.h(iVar, aVar) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return mm.n.f17980a;
    }

    public static AlertDialog Z(Context context, o oVar) {
        AlertDialog.Builder message = new AlertDialog.Builder(context).setMessage(context.getString(R.string.settings_data_allow_dialog_msg, context.getString(R.string.settings_edge_panels)));
        message.setPositiveButton(context.getString(R.string.settings_data_allow), new hk.m(oVar, 2));
        message.setNegativeButton(context.getString(R.string.settings_data_deny), new hk.m(oVar, 3));
        message.setOnDismissListener(new hk.n(oVar, 1));
        return message.create();
    }

    public static boolean Z0(int i6, int i10, int i11, int i12) {
        return (i11 == 1 || i11 == 2 || (i11 == 4 && i6 != 2)) || (i12 == 1 || i12 == 2 || (i12 == 4 && i10 != 2));
    }

    public static Object a(x xVar) {
        if (xVar == null) {
            return null;
        }
        return xVar.b();
    }

    public static int a0(int i6, int i10, int i11, Rect rect, int i12, int i13) {
        int i14 = ((((((float) (i6 + i10)) * 0.5f) > rect.exactCenterY() ? 1 : ((((float) (i6 + i10)) * 0.5f) == rect.exactCenterY() ? 0 : -1)) > 0 ? Math.abs(rect.bottom - i13) < i11 : Math.abs(rect.top - i12) >= i11 ? i6 - (i10 - rect.top) : rect.bottom) + ((int) ((i11 / 2.0f) + 0.5f))) - i12;
        e.x("Changed handler position : ", i14, "Edge.HandleSettingUtils");
        return i14;
    }

    public static final void b(Throwable th2, Throwable th3) {
        k.m(th2, "<this>");
        k.m(th3, "exception");
        if (th2 != th3) {
            pm.c.f20416a.a(th2, th3);
        }
    }

    public static int b0(Context context, int i6, int i10) {
        if (!xj.a.w) {
            return i6;
        }
        Rect rect = F(context) == 1 ? p.f13904b : p.f13905c;
        int iF = y.f(context) + y.a(context);
        int i11 = (i6 - ((int) ((i10 / 2.0f) + 0.5f))) + iF;
        int i12 = i11 + i10;
        if (!(i11 <= rect.bottom && i12 >= rect.top)) {
            return i6;
        }
        StringBuilder sbS = e.s("Handle top : ", i11, ", Handle bottom : ", i12, ", Notch top : ");
        sbS.append(rect.top);
        sbS.append(", Notch bottom : ");
        sbS.append(rect.bottom);
        Log.i("Edge.HandleSettingUtils", sbS.toString());
        return a0(i11, i12, i10, rect, iF, y.c(context) + iF);
    }

    public static final Object[] c(int i6) {
        if (i6 >= 0) {
            return new Object[i6];
        }
        throw new IllegalArgumentException("capacity must be non-negative.".toString());
    }

    public static SharedPreferences c0(Context context) {
        if (f16213n == null) {
            f16213n = context.getSharedPreferences("cocktailbar_shared_prefs", 0);
        }
        return f16213n;
    }

    /* JADX WARN: Code duplicated, block: B:24:0x0043  */
    /* JADX WARN: Code duplicated, block: B:25:0x0045  */
    public static boolean d(int i6, Rect rect, Rect rect2, Rect rect3) {
        boolean z2;
        int i10;
        int i11;
        boolean zE = e(i6, rect, rect2);
        if (e(i6, rect, rect3) || !zE) {
            return false;
        }
        if (i6 != 17) {
            if (i6 != 33) {
                if (i6 != 66) {
                    if (i6 != 130) {
                        throw new IllegalArgumentException("direction must be one of {FOCUS_UP, FOCUS_DOWN, FOCUS_LEFT, FOCUS_RIGHT}.");
                    }
                    if (rect.bottom <= rect3.top) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                } else if (rect.right <= rect3.left) {
                    z2 = true;
                } else {
                    z2 = false;
                }
            } else if (rect.top >= rect3.bottom) {
                z2 = true;
            } else {
                z2 = false;
            }
        } else if (rect.left >= rect3.right) {
            z2 = true;
        } else {
            z2 = false;
        }
        if (!z2 || i6 == 17 || i6 == 66) {
            return true;
        }
        int iS0 = s0(i6, rect, rect2);
        if (i6 == 17) {
            i10 = rect.left;
            i11 = rect3.left;
        } else if (i6 == 33) {
            i10 = rect.top;
            i11 = rect3.top;
        } else if (i6 == 66) {
            i10 = rect3.right;
            i11 = rect.right;
        } else {
            if (i6 != 130) {
                throw new IllegalArgumentException("direction must be one of {FOCUS_UP, FOCUS_DOWN, FOCUS_LEFT, FOCUS_RIGHT}.");
            }
            i10 = rect3.bottom;
            i11 = rect.bottom;
        }
        return iS0 < Math.max(1, i10 - i11);
    }

    public static boolean d0(Context context) {
        return Settings.System.getInt(context.getContentResolver(), "show_button_background", 0) == 1;
    }

    public static boolean e(int i6, Rect rect, Rect rect2) {
        if (i6 != 17) {
            if (i6 != 33) {
                if (i6 != 66) {
                    if (i6 != 130) {
                        throw new IllegalArgumentException("direction must be one of {FOCUS_UP, FOCUS_DOWN, FOCUS_LEFT, FOCUS_RIGHT}.");
                    }
                }
            }
            return rect2.right >= rect.left && rect2.left <= rect.right;
        }
        return rect2.bottom >= rect.top && rect2.top <= rect.bottom;
    }

    public static String e0(TypedArray typedArray, int i6, int i10) {
        String string = typedArray.getString(i6);
        return string == null ? typedArray.getString(i10) : string;
    }

    public static int f(int i6, int i10, int[] iArr) {
        int i11 = i6 - 1;
        int i12 = 0;
        while (i12 <= i11) {
            int i13 = (i12 + i11) >>> 1;
            int i14 = iArr[i13];
            if (i14 < i10) {
                i12 = i13 + 1;
            } else {
                if (i14 <= i10) {
                    return i13;
                }
                i11 = i13 - 1;
            }
        }
        return ~i12;
    }

    public static int f0(Context context, float f10, float f11) {
        int iN = y.n(context, f10);
        int iN2 = (int) ((y.n(context, f11) / 2.0f) + 0.5f);
        int iF = (iN - iN2) + y.f(context) + y.a(context);
        StringBuilder sbS = e.s("getTriggerMarginOnTop retY=", iF, " halfHandleSize=", iN2, " getTriggerPosition=");
        sbS.append(f10);
        Log.i("Edge.HandleSettingUtils", sbS.toString());
        return iF;
    }

    public static int g(long[] jArr, int i6, long j10) {
        int i10 = i6 - 1;
        int i11 = 0;
        while (i11 <= i10) {
            int i12 = (i11 + i10) >>> 1;
            long j11 = jArr[i12];
            if (j11 < j10) {
                i11 = i12 + 1;
            } else {
                if (j11 <= j10) {
                    return i12;
                }
                i10 = i12 - 1;
            }
        }
        return ~i11;
    }

    public static int g0(PathClassLoader pathClassLoader, Object obj) {
        Method methodG = tm.a.G(pathClassLoader, "com.samsung.android.calendar.secfeature.lunarcalendar.SolarLunarConverter", "getYear", new Class[0]);
        if (methodG == null) {
            return 2019;
        }
        Object objM0 = m0(obj, methodG, new Object[0]);
        if (objM0 instanceof Integer) {
            return ((Integer) objM0).intValue();
        }
        return 2019;
    }

    public static void h(Object obj, Object obj2) {
        if (obj == null) {
            throw new NullPointerException(e.p("null key in entry: null=", obj2));
        }
        if (obj2 != null) {
            return;
        }
        throw new NullPointerException("null value in entry: " + obj + "=null");
    }

    public static boolean h0(XmlPullParser xmlPullParser, String str) {
        return xmlPullParser.getAttributeValue("http://schemas.android.com/apk/res/android", str) != null;
    }

    public static void i(int i6, String str) {
        if (i6 >= 0) {
            return;
        }
        throw new IllegalArgumentException(str + " cannot be negative but was: " + i6);
    }

    public static int i0(Set set) {
        Iterator it = set.iterator();
        int i6 = 0;
        while (it.hasNext()) {
            Object next = it.next();
            i6 = ~(~(i6 + (next != null ? next.hashCode() : 0)));
        }
        return i6;
    }

    public static float j(float f10, float f11, float f12) {
        if (f10 < f11) {
            return f11;
        }
        return f10 > f12 ? f12 : f10;
    }

    public static void j0(Context context) {
        int iD = y.d(context, 1);
        DisplayMetrics displayMetricsJ = hi.a.J(context);
        f16212m = ((((Math.max(displayMetricsJ.heightPixels, displayMetricsJ.widthPixels) / 3.0f) - ((f.b().a().getResources().getDimensionPixelSize(R.dimen.setting_handle_size_default) * f.b().f13878c) / 2.0f)) - (y.f(context) + y.a(context))) / iD) * 100.0f;
    }

    public static int k(int i6, int i10, int i11) {
        if (i6 < i10) {
            return i10;
        }
        return i6 > i11 ? i11 : i6;
    }

    public static void k0(Context context) {
        l0(context, true);
    }

    public static final void l(Closeable closeable, Throwable th2) {
        if (closeable != null) {
            if (th2 == null) {
                closeable.close();
                return;
            }
            try {
                closeable.close();
            } catch (Throwable th3) {
                b(th2, th3);
            }
        }
    }

    public static void l0(Context context, boolean z2) {
        int i6 = 1;
        int iD = y.d(context, 1);
        Context contextA = f.b().a();
        float f10 = f.b().f13878c;
        float f11 = f16209j;
        if (f11 == 0.0f) {
            f11 = c0(context).getFloat("handler_smallest_percent", 0.0f);
        }
        float f12 = f16211l;
        if (f12 == 0.0f) {
            f12 = c0(context).getFloat("handler_largest_percent", 0.0f);
        }
        float f13 = iD;
        f16209j = ((contextA.getResources().getDimensionPixelSize(R.dimen.setting_handle_size_smallest) * f10) / f13) * 100.0f;
        f16210k = ((contextA.getResources().getDimensionPixelSize(R.dimen.setting_handle_size_default) * f10) / f13) * 100.0f;
        f16211l = ((contextA.getResources().getDimensionPixelSize(R.dimen.setting_handle_size_largest) * f10) / f13) * 100.0f;
        SharedPreferences.Editor editorEdit = c0(context).edit();
        editorEdit.putFloat("handler_smallest_percent", f16209j);
        editorEdit.putFloat("handler_largest_percent", f16211l);
        editorEdit.apply();
        if (f11 <= 0.0f || f12 <= 0.0f) {
            return;
        }
        float fM = M(context);
        float f14 = f16211l;
        float f15 = f16209j;
        float fC = com.honeyspace.ui.common.parser.a.c(f14, f15, (fM - f11) / (f12 - f11), f15);
        StringBuilder sb2 = new StringBuilder("cs : ");
        sb2.append(f16209j);
        sb2.append(", cl : ");
        e.z(sb2, f16211l, ", ch : ", fC, ", ps : ");
        e.z(sb2, f11, ", pl : ", f12, ", ph : ");
        sb2.append(fM);
        sb2.append(", ah : ");
        sb2.append(iD);
        q.f13906a.execute(new ak.a(context, i6, sb2.toString()));
        if (z2) {
            J0(context, fC);
        } else {
            Settings.Secure.putFloat(context.getContentResolver(), "edge_handle_size_percent", fC);
        }
    }

    public static final int m(int i6) {
        if (i6 < 16) {
            return 16;
        }
        return i6;
    }

    public static Object m0(Object obj, Method method, Object... objArr) {
        if (method == null) {
            Log.d("SeslBaseReflector", "method is null");
            return null;
        }
        try {
            return method.invoke(obj, objArr);
        } catch (IllegalAccessException e3) {
            Log.e("SeslBaseReflector", method.getName() + " IllegalAccessException", e3);
            return null;
        } catch (IllegalArgumentException e10) {
            Log.e("SeslBaseReflector", method.getName() + " IllegalArgumentException", e10);
            return null;
        } catch (InvocationTargetException e11) {
            Log.e("SeslBaseReflector", method.getName() + " InvocationTargetException", e11);
            return null;
        }
    }

    public static final float n(float f10, float f11, float f12) {
        if (f11 <= f12) {
            if (f10 < f11) {
                return f11;
            }
            return f10 > f12 ? f12 : f10;
        }
        throw new IllegalArgumentException("Cannot coerce value to an empty range: maximum " + f12 + " is less than minimum " + f11 + '.');
    }

    public static boolean n0(int i6, Rect rect, Rect rect2) {
        if (i6 == 17) {
            int i10 = rect.right;
            int i11 = rect2.right;
            return (i10 > i11 || rect.left >= i11) && rect.left > rect2.left;
        }
        if (i6 == 33) {
            int i12 = rect.bottom;
            int i13 = rect2.bottom;
            return (i12 > i13 || rect.top >= i13) && rect.top > rect2.top;
        }
        if (i6 == 66) {
            int i14 = rect.left;
            int i15 = rect2.left;
            return (i14 < i15 || rect.right <= i15) && rect.right < rect2.right;
        }
        if (i6 != 130) {
            throw new IllegalArgumentException("direction must be one of {FOCUS_UP, FOCUS_DOWN, FOCUS_LEFT, FOCUS_RIGHT}.");
        }
        int i16 = rect.top;
        int i17 = rect2.top;
        return (i16 < i17 || rect.bottom <= i17) && rect.bottom < rect2.bottom;
    }

    public static final long o(long j10) {
        if (j10 < -4611686018427387903L) {
            return -4611686018427387903L;
        }
        if (j10 > 4611686018427387903L) {
            return 4611686018427387903L;
        }
        return j10;
    }

    public static boolean o0(Context context) {
        return c0(context).getBoolean("edge_handler_long_press", !xj.a.a());
    }

    public static void p(PathClassLoader pathClassLoader, Object obj, int i6, int i10, int i11, boolean z2) {
        Class cls = Integer.TYPE;
        Method methodG = tm.a.G(pathClassLoader, "com.samsung.android.calendar.secfeature.lunarcalendar.SolarLunarConverter", "convertLunarToSolar", cls, cls, cls, Boolean.TYPE);
        if (methodG != null) {
            m0(obj, methodG, Integer.valueOf(i6), Integer.valueOf(i10), Integer.valueOf(i11), Boolean.valueOf(z2));
        }
    }

    public static boolean p0(Context context) {
        return c0(context).getBoolean("edge_vibration", true);
    }

    public static AlertDialog q(Context context, final um.c cVar, um.a aVar) {
        String strReplaceAll;
        String strReplaceAll2;
        k.m(context, "context");
        ContextThemeWrapper contextThemeWrapper = new ContextThemeWrapper(context, 2132018059);
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(contextThemeWrapper);
        int i6 = f1.f8448h;
        f1 f1Var = (f1) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.terms_and_conditions_alert_layout, null, false, DataBindingUtil.getDefaultComponent());
        k.l(f1Var, "inflate(\n               …      false\n            )");
        StringBuilder sb2 = new StringBuilder();
        sb2.append(contextThemeWrapper.getString(R.string.search_tnc_desc));
        sb2.append("\n\n");
        sb2.append(contextThemeWrapper.getString(R.string.search_tnc_desc_going_to));
        sb2.append("\n\n");
        int i10 = 1;
        sb2.append(contextThemeWrapper.getString(R.string.search_tnc_desc_term, "", "", "", ""));
        TextView textView = f1Var.f8449e;
        textView.setText(sb2);
        Linkify.TransformFilter transformFilter = new Linkify.TransformFilter() { // from class: v9.a
            @Override // android.text.util.Linkify.TransformFilter
            public final String transformUrl(Matcher matcher, String str) {
                return "";
            }
        };
        String string = contextThemeWrapper.getString(R.string.search_tnc_desc_term, "#1#", "#2#", "#3#", "#4#");
        Matcher matcher = Pattern.compile("#1#[\\s\\S]+#2#").matcher(string);
        Matcher matcher2 = Pattern.compile("#3#[\\s\\S]+#4#").matcher(string);
        if (matcher.find()) {
            String strGroup = matcher.group();
            k.l(strGroup, "termsAndConditions.group()");
            Pattern patternCompile = Pattern.compile("#\\d#");
            k.l(patternCompile, "compile(pattern)");
            strReplaceAll = patternCompile.matcher(strGroup).replaceAll("");
            k.l(strReplaceAll, "nativePattern.matcher(in…).replaceAll(replacement)");
        } else {
            strReplaceAll = null;
        }
        if (matcher2.find()) {
            String strGroup2 = matcher2.group();
            k.l(strGroup2, "privacyPolicy.group()");
            Pattern patternCompile2 = Pattern.compile("#\\d#");
            k.l(patternCompile2, "compile(pattern)");
            strReplaceAll2 = patternCompile2.matcher(strGroup2).replaceAll("");
            k.l(strReplaceAll2, "nativePattern.matcher(in…).replaceAll(replacement)");
        } else {
            strReplaceAll2 = null;
        }
        if (!TextUtils.isEmpty(strReplaceAll)) {
            Linkify.addLinks(textView, Pattern.compile(strReplaceAll), "https://branch.app.link/discovery-terms", (Linkify.MatchFilter) null, transformFilter);
        }
        if (!TextUtils.isEmpty(strReplaceAll2)) {
            Linkify.addLinks(textView, Pattern.compile(strReplaceAll2), "https://branch.app.link/discovery-privacy", (Linkify.MatchFilter) null, transformFilter);
        }
        AlertDialog alertDialogCreate = new AlertDialog.Builder(contextThemeWrapper).setTitle(R.string.search_tnc_nearby_places).setView(f1Var.getRoot()).setPositiveButton(R.string.search_tnc_india_agree, new o9.b(i10, cVar, aVar)).setOnCancelListener(new DialogInterface.OnCancelListener() { // from class: v9.b
            @Override // android.content.DialogInterface.OnCancelListener
            public final void onCancel(DialogInterface dialogInterface) {
                um.c cVar2 = cVar;
                k.m(cVar2, "$setEnableSearchForPlaces");
                cVar2.invoke(Boolean.FALSE);
            }
        }).create();
        f16217r = alertDialogCreate;
        return alertDialogCreate;
    }

    public static final void q0(TextView textView) {
        float textSize = textView.getTextSize();
        float f10 = textView.getResources().getConfiguration().fontScale;
        if (f10 > 1.3f) {
            textSize = (textSize / f10) * 1.3f;
        }
        textView.setTextSize(0, textSize);
    }

    public static final b0 r(Context context, Class cls, String str) {
        k.m(context, "context");
        if (true ^ (str == null || n.s0(str))) {
            return new b0(context, cls, str);
        }
        throw new IllegalArgumentException("Cannot build a database with null or empty name. If you are trying to create an in memory database, use Room.inMemoryDatabaseBuilder".toString());
    }

    public static int r0(int i6, RoundingMode roundingMode) {
        if (i6 <= 0) {
            throw new IllegalArgumentException(b3.d("x (", i6, ") must be > 0"));
        }
        switch (s7.a.f22021a[roundingMode.ordinal()]) {
            case 1:
                if (!((i6 > 0) & (((i6 + (-1)) & i6) == 0))) {
                    throw new ArithmeticException("mode was UNNECESSARY, but rounding was necessary");
                }
                break;
            case 2:
            case 3:
                break;
            case 4:
            case 5:
                return 32 - Integer.numberOfLeadingZeros(i6 - 1);
            case 6:
            case 7:
            case 8:
                int iNumberOfLeadingZeros = Integer.numberOfLeadingZeros(i6);
                return (31 - iNumberOfLeadingZeros) + ((~(~(((-1257966797) >>> iNumberOfLeadingZeros) - i6))) >>> 31);
            default:
                throw new AssertionError();
        }
        return 31 - Integer.numberOfLeadingZeros(i6);
    }

    public static int s(int i6, int i10, RoundingMode roundingMode) {
        roundingMode.getClass();
        if (i10 == 0) {
            throw new ArithmeticException("/ by zero");
        }
        int i11 = i6 / i10;
        int i12 = i6 - (i10 * i11);
        if (i12 == 0) {
            return i11;
        }
        boolean z2 = true;
        int i13 = ((i6 ^ i10) >> 31) | 1;
        switch (s7.a.f22021a[roundingMode.ordinal()]) {
            case 1:
                if (!(i12 == 0)) {
                    throw new ArithmeticException("mode was UNNECESSARY, but rounding was necessary");
                }
                z2 = false;
                break;
                break;
            case 2:
                z2 = false;
                break;
            case 3:
                if (i13 >= 0) {
                    z2 = false;
                }
                break;
            case 4:
                break;
            case 5:
                if (i13 <= 0) {
                    z2 = false;
                }
                break;
            case 6:
            case 7:
            case 8:
                int iAbs = Math.abs(i12);
                int iAbs2 = iAbs - (Math.abs(i10) - iAbs);
                if (iAbs2 != 0) {
                    if (iAbs2 <= 0) {
                        z2 = false;
                    }
                } else if (roundingMode != RoundingMode.HALF_UP) {
                    if (!((roundingMode == RoundingMode.HALF_EVEN) & ((i11 & 1) != 0))) {
                        z2 = false;
                    }
                }
                break;
            default:
                throw new AssertionError();
        }
        return z2 ? i11 + i13 : i11;
    }

    public static int s0(int i6, Rect rect, Rect rect2) {
        int i10;
        int i11;
        if (i6 == 17) {
            i10 = rect.left;
            i11 = rect2.right;
        } else if (i6 == 33) {
            i10 = rect.top;
            i11 = rect2.bottom;
        } else if (i6 == 66) {
            i10 = rect2.left;
            i11 = rect.right;
        } else {
            if (i6 != 130) {
                throw new IllegalArgumentException("direction must be one of {FOCUS_UP, FOCUS_DOWN, FOCUS_LEFT, FOCUS_RIGHT}.");
            }
            i10 = rect2.top;
            i11 = rect.bottom;
        }
        return Math.max(0, i10 - i11);
    }

    public static h0.m t(g0.e eVar, int i6, ArrayList arrayList, h0.m mVar) {
        boolean z2;
        int i10;
        int i11 = i6 == 0 ? eVar.f11388m0 : eVar.f11390n0;
        if (i11 != -1 && (mVar == null || i11 != mVar.f12619b)) {
            for (int i12 = 0; i12 < arrayList.size(); i12++) {
                h0.m mVar2 = (h0.m) arrayList.get(i12);
                if (mVar2.f12619b == i11) {
                    if (mVar != null) {
                        mVar.c(i6, mVar2);
                        arrayList.remove(mVar);
                    }
                    mVar = mVar2;
                    break;
                }
            }
        } else if (i11 != -1) {
            return mVar;
        }
        if (mVar == null) {
            if (eVar instanceof g0.i) {
                g0.i iVar = (g0.i) eVar;
                int i13 = 0;
                while (true) {
                    if (i13 >= iVar.f11420q0) {
                        i10 = -1;
                        break;
                    }
                    g0.e eVar2 = iVar.f11419p0[i13];
                    if ((i6 == 0 && (i10 = eVar2.f11388m0) != -1) || (i6 == 1 && (i10 = eVar2.f11390n0) != -1)) {
                        break;
                    }
                    i13++;
                }
                if (i10 != -1) {
                    for (int i14 = 0; i14 < arrayList.size(); i14++) {
                        h0.m mVar3 = (h0.m) arrayList.get(i14);
                        if (mVar3.f12619b == i10) {
                            mVar = mVar3;
                            break;
                        }
                    }
                }
            }
            if (mVar == null) {
                mVar = new h0.m(i6);
            }
            arrayList.add(mVar);
        }
        ArrayList arrayList2 = mVar.f12618a;
        if (arrayList2.contains(eVar)) {
            z2 = false;
        } else {
            arrayList2.add(eVar);
            z2 = true;
        }
        if (z2) {
            if (eVar instanceof g) {
                g gVar = (g) eVar;
                gVar.f11416s0.b(gVar.f11417t0 == 0 ? 1 : 0, mVar, arrayList);
            }
            int i15 = mVar.f12619b;
            if (i6 == 0) {
                eVar.f11388m0 = i15;
                eVar.H.b(i6, mVar, arrayList);
                eVar.J.b(i6, mVar, arrayList);
            } else {
                eVar.f11390n0 = i15;
                eVar.I.b(i6, mVar, arrayList);
                eVar.L.b(i6, mVar, arrayList);
                eVar.K.b(i6, mVar, arrayList);
            }
            eVar.O.b(i6, mVar, arrayList);
        }
        return mVar;
    }

    public static String t0() {
        return TextUtils.isEmpty("SmartSwitchManager") ? "MSDG[SmartSwitchFileShare]" : "SmartSwitchManager[SmartSwitchFileShare]";
    }

    public static Object u(Object obj, Field field) {
        try {
            return field.get(obj);
        } catch (IllegalAccessException e3) {
            Log.e("SeslBaseReflector", field.getName() + " IllegalAccessException", e3);
            return null;
        } catch (IllegalArgumentException e10) {
            Log.e("SeslBaseReflector", field.getName() + " IllegalArgumentException", e10);
            return null;
        }
    }

    public static void u0(String str) throws NoSuchAlgorithmException {
        MessageDigest messageDigest = MessageDigest.getInstance("SHA1");
        messageDigest.reset();
        messageDigest.update(str.getBytes("UTF-8"));
        byte[] bArrDigest = messageDigest.digest();
        String string = "";
        for (byte b3 : bArrDigest) {
            StringBuilder sbO = com.honeyspace.ui.common.parser.a.o(string);
            sbO.append(Integer.toString((b3 & 255) + 256, 16).substring(1));
            string = sbO.toString();
        }
    }

    public static int v(Context context, int i6, int i10) {
        TypedValue typedValue = new TypedValue();
        context.getTheme().resolveAttribute(i6, typedValue, true);
        return typedValue.resourceId != 0 ? i6 : i10;
    }

    public static int v0(int i6, Rect rect, Rect rect2) {
        if (i6 != 17) {
            if (i6 != 33) {
                if (i6 != 66) {
                    if (i6 != 130) {
                        throw new IllegalArgumentException("direction must be one of {FOCUS_UP, FOCUS_DOWN, FOCUS_LEFT, FOCUS_RIGHT}.");
                    }
                }
            }
            return Math.abs(((rect.width() / 2) + rect.left) - ((rect2.width() / 2) + rect2.left));
        }
        return Math.abs(((rect.height() / 2) + rect.top) - ((rect2.height() / 2) + rect2.top));
    }

    public static Class w(String str) {
        try {
            return Class.forName(str);
        } catch (ClassNotFoundException unused) {
            Log.w("SeslBaseReflector", "Fail to get class = ".concat(str));
            return null;
        }
    }

    public static void w0(Context context, ArrayList arrayList) {
        Bundle bundle = new Bundle();
        bundle.putParcelableArrayList("panelInfoList", arrayList);
        context.getContentResolver().call(PanelManagerProvider.f8081e, "notifyPanelSetChanged", (String) null, bundle);
    }

    public static Bitmap x(Bitmap bitmap, Resources resources, boolean z2) {
        k.m(bitmap, "image");
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(bitmap.getWidth(), bitmap.getHeight(), bitmap.getConfig());
        k.l(bitmapCreateBitmap, "createBitmap(image.width…age.height, image.config)");
        bitmapCreateBitmap.setDensity(bitmap.getDensity());
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        Paint paint = new Paint(1);
        paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_OVER));
        canvas.drawBitmap(bitmap, 0.0f, 0.0f, paint);
        Bitmap bitmapDecodeResource = BitmapFactory.decodeResource(resources, R.drawable.folder_color_line);
        if (z2) {
            k.l(bitmapDecodeResource, "border");
            paint.setColorFilter(new PorterDuffColorFilter(resources.getColor(R.color.popup_folder_color_button_tint_color, null), PorterDuff.Mode.SRC_IN));
            canvas.drawBitmap(bitmapDecodeResource, 0.0f, 0.0f, paint);
        }
        canvas.drawBitmap(bitmapDecodeResource, 0.0f, 0.0f, paint);
        return bitmapCreateBitmap;
    }

    public static TypedArray x0(Resources resources, Resources.Theme theme, AttributeSet attributeSet, int[] iArr) {
        return theme == null ? resources.obtainAttributes(attributeSet, iArr) : theme.obtainStyledAttributes(attributeSet, iArr, 0, 0);
    }

    public static Constructor y(String str, Class... clsArr) {
        try {
            return Class.forName(str).getDeclaredConstructor(clsArr);
        } catch (ClassNotFoundException | NoSuchMethodException e3) {
            Log.e("SeslBaseReflector", "failed to get reflection - " + e3);
            return null;
        }
    }

    public static q0.e y0(XmlResourceParser xmlResourceParser, Resources resources) throws XmlPullParserException, IOException {
        int next;
        do {
            next = xmlResourceParser.next();
            if (next == 2) {
                break;
            }
        } while (next != 1);
        if (next != 2) {
            throw new XmlPullParserException("No start tag found");
        }
        xmlResourceParser.require(2, null, "font-family");
        if (xmlResourceParser.getName().equals("font-family")) {
            TypedArray typedArrayObtainAttributes = resources.obtainAttributes(Xml.asAttributeSet(xmlResourceParser), l0.a.f16637b);
            String string = typedArrayObtainAttributes.getString(0);
            String string2 = typedArrayObtainAttributes.getString(4);
            String string3 = typedArrayObtainAttributes.getString(5);
            int resourceId = typedArrayObtainAttributes.getResourceId(1, 0);
            int integer = typedArrayObtainAttributes.getInteger(2, 1);
            int integer2 = typedArrayObtainAttributes.getInteger(3, 500);
            String string4 = typedArrayObtainAttributes.getString(6);
            typedArrayObtainAttributes.recycle();
            if (string != null && string2 != null && string3 != null) {
                while (xmlResourceParser.next() != 3) {
                    Q0(xmlResourceParser);
                }
                return new q0.h(new v0.c(string, string2, string3, z0(resourceId, resources)), integer, integer2, string4);
            }
            ArrayList arrayList = new ArrayList();
            while (xmlResourceParser.next() != 3) {
                if (xmlResourceParser.getEventType() == 2) {
                    if (xmlResourceParser.getName().equals("font")) {
                        TypedArray typedArrayObtainAttributes2 = resources.obtainAttributes(Xml.asAttributeSet(xmlResourceParser), l0.a.f16638c);
                        int i6 = typedArrayObtainAttributes2.getInt(typedArrayObtainAttributes2.hasValue(8) ? 8 : 1, HttpStatusCodes.STATUS_CODE_BAD_REQUEST);
                        boolean z2 = 1 == typedArrayObtainAttributes2.getInt(typedArrayObtainAttributes2.hasValue(6) ? 6 : 2, 0);
                        int i10 = typedArrayObtainAttributes2.hasValue(9) ? 9 : 3;
                        String string5 = typedArrayObtainAttributes2.getString(typedArrayObtainAttributes2.hasValue(7) ? 7 : 4);
                        int i11 = typedArrayObtainAttributes2.getInt(i10, 0);
                        int i12 = typedArrayObtainAttributes2.hasValue(5) ? 5 : 0;
                        int resourceId2 = typedArrayObtainAttributes2.getResourceId(i12, 0);
                        String string6 = typedArrayObtainAttributes2.getString(i12);
                        typedArrayObtainAttributes2.recycle();
                        while (xmlResourceParser.next() != 3) {
                            Q0(xmlResourceParser);
                        }
                        arrayList.add(new q0.g(i6, i11, resourceId2, string6, string5, z2));
                    } else {
                        Q0(xmlResourceParser);
                    }
                }
            }
            if (!arrayList.isEmpty()) {
                return new q0.f((q0.g[]) arrayList.toArray(new q0.g[0]));
            }
        } else {
            Q0(xmlResourceParser);
        }
        return null;
    }

    public static AlertDialog z(Context context, o oVar) {
        StringBuilder sb2 = new StringBuilder();
        if (!xj.a.f25724j || xj.a.f25729o) {
            sb2.append(context.getString(R.string.settings_data_trans_dialog_msg));
        } else {
            sb2.append(context.getString(R.string.settings_data_trans_dialog_msg_for_tablet));
        }
        AlertDialog.Builder message = new AlertDialog.Builder(context).setMessage(sb2.toString());
        message.setPositiveButton(context.getString(R.string.transfer), new hk.m(oVar, 0));
        message.setNegativeButton(android.R.string.cancel, new hk.m(oVar, 1));
        message.setOnDismissListener(new hk.n(oVar, 0));
        return message.create();
    }

    public static List z0(int i6, Resources resources) {
        if (i6 == 0) {
            return Collections.emptyList();
        }
        TypedArray typedArrayObtainTypedArray = resources.obtainTypedArray(i6);
        try {
            if (typedArrayObtainTypedArray.length() == 0) {
                return Collections.emptyList();
            }
            ArrayList arrayList = new ArrayList();
            if (q0.d.a(typedArrayObtainTypedArray, 0) == 1) {
                for (int i10 = 0; i10 < typedArrayObtainTypedArray.length(); i10++) {
                    int resourceId = typedArrayObtainTypedArray.getResourceId(i10, 0);
                    if (resourceId != 0) {
                        String[] stringArray = resources.getStringArray(resourceId);
                        ArrayList arrayList2 = new ArrayList();
                        for (String str : stringArray) {
                            arrayList2.add(Base64.decode(str, 0));
                        }
                        arrayList.add(arrayList2);
                    }
                }
            } else {
                String[] stringArray2 = resources.getStringArray(i6);
                ArrayList arrayList3 = new ArrayList();
                for (String str2 : stringArray2) {
                    arrayList3.add(Base64.decode(str2, 0));
                }
                arrayList.add(arrayList3);
            }
            return arrayList;
        } finally {
            typedArrayObtainTypedArray.recycle();
        }
    }
}
