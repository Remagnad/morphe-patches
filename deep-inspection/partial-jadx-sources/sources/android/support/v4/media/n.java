package android.support.v4.media;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Binder;
import android.os.Bundle;
import android.os.Handler;
import android.os.IBinder;
import android.os.Message;
import android.os.Messenger;
import android.os.RemoteException;
import android.text.TextUtils;
import android.text.method.KeyListener;
import android.text.method.NumberKeyListener;
import android.util.ArrayMap;
import android.util.AttributeSet;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import android.webkit.MimeTypeMap;
import android.widget.EditText;
import android.widget.LinearLayout;
import androidx.appcompat.widget.b3;
import androidx.cardview.widget.CardView;
import androidx.recyclerview.widget.c3;
import androidx.recyclerview.widget.f3;
import androidx.recyclerview.widget.g3;
import androidx.recyclerview.widget.v1;
import androidx.recyclerview.widget.x1;
import androidx.viewpager.widget.ViewPager;
import com.google.android.material.bottomsheet.BottomSheetBehavior;
import com.google.gson.internal.v;
import com.samsung.android.service.EngineeringMode.EngineeringModeManager;
import f.u0;
import f.w0;
import java.io.EOFException;
import java.io.IOException;
import java.io.InputStream;
import java.lang.ref.WeakReference;
import java.net.HttpURLConnection;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.LinkedList;
import java.util.List;
import java.util.concurrent.atomic.AtomicReference;
import org.json.JSONObject;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;
import org.xmlpull.v1.XmlPullParserFactory;
import y0.p1;
import y0.w1;
import y0.x;
import y0.y0;
import y0.y1;

/* JADX INFO: loaded from: classes.dex */
public final class n implements u0.c, x, m6.h, o7.a, com.google.gson.internal.m {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static n f585j;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f586e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f587h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Object f588i;

    public /* synthetic */ n(int i6, e eVar) {
        this.f586e = i6;
    }

    /* JADX WARN: Code duplicated, block: B:19:0x003a A[Catch: IOException -> 0x007d, TryCatch #1 {IOException -> 0x007d, blocks: (B:2:0x0000, B:3:0x000a, B:5:0x000d, B:7:0x001e, B:9:0x0026, B:21:0x0046, B:19:0x003a, B:20:0x003d, B:23:0x004b, B:24:0x004e, B:25:0x0056, B:26:0x005c, B:28:0x0065, B:29:0x006a, B:30:0x006b), top: B:37:0x0000, inners: #0 }] */
    public static n m(String... strArr) {
        String str;
        try {
            xn.i[] iVarArr = new xn.i[strArr.length];
            xn.f fVar = new xn.f();
            for (int i6 = 0; i6 < strArr.length; i6++) {
                String str2 = strArr[i6];
                String[] strArr2 = l4.b.f16711k;
                fVar.k0(34);
                int length = str2.length();
                int i10 = 0;
                for (int i11 = 0; i11 < length; i11++) {
                    char cCharAt = str2.charAt(i11);
                    if (cCharAt < 128) {
                        str = strArr2[cCharAt];
                        if (str != null) {
                            if (i10 < i11) {
                                fVar.o0(i10, i11, str2);
                            }
                            fVar.o0(0, str.length(), str);
                            i10 = i11 + 1;
                        }
                    } else {
                        if (cCharAt == 8232) {
                            str = "\\u2028";
                        } else if (cCharAt == 8233) {
                            str = "\\u2029";
                        }
                        if (i10 < i11) {
                            fVar.o0(i10, i11, str2);
                        }
                        fVar.o0(0, str.length(), str);
                        i10 = i11 + 1;
                    }
                }
                if (i10 < length) {
                    fVar.o0(i10, length, str2);
                }
                fVar.k0(34);
                fVar.G();
                try {
                    iVarArr[i6] = new xn.i(fVar.c0(fVar.f25770h));
                } catch (EOFException e3) {
                    throw new AssertionError(e3);
                }
            }
            return new n(16, (String[]) strArr.clone(), xn.n.t(iVarArr));
        } catch (IOException e10) {
            throw new AssertionError(e10);
        }
    }

