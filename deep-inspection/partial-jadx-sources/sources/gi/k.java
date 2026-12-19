package gi;

import android.R;
import android.content.ContentUris;
import android.content.Context;
import android.content.pm.PackageManager;
import android.content.pm.ProviderInfo;
import android.content.pm.Signature;
import android.content.res.Resources;
import android.database.CharArrayBuffer;
import android.database.Cursor;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.Bundle;
import android.os.CancellationSignal;
import android.os.Handler;
import android.os.Looper;
import android.os.UserHandle;
import android.provider.Settings;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import androidx.appcompat.widget.b3;
import androidx.constraintlayout.widget.Guideline;
import androidx.datastore.preferences.protobuf.k1;
import androidx.fragment.app.y;
import com.google.api.client.http.HttpMethods;
import com.google.api.client.http.HttpStatusCodes;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.transition.data.AppTransitionParams;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingConstants;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingUtils;
import com.samsung.context.sdk.samsunganalytics.internal.util.Preferences;
import com.sec.android.app.launcher.bnr.SCloudBnrFront;
import com.sec.android.app.launcher.bnr.SCloudBnrMain;
import dagger.MembersInjector;
import f3.d0;
import f3.n0;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.ServiceConfigurationError;
import java.util.concurrent.Callable;
import java.util.regex.Matcher;
import jc.q1;
import jn.r;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugProbesKt;
import kotlin.jvm.internal.a0;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CancellableContinuationImpl;
import kotlinx.coroutines.GlobalScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import xn.s;
import y0.b1;
import y0.d1;

