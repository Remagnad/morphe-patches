package i4;

import android.content.Context;
import android.graphics.Point;
import android.util.Log;
import androidx.fragment.app.y;
import com.google.api.client.http.HttpMethods;
import com.honeyspace.common.log.LogTagBuildersKt;
import gi.k;
import kotlinx.coroutines.flow.FlowKt;
import lf.m;
import lf.q;
import lf.r;
import lf.z;
import q4.h0;

/* JADX INFO: loaded from: classes.dex */
public abstract /* synthetic */ class e {
    public static /* synthetic */ String A(int i6) {
        if (i6 == 1) {
            return "None";
        }
        if (i6 == 2) {
            return "Stride";
        }
        return i6 == 3 ? "SecMOCR" : "null";
    }

    public static /* synthetic */ String B(int i6) {
        if (i6 == 1) {
            return "ENTER_PROGRESS";
        }
        if (i6 == 2) {
            return "CURRENT_RANK";
        }
        return i6 == 3 ? "REMOVE_PAGE" : "null";
    }

    public static /* synthetic */ String C(int i6) {
        if (i6 == 1) {
            return "Init";
        }
        if (i6 == 2) {
            return "Normal";
        }
        if (i6 == 3) {
            return "ClassicDex";
        }
        return i6 == 4 ? "NewDex" : "null";
    }

    public static /* synthetic */ String D(int i6) {
        if (i6 == 1) {
            return "INSERT";
        }
        if (i6 == 2) {
            return "UPDATE";
        }
        return i6 == 3 ? HttpMethods.DELETE : "null";
    }

    public static final boolean a(int i6, int i10) {
        if (i6 != 0) {
            return ((1 << (i6 + (-1))) & i10) != 0;
        }
        throw null;
    }

    public static /* synthetic */ String b(int i6) {
        if (i6 == 1) {
            return "1";
        }
        if (i6 == 2) {
            return "2";
        }
        if (i6 == 3) {
            return "3";
        }
        if (i6 == 4) {
            return "4";
        }
        throw null;
    }

    public static /* synthetic */ String c(int i6) {
        if (i6 == 1) {
            return "java.version";
        }
        if (i6 == 2) {
            return "java.vendor";
        }
        if (i6 == 3) {
            return "java.vendor.url";
        }
        if (i6 == 4) {
            return "java.home";
        }
        if (i6 == 5) {
            return "java.vm.specification.version";
        }
        if (i6 == 6) {
            return "java.vm.specification.vendor";
        }
        if (i6 == 7) {
            return "java.vm.specification.name";
        }
        if (i6 == 8) {
            return "java.vm.version";
        }
        if (i6 == 9) {
            return "java.vm.vendor";
        }
        if (i6 == 10) {
            return "java.vm.name";
        }
        if (i6 == 11) {
            return "java.specification.version";
        }
        if (i6 == 12) {
            return "java.specification.vendor";
        }
        if (i6 == 13) {
            return "java.specification.name";
        }
        if (i6 == 14) {
            return "java.class.version";
        }
        if (i6 == 15) {
            return "java.class.path";
        }
        if (i6 == 16) {
            return "java.library.path";
        }
        if (i6 == 17) {
            return "java.io.tmpdir";
        }
        if (i6 == 18) {
            return "java.compiler";
        }
        if (i6 == 19) {
            return "java.ext.dirs";
        }
        if (i6 == 20) {
            return "os.name";
        }
        if (i6 == 21) {
            return "os.arch";
        }
        if (i6 == 22) {
            return "os.version";
        }
        if (i6 == 23) {
            return "file.separator";
        }
        if (i6 == 24) {
            return "path.separator";
        }
        if (i6 == 25) {
            return "line.separator";
        }
        if (i6 == 26) {
            return "user.name";
        }
        if (i6 == 27) {
            return "user.home";
        }
        if (i6 == 28) {
            return "user.dir";
        }
        throw null;
    }

    public static /* synthetic */ String d(int i6) {
        if (i6 == 1) {
            return "4";
        }
        if (i6 == 2) {
            return "3";
        }
        if (i6 == 3) {
            return "1";
        }
        if (i6 == 4) {
            return "2";
        }
        throw null;
    }

    public static int e(int i6, int i10, int i11) {
        return (Integer.hashCode(i6) + i10) * i11;
    }

    public static int f(String str, int i6, int i10) {
        return (str.hashCode() + i6) * i10;
    }

    public static y g() {
        FlowKt.noImpl();
        return new y();
    }

    public static String h(String str, long j10) {
        return str + j10;
    }

    public static String i(String str, Object obj) {
        return (str + obj).toString();
    }

    public static String j(StringBuilder sb2, long j10, char c3) {
        sb2.append(j10);
        sb2.append(c3);
        return sb2.toString();
    }

    public static String k(StringBuilder sb2, String str, char c3) {
        sb2.append(str);
        sb2.append(c3);
        return sb2.toString();
    }

    public static StringBuilder l(String str, int i6, String str2, String str3, String str4) {
        StringBuilder sb2 = new StringBuilder(str);
        sb2.append(i6);
        sb2.append(str2);
        sb2.append(str3);
        sb2.append(str4);
        return sb2;
    }

    public static StringBuilder m(String str, String str2, String str3, String str4, String str5) {
        StringBuilder sb2 = new StringBuilder(str);
        sb2.append(str2);
        sb2.append(str3);
        sb2.append(str4);
        sb2.append(str5);
        return sb2;
    }

    public static mm.j n(Context context, int i6) {
        return k.G(new h0(context, i6));
    }

    public static mm.j o(lf.h hVar, int i6) {
        return k.G(new lf.g(hVar, i6));
    }

    public static mm.j p(r rVar, int i6) {
        return k.G(new m(rVar, i6));
    }

    public static mm.j q(z zVar, int i6) {
        return k.G(new lf.y(zVar, i6));
    }

    public static /* synthetic */ void r(Object obj) {
        throw new ClassCastException();
    }

    public static void s(String str, Exception exc, s8.r rVar) {
        LogTagBuildersKt.info(rVar, str + exc);
    }

    public static void t(String str, boolean z2, String str2) {
        Log.i(str2, str + z2);
    }

    public static void u(StringBuilder sb2, int i6, String str, int i10, String str2) {
        sb2.append(i6);
        sb2.append(str);
        sb2.append(i10);
        sb2.append(str2);
    }

    public static void v(StringBuilder sb2, boolean z2, String str, boolean z3, String str2) {
        sb2.append(z2);
        sb2.append(str);
        sb2.append(z3);
        sb2.append(str2);
    }

    public static boolean w(int i6, int i10, Point point) {
        return k.d(point, new Point(i6, i10));
    }

    public static mm.j x(r rVar, int i6) {
        return k.G(new q(rVar, i6));
    }

    public static /* synthetic */ String y(int i6) {
        if (i6 == 1) {
            return "PRE_COMP";
        }
        if (i6 == 2) {
            return "SOLID";
        }
        if (i6 == 3) {
            return "IMAGE";
        }
        if (i6 == 4) {
            return "NULL";
        }
        if (i6 == 5) {
            return "SHAPE";
        }
        if (i6 == 6) {
            return "TEXT";
        }
        return i6 == 7 ? "UNKNOWN" : "null";
    }

    public static /* synthetic */ String z(int i6) {
        if (i6 == 1) {
            return "BEGIN_ARRAY";
        }
        if (i6 == 2) {
            return "END_ARRAY";
        }
        if (i6 == 3) {
            return "BEGIN_OBJECT";
        }
        if (i6 == 4) {
            return "END_OBJECT";
        }
        if (i6 == 5) {
            return "NAME";
        }
        if (i6 == 6) {
            return "STRING";
        }
        if (i6 == 7) {
            return "NUMBER";
        }
        if (i6 == 8) {
            return "BOOLEAN";
        }
        if (i6 == 9) {
            return "NULL";
        }
        return i6 == 10 ? "END_DOCUMENT" : "null";
    }
}