    public static String u(String str, boolean z2) {
        if (!"VisibleUsingXml".equals(str) && !"Visible".equals(str) && !"Invisible".equals(str)) {
            throw new IllegalStateException(e.q("Illegal visibility state: ", str));
        }
        if (z2 && "Invisible".equals(str)) {
            return "Invisible_to_Visible";
        }
        if (z2) {
            return str;
        }
        if ("VisibleUsingXml".equals(str)) {
            return "VisibleUsingXml_to_Invisible";
        }
        return "Visible".equals(str) ? "Visible_to_Invisible" : str;
    }

    public final void a() {
        Object obj = this.f587h;
        if (((int[]) obj) != null) {
            Arrays.fill((int[]) obj, -1);
        }
        this.f588i = null;
    }

    public final void b(int i6) {
        Object obj = this.f587h;
        if (((int[]) obj) == null) {
            int[] iArr = new int[Math.max(i6, 10) + 1];
            this.f587h = iArr;
            Arrays.fill(iArr, -1);
        } else if (i6 >= ((int[]) obj).length) {
            int[] iArr2 = (int[]) obj;
            int length = ((int[]) obj).length;
            while (length <= i6) {
                length *= 2;
            }
            int[] iArr3 = new int[length];
            this.f587h = iArr3;
            System.arraycopy(iArr2, 0, iArr3, 0, iArr2.length);
            Object obj2 = this.f587h;
            Arrays.fill((int[]) obj2, iArr2.length, ((int[]) obj2).length, -1);
        }
    }

    public final View c(int i6, int i10, int i11, int i12) {
        int iJ;
        View viewZ;
        v1 v1Var = (v1) ((g3) this.f587h);
        int i13 = v1Var.f3484a;
        x1 x1Var = v1Var.f3485b;
        switch (i13) {
            case 0:
                iJ = x1Var.H();
                break;
            default:
                iJ = x1Var.J();
                break;
        }
        int iC = ((v1) ((g3) this.f587h)).c();
        int i14 = i10 > i6 ? 1 : -1;
        View view = null;
        while (i6 != i10) {
            v1 v1Var2 = (v1) ((g3) this.f587h);
            int i15 = v1Var2.f3484a;
            x1 x1Var2 = v1Var2.f3485b;
            switch (i15) {
                case 0:
                    viewZ = x1Var2.z(i6);
                    break;
                default:
                    viewZ = x1Var2.z(i6);
                    break;
            }
            int iB = ((v1) ((g3) this.f587h)).b(viewZ);
            int iA = ((v1) ((g3) this.f587h)).a(viewZ);
            Object obj = this.f588i;
            f3 f3Var = (f3) obj;
            f3Var.f3222b = iJ;
            f3Var.f3223c = iC;
            f3Var.f3224d = iB;
            f3Var.f3225e = iA;
            if (i11 != 0) {
                ((f3) obj).f3221a = i11 | 0;
                if (((f3) obj).a()) {
                    return viewZ;
                }
            }
            if (i12 != 0) {
                Object obj2 = this.f588i;
                ((f3) obj2).f3221a = i12 | 0;
                if (((f3) obj2).a()) {
                    view = viewZ;
                }
            }
            i6 += i14;
        }
        return view;
    }