/* JADX INFO: loaded from: classes2.dex */
public abstract class k implements MembersInjector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static bk.a f12237e;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static int f12239i;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final qh.a f12238h = new qh.a();

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final int[] f12240j = {R.attr.name, R.attr.tint, R.attr.height, R.attr.width, R.attr.alpha, R.attr.autoMirrored, R.attr.tintMode, R.attr.viewportWidth, R.attr.viewportHeight};

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final int[] f12241k = {R.attr.name, R.attr.pivotX, R.attr.pivotY, R.attr.scaleX, R.attr.scaleY, R.attr.rotation, R.attr.translateX, R.attr.translateY};

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final int[] f12242l = {R.attr.name, R.attr.fillColor, R.attr.pathData, R.attr.strokeColor, R.attr.strokeWidth, R.attr.trimPathStart, R.attr.trimPathEnd, R.attr.trimPathOffset, R.attr.strokeLineCap, R.attr.strokeLineJoin, R.attr.strokeMiterLimit, R.attr.strokeAlpha, R.attr.fillAlpha, R.attr.fillType};

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final int[] f12243m = {R.attr.name, R.attr.pathData, R.attr.fillType};

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final int[] f12244n = {R.attr.drawable};

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final int[] f12245o = {R.attr.name, R.attr.animation};

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final v0.a f12246p = new v0.a(0);

    public static f.o A(Context context, v0.c cVar) throws PackageManager.NameNotFoundException {
        Cursor cursorA;
        boolean z2;
        PackageManager packageManager = context.getPackageManager();
        Resources resources = context.getResources();
        String str = (String) cVar.f24163c;
        ProviderInfo providerInfoResolveContentProvider = packageManager.resolveContentProvider(str, 0);
        if (providerInfoResolveContentProvider == null) {
            throw new PackageManager.NameNotFoundException(android.support.v4.media.e.q("No package found for authority: ", str));
        }
        String str2 = providerInfoResolveContentProvider.packageName;
        String str3 = (String) cVar.f24164d;
        if (!str2.equals(str3)) {
            throw new PackageManager.NameNotFoundException("Found content provider " + str + ", but package was not " + str3);
        }
        Signature[] signatureArr = packageManager.getPackageInfo(providerInfoResolveContentProvider.packageName, 64).signatures;
        ArrayList arrayList = new ArrayList();
        for (Signature signature : signatureArr) {
            arrayList.add(signature.toByteArray());
        }
        v0.a aVar = f12246p;
        Collections.sort(arrayList, aVar);
        List listZ0 = (List) cVar.f24167g;
        if (listZ0 == null) {
            listZ0 = k9.c.z0(cVar.f24162b, resources);
        }
        int i6 = 0;
        while (true) {
            cursorA = null;
            if (i6 >= listZ0.size()) {
                providerInfoResolveContentProvider = null;
                break;
            }
            ArrayList arrayList2 = new ArrayList((Collection) listZ0.get(i6));
            Collections.sort(arrayList2, aVar);
            if (arrayList.size() != arrayList2.size()) {
                z2 = false;
                break;
            }
            int i10 = 0;
            while (true) {
                if (i10 >= arrayList.size()) {
                    z2 = true;
                    break;
                }
                if (!Arrays.equals((byte[]) arrayList.get(i10), (byte[]) arrayList2.get(i10))) {
                    z2 = false;
                    break;
                }
                i10++;
            }
            if (z2) {
                break;
            }
            i6++;
        }
        if (providerInfoResolveContentProvider == null) {
            return new f.o(1, (v0.h[]) null);
        }
        String str4 = providerInfoResolveContentProvider.authority;
        ArrayList arrayList3 = new ArrayList();
        Uri uriBuild = new Uri.Builder().scheme("content").authority(str4).build();
        Uri uriBuild2 = new Uri.Builder().scheme("content").authority(str4).appendPath("file").build();
        try {
            cursorA = v0.b.a(context.getContentResolver(), uriBuild, new String[]{"_id", "file_id", "font_ttc_index", "font_variation_settings", "font_weight", "font_italic", "result_code"}, "query = ?", new String[]{(String) cVar.f24165e}, null, null);
            if (cursorA != null && cursorA.getCount() > 0) {
                int columnIndex = cursorA.getColumnIndex("result_code");
                arrayList3 = new ArrayList();
                int columnIndex2 = cursorA.getColumnIndex("_id");
                int columnIndex3 = cursorA.getColumnIndex("file_id");
                int columnIndex4 = cursorA.getColumnIndex("font_ttc_index");
                int columnIndex5 = cursorA.getColumnIndex("font_weight");
                int columnIndex6 = cursorA.getColumnIndex("font_italic");
                while (cursorA.moveToNext()) {
                    arrayList3.add(new v0.h(columnIndex3 == -1 ? ContentUris.withAppendedId(uriBuild, cursorA.getLong(columnIndex2)) : ContentUris.withAppendedId(uriBuild2, cursorA.getLong(columnIndex3)), columnIndex4 != -1 ? cursorA.getInt(columnIndex4) : 0, columnIndex5 != -1 ? cursorA.getInt(columnIndex5) : HttpStatusCodes.STATUS_CODE_BAD_REQUEST, columnIndex6 != -1 && cursorA.getInt(columnIndex6) == 1, columnIndex != -1 ? cursorA.getInt(columnIndex) : 0));
                }
            }
            return new f.o(0, (v0.h[]) arrayList3.toArray(new v0.h[0]));
        } finally {
            if (cursorA != null) {
                cursorA.close();
            }
        }
    }

    public static int B(String str, String str2) {
        CharArrayBuffer charArrayBufferA0 = a0(str);
        Matcher matcher = t5.f.a(str2).matcher(new String(charArrayBufferA0.data, 0, charArrayBufferA0.sizeCopied));
        if (matcher.find()) {
            return matcher.start();
        }
        return -1;
    }

    public static boolean C() {
        Method methodU = k9.c.U("com.samsung.android.rune.ViewRune", "hidden_isEdgeEffectStretchType", new Class[0]);
        Object objM0 = methodU != null ? k9.c.m0("com.samsung.android.rune.ViewRune", methodU, new Object[0]) : null;
        if (objM0 instanceof Boolean) {
            return ((Boolean) objM0).booleanValue();
        }
        return false;
    }

    public static boolean D(h0.e eVar) {
        if (TextUtils.isEmpty((String) eVar.f12593d)) {
            s.j0("Service ID has to be set");
            return false;
        }
        if (eVar.f()) {
            return true;
        }
        s.j0("You have to agree to terms and conditions");
        return false;
    }

    public static boolean E(Bundle bundle) {
        if (bundle.getString("serviceId", "").isEmpty()) {
            s.j0("Service ID has to be set");
            return false;
        }
        if (bundle.getString("serviceVersion", "").isEmpty()) {
            s.j0("No service version");
            return false;
        }
        if (bundle.getString("sdkVersion", "").isEmpty()) {
            s.j0("No SDK version");
            return false;
        }
        if (bundle.getString("sdkType", "").isEmpty()) {
            s.j0("No SDK type");
            return false;
        }
        if (bundle.getString("serviceAgreeType", "").isEmpty()) {
            s.j0("You have to agree to terms and conditions");
            return false;
        }
        String string = bundle.getString("serviceAgreeType", "");
        s.M("Agreement value: " + string);
        if (!"D".equals(string) && !"S".equals(string)) {
            s.j0("Undefined agreement: " + string);
            return false;
        }
        if (!"D".equals(string) || bundle.getString(Preferences.PREFS_KEY_DID, "").isEmpty()) {
            return true;
        }
        s.j0("You can't use setDeviceId API if you used setAgree as Diagnostic agreement");
        return false;
    }

    public static final mm.d F(um.a aVar) {
        com.honeyspace.ui.common.parser.a.u(1, "mode");
        m(aVar, "initializer");
        int iG = b3.g(1);
        if (iG == 0) {
            return new mm.j(aVar);
        }
        if (iG == 1) {
            return new mm.i(aVar);
        }
        if (iG == 2) {
            return new mm.o(aVar);
        }
        throw new y();
    }

    public static final mm.j G(um.a aVar) {
        m(aVar, "initializer");
        return new mm.j(aVar);
    }

    public static int H() {
        Method methodC = k9.c.C(UserHandle.class, "hidden_myUserId", new Class[0]);
        if (methodC != null) {
            Object objM0 = k9.c.m0(null, methodC, new Object[0]);
            if (objM0 instanceof Integer) {
                return ((Integer) objM0).intValue();
            }
        }
        return 0;
    }

    public static UserHandle I(int i6) {
        Method methodT = k9.c.T(UserHandle.class, "of", Integer.TYPE);
        if (methodT != null) {
            Object objM0 = k9.c.m0(null, methodT, Integer.valueOf(i6));
            if (objM0 instanceof UserHandle) {
                return (UserHandle) objM0;
            }
        }
        return null;
    }

    public static boolean L(String str) {
        return (str.equals(HttpMethods.GET) || str.equals(HttpMethods.HEAD)) ? false : true;
    }

    public static String M(nn.p pVar) {
        String strE = pVar.e();
        String strG = pVar.g();
        if (strG == null) {
            return strE;
        }
        return strE + '?' + strG;
    }

    public static void N(String str, RuntimeException runtimeException) {
        StackTraceElement[] stackTrace = runtimeException.getStackTrace();
        int length = stackTrace.length;
        int i6 = -1;
        for (int i10 = 0; i10 < length; i10++) {
            if (str.equals(stackTrace[i10].getClassName())) {
                i6 = i10;
            }
        }
        runtimeException.setStackTrace((StackTraceElement[]) Arrays.copyOfRange(stackTrace, i6 + 1, length));
    }

    public static void O(Context context, String str, String str2) {
        Bundle bundle = new Bundle();
        bundle.putString(SALoggingConstants.SCREEN_ID, str);
        bundle.putString(SALoggingConstants.EVENT_ID, str2);
        context.getContentResolver().call(SALoggingConstants.SA_LOGGING_CONTENT_URI, SALoggingConstants.SEND_EVENT_LOG, (String) null, bundle);
        SALoggingUtils.printSALog(context, str, str2, null, null);
    }

    public static void P(Context context, String str, String str2, long j10) {
        Bundle bundle = new Bundle();
        bundle.putString(SALoggingConstants.SCREEN_ID, str);
        bundle.putString(SALoggingConstants.EVENT_ID, str2);
        bundle.putLong("value", j10);
        context.getContentResolver().call(SALoggingConstants.SA_LOGGING_CONTENT_URI, SALoggingConstants.SEND_EVENT_LOG_VALUE, (String) null, bundle);
        SALoggingUtils.printSALog(context, str, str2, null, Long.valueOf(j10));
    }

    public static void Q(Context context, String str, String str2, String str3) {
        Bundle bundle = new Bundle();
        bundle.putString(SALoggingConstants.SCREEN_ID, str);
        bundle.putString(SALoggingConstants.EVENT_ID, str2);
        bundle.putString("detail", str3);
        context.getContentResolver().call(SALoggingConstants.SA_LOGGING_CONTENT_URI, SALoggingConstants.SEND_EVENT_LOG_DETAIL, (String) null, bundle);
        SALoggingUtils.printSALog(context, str, str2, str3, null);
    }

    public static void R(Context context, String str) {
        Bundle bundle = new Bundle();
        bundle.putString(SALoggingConstants.SCREEN_ID, str);
        context.getContentResolver().call(SALoggingConstants.SA_LOGGING_CONTENT_URI, SALoggingConstants.SEND_SCREEN_LOG, (String) null, bundle);
        SALoggingUtils.printSALog(context, str, null, null, null);
    }

    public static final void S(Guideline guideline, float f10) {
        m(guideline, "guideline");
        ViewGroup.LayoutParams layoutParams = guideline.getLayoutParams();
        k(layoutParams, "null cannot be cast to non-null type androidx.constraintlayout.widget.ConstraintLayout.LayoutParams");
        androidx.constraintlayout.widget.d dVar = (androidx.constraintlayout.widget.d) layoutParams;
        dVar.f1484c = f10;
        guideline.setLayoutParams(dVar);
    }

    public static final void T(View view, float f10) {
        m(view, "view");
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        k(layoutParams, "null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams");
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
        marginLayoutParams.topMargin = (int) f10;
        view.setLayoutParams(marginLayoutParams);
    }

    public static String U(Object obj, String str) {
        return str + obj;
    }

    public static boolean V() {
        Method methodU = k9.c.U("com.samsung.android.rune.ViewRune", "hidden_supportFoldableDualDisplay", new Class[0]);
        Object objM0 = methodU != null ? k9.c.m0("com.samsung.android.rune.ViewRune", methodU, new Object[0]) : null;
        if (objM0 instanceof Boolean) {
            return ((Boolean) objM0).booleanValue();
        }
        return false;
    }

    public static boolean W() {
        Method methodU = k9.c.U("com.samsung.android.rune.ViewRune", "hidden_supportFoldableNoSubDisplay", new Class[0]);
        Object objM0 = methodU != null ? k9.c.m0("com.samsung.android.rune.ViewRune", methodU, new Object[0]) : null;
        if (objM0 instanceof Boolean) {
            return ((Boolean) objM0).booleanValue();
        }
        return false;
    }

    public static void X() {
        mm.b bVar = new mm.b();
        N(k.class.getName(), bVar);
        throw bVar;
    }

    public static void Y() {
        throw new UnsupportedOperationException("This function has a reified type parameter and thus can only be inlined at compilation time, not called directly.");
    }

    public static void Z(String str) {
        k1 k1Var = new k1(android.support.v4.media.e.r("lateinit property ", str, " has not been initialized"));
        N(k.class.getName(), k1Var);
        throw k1Var;
    }

    public static final void a(in.d dVar) {
        m(dVar, "$this$asJsonEncoder");
        if (((ln.m) (!(dVar instanceof ln.m) ? null : dVar)) != null) {
            return;
        }
        throw new IllegalStateException("This serializer can be used only with Json format.Expected Encoder to be JsonEncoder, got " + a0.a(dVar.getClass()));
    }

    public static CharArrayBuffer a0(String str) {
        CharArrayBuffer charArrayBuffer = new CharArrayBuffer(128);
        char[] cArr = charArrayBuffer.data;
        if (cArr == null || cArr.length < str.length()) {
            charArrayBuffer.data = str.toCharArray();
        } else {
            str.getChars(0, str.length(), cArr, 0);
        }
        charArrayBuffer.sizeCopied = str.length();
        return charArrayBuffer;
    }

    public static final void b(StringBuilder sb2, Object obj, um.c cVar) {
        if (cVar != null) {
            sb2.append((CharSequence) cVar.invoke(obj));
            return;
        }
        if (obj == null ? true : obj instanceof CharSequence) {
            sb2.append((CharSequence) obj);
        } else if (obj instanceof Character) {
            sb2.append(((Character) obj).charValue());
        } else {
            sb2.append((CharSequence) String.valueOf(obj));
        }
    }

    public static final String b0(String str) {
        Comparable comparable;
        String str2;
        m(str, "<this>");
        List listH0 = cn.m.H0(cn.m.E0(dn.n.u0(str, new String[]{"\r\n", ParserConstants.NEW_LINE, "\r"}, false, 0), new q1(21, str)));
        ArrayList<String> arrayList = new ArrayList();
        for (Object obj : listH0) {
            if (true ^ dn.n.s0((String) obj)) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = new ArrayList(cn.n.u0(arrayList, 10));
        for (String str3 : arrayList) {
            int length = str3.length();
            int length2 = 0;
            while (true) {
                if (length2 >= length) {
                    length2 = -1;
                    break;
                }
                if (!tm.a.Z(str3.charAt(length2))) {
                    break;
                }
                length2++;
            }
            if (length2 == -1) {
                length2 = str3.length();
            }
            arrayList2.add(Integer.valueOf(length2));
        }
        Iterator it = arrayList2.iterator();
        if (it.hasNext()) {
            comparable = (Comparable) it.next();
            while (it.hasNext()) {
                Comparable comparable2 = (Comparable) it.next();
                if (comparable.compareTo(comparable2) > 0) {
                    comparable = comparable2;
                }
            }
        } else {
            comparable = null;
        }
        Integer num = (Integer) comparable;
        int iIntValue = num != null ? num.intValue() : 0;
        int size = (listH0.size() * 0) + str.length();
        dn.i iVar = dn.i.f9116h;
        int iF = uh.a.F(listH0);
        ArrayList arrayList3 = new ArrayList();
        int i6 = 0;
        for (Object obj2 : listH0) {
            int i10 = i6 + 1;
            if (i6 < 0) {
                uh.a.k0();
                throw null;
            }
            String str4 = (String) obj2;
            if ((i6 == 0 || i6 == iF) && dn.n.s0(str4)) {
                str2 = null;
            } else {
                m(str4, "<this>");
                if (!(iIntValue >= 0)) {
                    throw new IllegalArgumentException(b3.d("Requested character count ", iIntValue, " is less than zero.").toString());
                }
                int length3 = str4.length();
                if (iIntValue <= length3) {
                    length3 = iIntValue;
                }
                String strSubstring = str4.substring(length3);
                l(strSubstring, "this as java.lang.String).substring(startIndex)");
                str2 = (String) iVar.invoke(strSubstring);
            }
            if (str2 != null) {
                arrayList3.add(str2);
            }
            i6 = i10;
        }
        StringBuilder sb2 = new StringBuilder(size);
        nm.m.L0(arrayList3, sb2, ParserConstants.NEW_LINE, "", "", -1, "...", null);
        String string = sb2.toString();
        l(string, "mapIndexedNotNull { inde…\"\\n\")\n        .toString()");
        return string;
    }

    public static boolean c(Float f10, float f11) {
        return f10 != null && f10.floatValue() == f11;
    }

    public static void c0(FileInputStream fileInputStream, long j10, FileOutputStream fileOutputStream, n0.f fVar) {
        try {
            ch.c.a("FileTool", "writeToFile - start Write with stream : " + fileOutputStream);
            byte[] bArr = new byte[AppTransitionParams.TransitionParams.FLAG_WIDGET_BACKGROUND];
            long j11 = 0;
            while (true) {
                int i6 = fileInputStream.read(bArr);
                if (i6 <= 0) {
                    try {
                        return;
                    } catch (IOException e3) {
                        return;
                    }
                }
                j11 += (long) i6;
                int i10 = fVar.f17988e;
                Object obj = fVar.f17989h;
                switch (i10) {
                    case 20:
                        ((ih.a) obj).a(j11, j10);
                        break;
                    case 21:
                        SCloudBnrFront sCloudBnrFront = (SCloudBnrFront) obj;
                        m(sCloudBnrFront, "this$0");
                        sCloudBnrFront.getListener().a(j11, j10);
                        break;
                    default:
                        SCloudBnrMain sCloudBnrMain = (SCloudBnrMain) obj;
                        m(sCloudBnrMain, "this$0");
                        sCloudBnrMain.getListener().a(j11, j10);
                        break;
                }
                fileOutputStream.write(bArr, 0, i6);
            }
        } finally {
            try {
                fileInputStream.close();
                fileOutputStream.close();
            } catch (IOException e10) {
                e10.printStackTrace();
            }
        }
    }

    public static boolean d(Object obj, Object obj2) {
        if (obj == null) {
            return obj2 == null;
        }
        return obj.equals(obj2);
    }

    public static void d0(FileInputStream fileInputStream, long j10, String str, n0.f fVar) throws IOException {
        ch.c.a("FileTool", "writeToFile - start Write with stream : " + str);
        String[] strArrSplit = str.split("/");
        String strSubstring = str.substring(0, str.length() - strArrSplit[strArrSplit.length + (-1)].length());
        File file = new File(strSubstring);
        if (!file.exists()) {
            ch.c.c("FileTool", "Creating folder : " + strSubstring);
            if (!file.mkdirs()) {
                ch.c.c("FileTool", "ORSMetaResponse.fromBinaryFile(): Can not create directory. ");
                throw new IOException();
            }
        }
        c0(fileInputStream, j10, new FileOutputStream(str, false), fVar);
    }

    public static final kn.h e(in.c cVar) {
        m(cVar, "$this$asJsonDecoder");
        kn.h hVar = (kn.h) (!(cVar instanceof kn.h) ? null : cVar);
        if (hVar != null) {
            return hVar;
        }
        throw new IllegalStateException("This serializer can be used only with Json format.Expected Decoder to be JsonDecoder, got " + a0.a(cVar.getClass()));
    }

    public static final void f(View view) {
        m(view, "<this>");
        for (View view2 : new b1(4, new d1(view, null))) {
            e1.a aVar = (e1.a) view2.getTag(com.sec.android.app.launcher.R.id.pooling_container_listener_holder_tag);
            if (aVar == null) {
                aVar = new e1.a();
                view2.setTag(com.sec.android.app.launcher.R.id.pooling_container_listener_holder_tag, aVar);
            }
            ArrayList arrayList = aVar.f9181a;
            int iF = uh.a.F(arrayList);
            if (-1 < iF) {
                android.support.v4.media.e.w(arrayList.get(iF));
                throw null;
            }
        }
    }

    public static void i(Object obj, String str) {
        if (obj != null) {
            return;
        }
        IllegalStateException illegalStateException = new IllegalStateException(str.concat(" must not be null"));
        N(k.class.getName(), illegalStateException);
        throw illegalStateException;
    }

    public static void j(Object obj) {
        if (obj != null) {
            return;
        }
        NullPointerException nullPointerException = new NullPointerException();
        N(k.class.getName(), nullPointerException);
        throw nullPointerException;
    }

    public static void k(Object obj, String str) {
        if (obj != null) {
            return;
        }
        NullPointerException nullPointerException = new NullPointerException(str);
        N(k.class.getName(), nullPointerException);
        throw nullPointerException;
    }

    public static void l(Object obj, String str) {
        if (obj != null) {
            return;
        }
        NullPointerException nullPointerException = new NullPointerException(str.concat(" must not be null"));
        N(k.class.getName(), nullPointerException);
        throw nullPointerException;
    }

    public static void m(Object obj, String str) {
        if (obj != null) {
            return;
        }
        NullPointerException nullPointerException = new NullPointerException(u(str));
        N(k.class.getName(), nullPointerException);
        throw nullPointerException;
    }

    public static void n(Object obj, String str) {
        if (obj != null) {
            return;
        }
        IllegalArgumentException illegalArgumentException = new IllegalArgumentException(u(str));
        N(k.class.getName(), illegalArgumentException);
        throw illegalArgumentException;
    }

    public static int o(int i6, int i10) {
        if (i6 < i10) {
            return -1;
        }
        return i6 == i10 ? 0 : 1;
    }

    public static final com.honeyspace.ui.common.widget.c p(um.c... cVarArr) {
        if (cVarArr.length > 0) {
            return new com.honeyspace.ui.common.widget.c(5, cVarArr);
        }
        throw new IllegalArgumentException("Failed requirement.".toString());
    }

    public static final int q(Comparable comparable, Comparable comparable2) {
        if (comparable == comparable2) {
            return 0;
        }
        if (comparable == null) {
            return -1;
        }
        if (comparable2 == null) {
            return 1;
        }
        return comparable.compareTo(comparable2);
    }

    /* JADX WARN: Code duplicated, block: B:105:0x01a1  */
    /* JADX WARN: Code duplicated, block: B:159:0x018d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:161:0x0184 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:93:0x017f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:95:0x0182  */
    public static final gn.b r(bn.c cVar, gn.b... bVarArr) throws IllegalAccessException, InvocationTargetException {
        Object obj;
        Class[] clsArr;
        gn.b bVar;
        int i6;
        gn.b bVar2;
        gn.b bVar3;
        gn.b bVar4;
        Class<?> cls;
        Object obj2;
        Field field;
        Method method;
        int i10;
        boolean z2;
        m(bVarArr, "args");
        Class clsE = tm.a.E(cVar);
        if (clsE.isEnum()) {
            if (clsE.getAnnotation(gn.f.class) == null && clsE.getAnnotation(gn.d.class) == null) {
                Object[] enumConstants = clsE.getEnumConstants();
                String canonicalName = clsE.getCanonicalName();
                l(canonicalName, "canonicalName");
                if (enumConstants != null) {
                    return new r(canonicalName, (Enum[]) enumConstants);
                }
                throw new NullPointerException("null cannot be cast to non-null type kotlin.Array<out kotlin.Enum<*>>");
            }
        }
        if (clsE.isInterface()) {
            gn.f fVar = (gn.f) tm.a.E(cVar).getAnnotation(gn.f.class);
            if (fVar == null || d(a0.a(fVar.with()), a0.a(gn.e.class))) {
                return new gn.e(cVar);
            }
            return null;
        }
        gn.b[] bVarArr2 = (gn.b[]) Arrays.copyOf(bVarArr, bVarArr.length);
        try {
            Field declaredField = clsE.getDeclaredField("Companion");
            l(declaredField, "companion");
            declaredField.setAccessible(true);
            obj = declaredField.get(null);
        } catch (Throwable unused) {
            obj = null;
        }
        if (obj != null) {
            try {
                if (bVarArr2.length == 0) {
                    clsArr = new Class[0];
                } else {
                    int length = bVarArr2.length;
                    Class[] clsArr2 = new Class[length];
                    for (int i11 = 0; i11 < length; i11++) {
                        clsArr2[i11] = gn.b.class;
                    }
                    clsArr = clsArr2;
                }
                Object objInvoke = obj.getClass().getDeclaredMethod("serializer", (Class[]) Arrays.copyOf(clsArr, clsArr.length)).invoke(obj, Arrays.copyOf(bVarArr2, bVarArr2.length));
                if (!(objInvoke instanceof gn.b)) {
                    objInvoke = null;
                }
                bVar = (gn.b) objInvoke;
            } catch (NoSuchMethodException unused2) {
                bVar = null;
            } catch (InvocationTargetException e3) {
                Throwable cause = e3.getCause();
                if (cause == null) {
                    throw e3;
                }
                String message = cause.getMessage();
                if (message == null) {
                    message = e3.getMessage();
                }
                throw new InvocationTargetException(cause, message);
            }
        } else {
            bVar = null;
        }
        if (bVar != null) {
            return bVar;
        }
        Field[] declaredFields = clsE.getDeclaredFields();
        l(declaredFields, "jClass.declaredFields");
        int length2 = declaredFields.length;
        int i12 = 0;
        boolean z3 = false;
        Field field2 = null;
        while (true) {
            if (i12 >= length2) {
                if (!z3) {
                    break;
                }
                break;
            }
            Field field3 = declaredFields[i12];
            l(field3, "it");
            if (d(field3.getName(), "INSTANCE") && d(field3.getType(), clsE) && Modifier.isStatic(field3.getModifiers())) {
                if (!z3) {
                    field2 = field3;
                    z3 = true;
                }
            }
            i12++;
            field2 = null;
            break;
        }
        if (field2 != null) {
            Object obj3 = field2.get(null);
            Method[] methods = clsE.getMethods();
            l(methods, "jClass.methods");
            int length3 = methods.length;
            Method method2 = null;
            int i13 = 0;
            boolean z9 = false;
            while (true) {
                if (i13 >= length3) {
                    if (!z9) {
                        break;
                    }
                    method = method2;
                    break;
                }
                Method method3 = methods[i13];
                l(method3, "it");
                Method[] methodArr = methods;
                if (d(method3.getName(), "serializer")) {
                    Class<?>[] parameterTypes = method3.getParameterTypes();
                    i10 = length3;
                    l(parameterTypes, "it.parameterTypes");
                    if ((parameterTypes.length == 0) && d(method3.getReturnType(), gn.b.class)) {
                        z2 = true;
                    }
                    if (!z2) {
                        if (z9) {
                            method2 = method3;
                            z9 = true;
                        }
                    }
                    i13++;
                    methods = methodArr;
                    length3 = i10;
                } else {
                    i10 = length3;
                }
                z2 = false;
                if (!z2) {
                    if (z9) {
                        method2 = method3;
                        z9 = true;
                    }
                }
                i13++;
                methods = methodArr;
                length3 = i10;
                method = null;
                break;
            }
            if (method != null) {
                i6 = 0;
                Object objInvoke2 = method.invoke(obj3, new Object[0]);
                if (!(objInvoke2 instanceof gn.b)) {
                    objInvoke2 = null;
                }
                bVar2 = (gn.b) objInvoke2;
            } else {
                i6 = 0;
                bVar2 = null;
            }
        } else {
            i6 = 0;
            bVar2 = null;
        }
        if (bVar2 != null) {
            return bVar2;
        }
        try {
            Class<?>[] declaredClasses = clsE.getDeclaredClasses();
            l(declaredClasses, "jClass.declaredClasses");
            int length4 = declaredClasses.length;
            int i14 = i6;
            Class<?> cls2 = null;
            while (true) {
                if (i6 >= length4) {
                    if (i14 != 0) {
                        cls = cls2;
                        break;
                    }
                    break;
                }
                Class<?> cls3 = declaredClasses[i6];
                l(cls3, "it");
                if (d(cls3.getSimpleName(), "$serializer")) {
                    if (i14 == 0) {
                        cls2 = cls3;
                        i14 = 1;
                    }
                }
                i6++;
                cls = null;
                break;
            }
            if (cls == null || (field = cls.getField("INSTANCE")) == null) {
                bVar3 = null;
                obj2 = null;
            } else {
                bVar3 = null;
                try {
                    obj2 = field.get(null);
                } catch (NoSuchFieldException unused3) {
                    bVar4 = bVar3;
                }
            }
            if (!(obj2 instanceof gn.b)) {
                obj2 = bVar3;
            }
            bVar4 = (gn.b) obj2;
        } catch (NoSuchFieldException unused4) {
            bVar3 = null;
        }
        if (bVar4 != null) {
            return bVar4;
        }
        Class clsE2 = tm.a.E(cVar);
        if (clsE2.getAnnotation(gn.d.class) != null) {
            return new gn.e(cVar);
        }
        gn.f fVar2 = (gn.f) clsE2.getAnnotation(gn.f.class);
        return (fVar2 == null || !d(a0.a(fVar2.with()), a0.a(gn.e.class))) ? bVar3 : new gn.e(cVar);
    }

    public static final Flow s(d0 d0Var, String[] strArr, Callable callable) {
        m(d0Var, "db");
        return FlowKt.flow(new f3.h(false, d0Var, strArr, callable, null));
    }

    public static Object t(Class cls) {
        try {
            return cls.asSubclass(im.n.class).getConstructor(new Class[0]).newInstance(new Object[0]);
        } catch (Exception e3) {
            throw new ServiceConfigurationError("Provider " + cls.getName() + " could not be instantiated.", e3);
        }
    }

    public static String u(String str) {
        StackTraceElement[] stackTrace = Thread.currentThread().getStackTrace();
        String name = k.class.getName();
        int i6 = 0;
        while (!stackTrace[i6].getClassName().equals(name)) {
            i6++;
        }
        while (stackTrace[i6].getClassName().equals(name)) {
            i6++;
        }
        StackTraceElement stackTraceElement = stackTrace[i6];
        StringBuilder sbM = i4.e.m("Parameter specified as non-null is null: method ", stackTraceElement.getClassName(), ".", stackTraceElement.getMethodName(), ", parameter ");
        sbM.append(str);
        return sbM.toString();
    }

    public static final Object v(d0 d0Var, CancellationSignal cancellationSignal, Callable callable, Continuation continuation) {
        CoroutineContext coroutineContextQ;
        if (d0Var.n() && d0Var.k()) {
            return callable.call();
        }
        n0 n0Var = (n0) continuation.getContext().get(n0.f10257j);
        if (n0Var == null || (coroutineContextQ = n0Var.f10259h) == null) {
            coroutineContextQ = k9.a.Q(d0Var);
        }
        CoroutineContext coroutineContext = coroutineContextQ;
        CancellableContinuationImpl cancellableContinuationImpl = new CancellableContinuationImpl(IntrinsicsKt.intercepted(continuation), 1);
        cancellableContinuationImpl.initCancellability();
        cancellableContinuationImpl.invokeOnCancellation(new a2.c(11, cancellationSignal, BuildersKt__Builders_commonKt.launch$default(GlobalScope.INSTANCE, coroutineContext, null, new f3.j(callable, cancellableContinuationImpl, null), 2, null)));
        Object result = cancellableContinuationImpl.getResult();
        if (result != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
            return result;
        }
        DebugProbesKt.probeCoroutineSuspended(continuation);
        return result;
    }

    public static final Object w(d0 d0Var, Callable callable, Continuation continuation) {
        CoroutineContext coroutineContextS;
        if (d0Var.n() && d0Var.k()) {
            return callable.call();
        }
        n0 n0Var = (n0) continuation.getContext().get(n0.f10257j);
        if (n0Var == null || (coroutineContextS = n0Var.f10259h) == null) {
            coroutineContextS = k9.a.S(d0Var);
        }
        return BuildersKt.withContext(coroutineContextS, new f3.i(callable, null), continuation);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v11 */
    /* JADX WARN: Type inference failed for: r10v3 */
    /* JADX WARN: Type inference failed for: r10v4 */
    /* JADX WARN: Type inference failed for: r10v7, types: [java.io.FileOutputStream] */
    public static boolean x(String str, String str2) throws Throwable {
        FileOutputStream fileOutputStream;
        FileOutputStream fileOutputStream2;
        ch.c.c("FileTool", "fileCopy(), from : " + str + " , to : " + str2);
        File file = new File(str);
        if (!file.isFile()) {
            ch.c.c("FileTool", "oldFile is null or not file~!");
            return false;
        }
        File file2 = new File(str2);
        if (file2.exists()) {
            file2.delete();
        }
        if (file.renameTo(file2)) {
            if (file.exists()) {
                file.delete();
            }
            return true;
        }
        ?? r10 = 1024;
        byte[] bArr = new byte[1024];
        FileInputStream fileInputStream = null;
        FileOutputStream fileOutputStream3 = null;
        FileOutputStream fileOutputStream4 = null;
        FileOutputStream fileOutputStream5 = null;
        fileInputStream = null;
        FileInputStream fileInputStream2 = null;
        FileInputStream fileInputStream3 = null;
        try {
            try {
                FileInputStream fileInputStream4 = new FileInputStream(file);
                try {
                    FileOutputStream fileOutputStream6 = new FileOutputStream(file2);
                    while (true) {
                        try {
                            int i6 = fileInputStream4.read(bArr, 0, 1024);
                            if (i6 != -1) {
                                fileOutputStream6.write(bArr, 0, i6);
                            } else {
                                try {
                                    break;
                                } catch (IOException e3) {
                                    e3.printStackTrace();
                                }
                            }
                        } catch (FileNotFoundException e10) {
                            e = e10;
                            fileOutputStream3 = fileOutputStream6;
                            fileOutputStream2 = fileOutputStream3;
                            fileInputStream2 = fileInputStream4;
                            ch.c.b("FileTool", "fileCopy() failed", e);
                            try {
                                if (file.exists()) {
                                    file.delete();
                                }
                                if (fileInputStream2 != null) {
                                    fileInputStream2.close();
                                }
                                if (fileOutputStream2 != null) {
                                    fileOutputStream2.close();
                                }
                            } catch (IOException e11) {
                                e11.printStackTrace();
                            }
                            return false;
                        } catch (IOException e12) {
                            e = e12;
                            fileOutputStream4 = fileOutputStream6;
                            fileOutputStream = fileOutputStream4;
                            fileInputStream3 = fileInputStream4;
                            ch.c.b("FileTool", "fileCopy() failed", e);
                            try {
                                if (file.exists()) {
                                    file.delete();
                                }
                                if (fileInputStream3 != null) {
                                    fileInputStream3.close();
                                }
                                if (fileOutputStream != null) {
                                    fileOutputStream.close();
                                }
                            } catch (IOException e13) {
                                e13.printStackTrace();
                            }
                            return false;
                        } catch (Throwable th2) {
                            th = th2;
                            fileOutputStream5 = fileOutputStream6;
                            r10 = fileOutputStream5;
                            fileInputStream = fileInputStream4;
                            try {
                                if (file.exists()) {
                                    file.delete();
                                }
                                if (fileInputStream != null) {
                                    fileInputStream.close();
                                }
                                if (r10 != 0) {
                                    r10.close();
                                }
                            } catch (IOException e14) {
                                e14.printStackTrace();
                            }
                            throw th;
                        }
                    }
                    if (file.exists()) {
                        file.delete();
                    }
                    fileInputStream4.close();
                    fileOutputStream6.close();
                    return true;
                } catch (FileNotFoundException e15) {
                    e = e15;
                } catch (IOException e16) {
                    e = e16;
                } catch (Throwable th3) {
                    th = th3;
                }
            } catch (Throwable th4) {
                th = th4;
            }
        } catch (FileNotFoundException e17) {
            e = e17;
            fileOutputStream2 = null;
        } catch (IOException e18) {
            e = e18;
            fileOutputStream = null;
        } catch (Throwable th5) {
            th = th5;
            r10 = 0;
        }
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0049  */
    public static final gn.b y(jn.b bVar, in.d dVar, Object obj) {
        gn.b bVar2;
        m(bVar, "$this$findPolymorphicSerializer");
        m(dVar, "encoder");
        m(obj, "value");
        mn.a aVar = ((ln.m) dVar).f17359a;
        aVar.getClass();
        bn.c cVar = ((gn.e) bVar).f12576b;
        m(cVar, "baseClass");
        if (tm.a.F(cVar).isInstance(obj)) {
            Map map = (Map) aVar.f17984b.get(cVar);
            bVar2 = map != null ? (gn.b) map.get(a0.a(obj.getClass())) : null;
            if (!(bVar2 instanceof gn.b)) {
                bVar2 = null;
            }
        } else {
            bVar2 = null;
        }
        if (bVar2 != null) {
            return bVar2;
        }
        kotlin.jvm.internal.e eVarA = a0.a(obj.getClass());
        String strB = eVarA.b();
        if (strB == null) {
            strB = String.valueOf(eVarA);
        }
        uh.a.m0(strB, cVar);
        throw null;
    }

    public static String z() {
        Method methodC = k9.c.C(Settings.System.class, "hidden_SEM_PEN_HOVERING", new Class[0]);
        Object objM0 = methodC != null ? k9.c.m0(null, methodC, new Object[0]) : null;
        return objM0 instanceof String ? (String) objM0 : "pen_hovering";
    }

    public abstract void J(int i6);

    public abstract void K(Typeface typeface);

    public void g(int i6) {
        new Handler(Looper.getMainLooper()).post(new q0.n(i6, 0, this));
    }

    public void h(Typeface typeface) {
        new Handler(Looper.getMainLooper()).post(new f.e(3, this, typeface));
    }
}