    /* JADX WARN: Code duplicated, block: B:16:0x0046  */
    /* JADX WARN: Code duplicated, block: B:20:0x0051  */
    /* JADX WARN: Code duplicated, block: B:22:0x0055  */
    /* JADX WARN: Code duplicated, block: B:31:0x0085  */
    /* JADX WARN: Code duplicated, block: B:37:0x0098  */
    /* JADX WARN: Code duplicated, block: B:40:0x009c  */
    /* JADX WARN: Code duplicated, block: B:42:0x00a4  */
    /* JADX WARN: Code duplicated, block: B:43:0x00a6  */
    /* JADX WARN: Code duplicated, block: B:45:0x00ae  */
    /* JADX WARN: Code duplicated, block: B:46:0x00b0  */
    /* JADX WARN: Code duplicated, block: B:51:0x00bf  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public final Drawable d(Context context) {
        int i6;
        x9.c dVar;
        boolean z2;
        gi.k.m(context, "context");
        Uri uri = (Uri) this.f587h;
        String type = (String) this.f588i;
        gi.k.m(uri, "uri");
        String scheme = uri.getScheme();
        int i10 = 2;
        int i11 = 1;
        int i12 = 0;
        if (scheme != null) {
            switch (scheme.hashCode()) {
                case -368816979:
                    i6 = !scheme.equals("android.resource") ? 1 : 6;
                    break;
                case 3076010:
                    i6 = !scheme.equals("data") ? 1 : 8;
                    break;
                case 3143036:
                    if (!scheme.equals("file")) {
                        i6 = 1;
                    } else {
                        if (type == null) {
                            if (uri.getPath() == null && gi.k.d("file", uri.getScheme())) {
                                String fileExtensionFromUrl = MimeTypeMap.getFileExtensionFromUrl(uri.toString());
                                type = MimeTypeMap.getSingleton().getMimeTypeFromExtension(fileExtensionFromUrl);
                                if (TextUtils.isEmpty(type) && fileExtensionFromUrl.equals("apk")) {
                                    type = "application/vnd.android.package-archive";
                                }
                            } else {
                                type = context.getContentResolver().getType(uri);
                            }
                        }
                        if (type != null || type.length() == 0) {
                            z2 = true;
                        } else {
                            z2 = false;
                        }
                        if (!z2) {
                            i6 = 5;
                        } else if (dn.n.F0(type, "image/")) {
                            i6 = 2;
                        } else if (!dn.n.F0(type, "video/")) {
                            i6 = 3;
                        } else if (dn.n.h0(type, "application/vnd.android.package-archive", false) && !gi.k.d(type, "application/apk")) {
                            i6 = 5;
                        } else {
                            i6 = 4;
                        }
                    }
                    break;
                case 3213448:
                    if (!scheme.equals("http")) {
                        i6 = 1;
                    } else {
                        i6 = 7;
                    }
                    break;
                case 99617003:
                    if (!scheme.equals("https")) {
                        i6 = 1;
                    } else {
                        i6 = 7;
                    }
                    break;
                case 951530617:
                    if (!scheme.equals("content")) {
                        i6 = 1;
                    } else {
                        if (type == null) {
                            if (uri.getPath() == null) {
                                type = context.getContentResolver().getType(uri);
                            } else {
                                type = context.getContentResolver().getType(uri);
                            }
                        }
                        if (type != null) {
                            z2 = true;
                        } else {
                            z2 = true;
                        }
                        if (!z2) {
                            i6 = 5;
                        } else if (dn.n.F0(type, "image/")) {
                            i6 = 2;
                        } else if (!dn.n.F0(type, "video/")) {
                            if (dn.n.h0(type, "application/vnd.android.package-archive", false)) {
                            }
                            i6 = 4;
                        } else {
                            i6 = 3;
                        }
                    }
                    break;
                default:
                    i6 = 1;
                    break;
            }
        } else {
            i6 = 1;
        }
        int iG = b3.g(i6);
        if (iG == 2) {
            dVar = new x9.d(i10);
        } else if (iG == 3) {
            dVar = new androidx.datastore.preferences.protobuf.g(i11);
        } else if (iG != 5) {
            dVar = iG != 6 ? new x9.d(i11) : new x9.d(i12);
        } else {
            dVar = new androidx.datastore.preferences.protobuf.g(i12);
        }
        return dVar.transformer(context, (Uri) this.f587h);
    }

    @Override // com.google.gson.internal.m
    public final Object e() {
        try {
            return v.f5767a.b((Class) this.f587h);
        } catch (Exception e3) {
            throw new RuntimeException("Unable to create instance of " + ((Class) this.f587h) + ". Registering an InstanceCreator or a TypeAdapter for this type, or adding a no-args constructor may fix this problem.", e3);
        }
    }

    public final boolean equals(Object obj) {
        switch (this.f586e) {
            case 15:
                if (!(obj instanceof x0.d)) {
                    return false;
                }
                x0.d dVar = (x0.d) obj;
                Object obj2 = dVar.f25127a;
                Object obj3 = this.f587h;
                if (!(obj2 == obj3 || (obj2 != null && obj2.equals(obj3)))) {
                    return false;
                }
                Object obj4 = this.f588i;
                Object obj5 = dVar.f25128b;
                return obj5 == obj4 || (obj5 != null && obj5.equals(obj4));
            default:
                return super.equals(obj);
        }
    }

    /* JADX WARN: Code duplicated, block: B:44:0x0122  */
    @Override // y0.x
    public final y1 f(View view, y1 y1Var) {
        boolean z2;
        switch (this.f586e) {
            case 13:
                y1 y1VarG = y0.g(view, y1Var);
                if (y1VarG.f25905a.j()) {
                    return y1VarG;
                }
                Rect rect = (Rect) this.f587h;
                rect.left = y1VarG.b();
                rect.top = y1VarG.d();
                rect.right = y1VarG.c();
                rect.bottom = y1VarG.a();
                int childCount = ((ViewPager) this.f588i).getChildCount();
                for (int i6 = 0; i6 < childCount; i6++) {
                    y1 y1VarB = y0.b(((ViewPager) this.f588i).getChildAt(i6), y1VarG);
                    rect.left = Math.min(y1VarB.b(), rect.left);
                    rect.top = Math.min(y1VarB.d(), rect.top);
                    rect.right = Math.min(y1VarB.c(), rect.right);
                    rect.bottom = Math.min(y1VarB.a(), rect.bottom);
                }
                p1 p1Var = new p1(y1VarG);
                p1Var.d(r0.c.a(rect.left, rect.top, rect.right, rect.bottom));
                return p1Var.b();
            default:
                w0 w0Var = (w0) this.f587h;
                r6.p pVar = (r6.p) this.f588i;
                int i10 = pVar.f21312a;
                w0Var.getClass();
                w1 w1Var = y1Var.f25905a;
                r0.c cVarF = w1Var.f(7);
                r0.c cVarF2 = w1Var.f(32);
                BottomSheetBehavior bottomSheetBehavior = (BottomSheetBehavior) w0Var.f10120h;
                bottomSheetBehavior.f5052v = cVarF.f21082b;
                boolean zY = k9.a.Y(view);
                int paddingBottom = view.getPaddingBottom();
                int paddingLeft = view.getPaddingLeft();
                int paddingRight = view.getPaddingRight();
                boolean z3 = bottomSheetBehavior.f5044n;
                if (z3) {
                    int iA = y1Var.a();
                    bottomSheetBehavior.f5051u = iA;
                    paddingBottom = iA + pVar.f21314c;
                }
                boolean z9 = bottomSheetBehavior.f5045o;
                int i11 = pVar.f21313b;
                int i12 = cVarF.f21081a;
                if (z9) {
                    paddingLeft = (zY ? i11 : i10) + i12;
                }
                boolean z10 = bottomSheetBehavior.f5046p;
                int i13 = cVarF.f21083c;
                if (z10) {
                    if (!zY) {
                        i10 = i11;
                    }
                    paddingRight = i10 + i13;
                }
                ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) view.getLayoutParams();
                boolean z11 = true;
                if (!bottomSheetBehavior.f5048r || marginLayoutParams.leftMargin == i12) {
                    z2 = false;
                } else {
                    marginLayoutParams.leftMargin = i12;
                    z2 = true;
                }
                if (bottomSheetBehavior.f5049s && marginLayoutParams.rightMargin != i13) {
                    marginLayoutParams.rightMargin = i13;
                    z2 = true;
                }
                if (bottomSheetBehavior.f5050t) {
                    int i14 = marginLayoutParams.topMargin;
                    int i15 = cVarF.f21082b;
                    if (i14 != i15) {
                        marginLayoutParams.topMargin = i15;
                    } else {
                        z11 = z2;
                    }
                } else {
                    z11 = z2;
                }
                if (z11) {
                    view.setLayoutParams(marginLayoutParams);
                }
                view.setPadding(paddingLeft, view.getPaddingTop(), paddingRight, paddingBottom);
                boolean z12 = w0Var.f10119e;
                if (z12) {
                    bottomSheetBehavior.f5042l = cVarF2.f21084d;
                }
                if (z3 || z12) {
                    bottomSheetBehavior.K();
                }
                return y1Var;
        }
    }

    public final InputStream g() throws IOException {
        InputStream inputStream = ((HttpURLConnection) this.f587h).getInputStream();
        gi.k.l(inputStream, "connection.inputStream");
        return inputStream;
    }

    public final KeyListener h(KeyListener keyListener) {
        return (keyListener instanceof NumberKeyListener) ^ true ? ((w6.e) ((l1.b) this.f588i).f16646c).d(keyListener) : keyListener;
    }

    public final int hashCode() {
        switch (this.f586e) {
            case 15:
                Object obj = this.f587h;
                int iHashCode = obj == null ? 0 : obj.hashCode();
                Object obj2 = this.f588i;
                return iHashCode ^ (obj2 != null ? obj2.hashCode() : 0);
            default:
                return super.hashCode();
        }
    }

    /* JADX WARN: Code duplicated, block: B:90:0x017d A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Not initialized variable reg: 3, insn: 0x017a: MOVE (r1 I:??[OBJECT, ARRAY]) = (r3 I:??[OBJECT, ARRAY]), block:B:83:0x017a */
    public final int i() throws Throwable {
        InputStream inputStreamG;
        XmlPullParserException e3;
        IOException e10;
        InputStream inputStream;
        int i6 = EngineeringModeManager.ERROR_EM_SERVICE;
        InputStream inputStream2 = null;
        String text = null;
        try {
            try {
                try {
                    XmlPullParser xmlPullParserNewPullParser = XmlPullParserFactory.newInstance().newPullParser();
                    gi.k.l(xmlPullParserNewPullParser, "factory.newPullParser()");
                    inputStreamG = g();
                    try {
                        xmlPullParserNewPullParser.setInput(inputStreamG, null);
                        for (int eventType = xmlPullParserNewPullParser.getEventType(); eventType != 1; eventType = xmlPullParserNewPullParser.next()) {
                            if (eventType == 2) {
                                String name = xmlPullParserNewPullParser.getName();
                                if (name != null) {
                                    switch (name.hashCode()) {
                                        case -1819568604:
                                            if (!name.equals("resultMsg")) {
                                                Log.d((String) this.f588i, "Unknown TAG");
                                            } else if (xmlPullParserNewPullParser.next() == 4) {
                                                Log.i((String) this.f588i, "resultMsg: " + xmlPullParserNewPullParser.getText());
                                            }
                                            break;
                                        case -572353622:
                                            if (!name.equals("resultCode")) {
                                                Log.d((String) this.f588i, "Unknown TAG");
                                            } else if (xmlPullParserNewPullParser.next() == 4) {
                                                text = xmlPullParserNewPullParser.getText();
                                                Log.i((String) this.f588i, "resultCode: " + text);
                                            }
                                            break;
                                        case 93028124:
                                            if (!name.equals("appId")) {
                                                Log.d((String) this.f588i, "Unknown TAG");
                                            } else if (xmlPullParserNewPullParser.next() == 4) {
                                                Log.i((String) this.f588i, "appId: " + xmlPullParserNewPullParser.getText());
                                            }
                                            break;
                                        case 688591589:
                                            if (!name.equals("versionCode")) {
                                                Log.d((String) this.f588i, "Unknown TAG");
                                            } else if (xmlPullParserNewPullParser.next() == 4) {
                                                Log.i((String) this.f588i, "versionCode: " + xmlPullParserNewPullParser.getText());
                                            }
                                            break;
                                        case 688906115:
                                            if (!name.equals("versionName")) {
                                                Log.d((String) this.f588i, "Unknown TAG");
                                            } else if (xmlPullParserNewPullParser.next() == 4) {
                                                Log.i((String) this.f588i, "versionName: " + xmlPullParserNewPullParser.getText());
                                            }
                                            break;
                                        default:
                                            Log.d((String) this.f588i, "Unknown TAG");
                                            break;
                                    }
                                } else {
                                    Log.d((String) this.f588i, "Unknown TAG");
                                }
                            }
                        }
                        int i10 = text != null ? Integer.parseInt(text) : -1;
                        if (i10 == 0 || i10 == 1 || i10 == 2 || i10 == 1000) {
                            i6 = i10;
                        }
                        inputStreamG.close();
                    } catch (IOException e11) {
                        e10 = e11;
                        Log.e((String) this.f588i, e10.toString());
                        if (inputStreamG != null) {
                            inputStreamG.close();
                        }
                        return i6;
                    } catch (XmlPullParserException e12) {
                        e3 = e12;
                        Log.e((String) this.f588i, e3.toString());
                        if (inputStreamG != null) {
                            inputStreamG.close();
                        }
                        return i6;
                    }
                } catch (Throwable th2) {
                    th = th2;
                    inputStream2 = inputStream;
                    if (inputStream2 != null) {
                        try {
                            inputStream2.close();
                        } catch (IOException e13) {
                            Log.e((String) this.f588i, e13.toString());
                        }
                    }
                    throw th;
                }
            } catch (IOException e14) {
                inputStreamG = null;
                e10 = e14;
            } catch (XmlPullParserException e15) {
                inputStreamG = null;
                e3 = e15;
            } catch (Throwable th3) {
                th = th3;
                if (inputStream2 != null) {
                    inputStream2.close();
                }
                throw th;
            }
        } catch (IOException e16) {
            Log.e((String) this.f588i, e16.toString());
        }
        return i6;
    }

    /* JADX WARN: Code duplicated, block: B:31:0x0071  */
    public final int j(int i6) {
        int i10;
        int[] iArr = (int[]) this.f587h;
        if (iArr == null || i6 >= iArr.length) {
            return -1;
        }
        Object obj = this.f588i;
        if (((List) obj) == null) {
            i10 = -1;
        } else {
            List list = (List) obj;
            c3 c3Var = null;
            if (list != null) {
                for (int size = list.size() - 1; size >= 0; size--) {
                    c3 c3Var2 = (c3) ((List) this.f588i).get(size);
                    if (c3Var2.f3158e == i6) {
                        c3Var = c3Var2;
                        break;
                    }
                }
            }
            if (c3Var != null) {
                ((List) this.f588i).remove(c3Var);
            }
            int size2 = ((List) this.f588i).size();
            int i11 = 0;
            while (true) {
                if (i11 >= size2) {
                    i11 = -1;
                    break;
                }
                if (((c3) ((List) this.f588i).get(i11)).f3158e >= i6) {
                    break;
                }
                i11++;
            }
            if (i11 != -1) {
                c3 c3Var3 = (c3) ((List) this.f588i).get(i11);
                ((List) this.f588i).remove(i11);
                i10 = c3Var3.f3158e;
            } else {
                i10 = -1;
            }
        }
        if (i10 == -1) {
            int[] iArr2 = (int[]) this.f587h;
            Arrays.fill(iArr2, i6, iArr2.length, -1);
            return ((int[]) this.f587h).length;
        }
        int iMin = Math.min(i10 + 1, ((int[]) this.f587h).length);
        Arrays.fill((int[]) this.f587h, i6, iMin, -1);
        return iMin;
    }

    public final boolean k(View view) {
        int iJ;
        f3 f3Var = (f3) this.f588i;
        v1 v1Var = (v1) ((g3) this.f587h);
        int i6 = v1Var.f3484a;
        x1 x1Var = v1Var.f3485b;
        switch (i6) {
            case 0:
                iJ = x1Var.H();
                break;
            default:
                iJ = x1Var.J();
                break;
        }
        int iC = ((v1) ((g3) this.f587h)).c();
        int iB = ((v1) ((g3) this.f587h)).b(view);
        int iA = ((v1) ((g3) this.f587h)).a(view);
        f3Var.f3222b = iJ;
        f3Var.f3223c = iC;
        f3Var.f3224d = iB;
        f3Var.f3225e = iA;
        Object obj = this.f588i;
        ((f3) obj).f3221a = 24579 | 0;
        return ((f3) obj).a();
    }

    public final void l(AttributeSet attributeSet, int i6) {
        TypedArray typedArrayObtainStyledAttributes = ((EditText) this.f587h).getContext().obtainStyledAttributes(attributeSet, d.a.f8213i, i6, 0);
        try {
            boolean z2 = typedArrayObtainStyledAttributes.hasValue(14) ? typedArrayObtainStyledAttributes.getBoolean(14, true) : true;
            typedArrayObtainStyledAttributes.recycle();
            ((w6.e) ((l1.b) this.f588i).f16646c).n(z2);
        } catch (Throwable th2) {
            typedArrayObtainStyledAttributes.recycle();
            throw th2;
        }
    }

    public final void n(int i6, int i10) {
        int[] iArr = (int[]) this.f587h;
        if (iArr == null || i6 >= iArr.length) {
            return;
        }
        int i11 = i6 + i10;
        b(i11);
        int[] iArr2 = (int[]) this.f587h;
        System.arraycopy(iArr2, i6, iArr2, i11, (iArr2.length - i6) - i10);
        Arrays.fill((int[]) this.f587h, i6, i11, -1);
        List list = (List) this.f588i;
        if (list == null) {
            return;
        }
        for (int size = list.size() - 1; size >= 0; size--) {
            c3 c3Var = (c3) ((List) this.f588i).get(size);
            int i12 = c3Var.f3158e;
            if (i12 >= i6) {
                c3Var.f3158e = i12 + i10;
            }
        }
    }

    public final void o(int i6, int i10) {
        int[] iArr = (int[]) this.f587h;
        if (iArr == null || i6 >= iArr.length) {
            return;
        }
        int i11 = i6 + i10;
        b(i11);
        int[] iArr2 = (int[]) this.f587h;
        System.arraycopy(iArr2, i11, iArr2, i6, (iArr2.length - i6) - i10);
        int[] iArr3 = (int[]) this.f587h;
        Arrays.fill(iArr3, iArr3.length - i10, iArr3.length, -1);
        List list = (List) this.f588i;
        if (list == null) {
            return;
        }
        for (int size = list.size() - 1; size >= 0; size--) {
            c3 c3Var = (c3) ((List) this.f588i).get(size);
            int i12 = c3Var.f3158e;
            if (i12 >= i6) {
                if (i12 < i11) {
                    ((List) this.f588i).remove(size);
                } else {
                    c3Var.f3158e = i12 - i10;
                }
            }
        }
    }

    @Override // u0.c
    public final void onCancel() {
        ((r3.r) this.f587h).d();
    }

    public final InputConnection p(InputConnection inputConnection, EditorInfo editorInfo) {
        l1.b bVar = (l1.b) this.f588i;
        if (inputConnection != null) {
            return ((w6.e) bVar.f16646c).i(inputConnection, editorInfo);
        }
        bVar.getClass();
        return null;
    }

    public final void q(v0.f fVar) {
        int i6 = fVar.f24176b;
        int i10 = 1;
        if (i6 == 0) {
            ((Handler) this.f588i).post(new i(this, (u0) this.f587h, i10, fVar.f24175a));
        } else {
            ((Handler) this.f588i).post(new a.b(this, (u0) this.f587h, i6, 4));
        }
    }

    public final void r(String str, Binder binder, Messenger messenger) throws RemoteException {
        Bundle bundle = new Bundle();
        bundle.putString("data_media_item_id", str);
        n0.k.b(bundle, "data_callback_token", binder);
        s(4, bundle, messenger);
    }

    public final void s(int i6, Bundle bundle, Messenger messenger) throws RemoteException {
        Message messageObtain = Message.obtain();
        messageObtain.what = i6;
        messageObtain.arg1 = 1;
        messageObtain.setData(bundle);
        messageObtain.replyTo = messenger;
        ((Messenger) this.f587h).send(messageObtain);
    }

    public final void t(int i6, int i10, int i11, int i12) {
        ((CardView) this.f588i).f1396j.set(i6, i10, i11, i12);
        Object obj = this.f588i;
        super/*android.view.View*/.setPadding(i6 + ((CardView) obj).f1395i.left, i10 + ((CardView) obj).f1395i.top, i11 + ((CardView) obj).f1395i.right, i12 + ((CardView) obj).f1395i.bottom);
    }

    public final String toString() {
        switch (this.f586e) {
            case 15:
                return "Pair{" + this.f587h + " " + this.f588i + "}";
            default:
                return super.toString();
        }
    }

    public /* synthetic */ n(int i6, Object obj, Object obj2) {
        this.f586e = i6;
        this.f587h = obj;
        this.f588i = obj2;
    }

    public n(Context context) {
        this.f586e = 29;
        this.f588i = new ArrayMap();
        this.f587h = new WeakReference(context.getApplicationContext());
    }

    public n(Uri uri, String str) {
        this.f586e = 27;
        gi.k.m(uri, "uri");
        this.f587h = uri;
        this.f588i = str;
    }

    public /* synthetic */ n(Object obj, Object obj2, int i6) {
        this.f586e = i6;
        this.f588i = obj;
        this.f587h = obj2;
    }

    public n(l2.e eVar) {
        this.f586e = 8;
        this.f588i = eVar;
        this.f587h = new HashMap();
    }

    public n(ArrayList arrayList, JSONObject jSONObject) {
        this.f586e = 28;
        this.f587h = jSONObject == null ? new JSONObject() : jSONObject;
        this.f588i = arrayList;
    }

    public n(int i6, Object obj) {
        this.f586e = i6;
        if (i6 == 14) {
            this.f587h = new androidx.collection.c();
            this.f588i = new HashMap();
        } else if (i6 == 18) {
            this.f587h = new Rect();
            this.f588i = new Rect();
        } else if (i6 != 24) {
            this.f587h = new AtomicReference(t5.f.f22770n);
            this.f588i = new Object();
        } else {
            this.f587h = "Unknown";
            this.f588i = "Unknown";
        }
    }

    public n(EditText editText) {
        this.f586e = 1;
        this.f587h = editText;
        this.f588i = new l1.b(editText);
    }

    public n(HttpURLConnection httpURLConnection) {
        this.f586e = 17;
        this.f587h = httpURLConnection;
        this.f588i = "UpdateCheckTask";
    }

    public n(v1 v1Var) {
        this.f586e = 10;
        this.f587h = v1Var;
        this.f588i = new f3(0);
    }

    public n(ArrayList arrayList, ArrayList arrayList2) {
        this.f586e = 4;
        int size = arrayList.size();
        this.f587h = new int[size];
        this.f588i = new float[size];
        for (int i6 = 0; i6 < size; i6++) {
            ((int[]) this.f587h)[i6] = ((Integer) arrayList.get(i6)).intValue();
            ((float[]) this.f588i)[i6] = ((Float) arrayList2.get(i6)).floatValue();
        }
    }

    public n(int i6, int i10) {
        this.f586e = 4;
        this.f587h = new int[]{i6, i10};
        this.f588i = new float[]{0.0f, 1.0f};
    }

    public n(int i6, int i10, int i11) {
        this.f586e = 4;
        this.f587h = new int[]{i6, i10, i11};
        this.f588i = new float[]{0.0f, 0.5f, 1.0f};
    }

    public n(LinearLayout linearLayout) {
        this.f586e = 6;
        this.f588i = new LinkedList();
        this.f587h = linearLayout;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ n(f7.h hVar, e7.c cVar, int i6) {
        this(hVar, cVar);
        this.f586e = 23;
    }

    public n(f7.h hVar, e7.c cVar) {
        this.f586e = 23;
        this.f587h = hVar;
        this.f588i = cVar;
        if (hVar == f7.h.CONNECTED && cVar == null) {
            throw new NullPointerException("CompatService cannot be null when state is connected");
        }
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public n(f7.h hVar) {
        this(hVar, (e7.c) null);
        this.f586e = 23;
    }

    public n(CardView cardView) {
        this.f586e = 2;
        this.f588i = cardView;
    }

    public n(ViewPager viewPager) {
        this.f586e = 13;
        this.f588i = viewPager;
        this.f587h = new Rect();
    }

    public n(IBinder iBinder, Bundle bundle) {
        this.f586e = 0;
        this.f587h = new Messenger(iBinder);
        this.f588i = bundle;
    }
}
