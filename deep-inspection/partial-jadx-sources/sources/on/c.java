package on;

import android.support.v4.media.e;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.samsung.android.sdk.cover.ScoverState;
import hb.a0;
import java.io.Closeable;
import java.io.InterruptedIOException;
import java.lang.reflect.Method;
import java.net.IDN;
import java.net.InetAddress;
import java.net.Socket;
import java.net.UnknownHostException;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.TimeZone;
import java.util.concurrent.TimeUnit;
import java.util.regex.Pattern;
import nn.b0;
import nn.o;
import nn.p;
import xn.f;
import xn.h;
import xn.i;
import xn.v;

/* JADX INFO: loaded from: classes2.dex */
public abstract class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final byte[] f19545a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String[] f19546b = new String[0];

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final b0 f19547c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final i f19548d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final i f19549e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final i f19550f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final i f19551g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final i f19552h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final Charset f19553i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final Charset f19554j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final Charset f19555k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final Charset f19556l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final Charset f19557m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final TimeZone f19558n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final a0 f19559o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final Method f19560p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final Pattern f19561q;

    static {
        Method declaredMethod;
        byte[] bArr = new byte[0];
        f19545a = bArr;
        f fVar = new f();
        fVar.j0(bArr, 0, 0);
        long j10 = 0;
        f19547c = new b0(j10, fVar);
        if ((j10 | j10) < 0 || j10 > j10 || j10 - j10 < j10) {
            throw new ArrayIndexOutOfBoundsException();
        }
        f19548d = i.b("efbbbf");
        f19549e = i.b("feff");
        f19550f = i.b("fffe");
        f19551g = i.b("0000ffff");
        f19552h = i.b("ffff0000");
        f19553i = Charset.forName("UTF-8");
        Charset.forName("ISO-8859-1");
        f19554j = Charset.forName("UTF-16BE");
        f19555k = Charset.forName("UTF-16LE");
        f19556l = Charset.forName("UTF-32BE");
        f19557m = Charset.forName("UTF-32LE");
        f19558n = TimeZone.getTimeZone("GMT");
        f19559o = new a0(18);
        try {
            declaredMethod = Throwable.class.getDeclaredMethod("addSuppressed", Throwable.class);
        } catch (Exception unused) {
            declaredMethod = null;
        }
        f19560p = declaredMethod;
        f19561q = Pattern.compile("([0-9a-fA-F]*:[0-9a-fA-F:.]*)|([\\d.]+)");
    }

    public static AssertionError a(String str, Exception exc) {
        AssertionError assertionError = new AssertionError(str);
        try {
            assertionError.initCause(exc);
        } catch (IllegalStateException unused) {
        }
        return assertionError;
    }

    public static Charset b(h hVar, Charset charset) {
        i iVar = f19548d;
        if (hVar.k(iVar)) {
            hVar.J(iVar.f25773e.length);
            return f19553i;
        }
        i iVar2 = f19549e;
        if (hVar.k(iVar2)) {
            hVar.J(iVar2.f25773e.length);
            return f19554j;
        }
        i iVar3 = f19550f;
        if (hVar.k(iVar3)) {
            hVar.J(iVar3.f25773e.length);
            return f19555k;
        }
        i iVar4 = f19551g;
        if (hVar.k(iVar4)) {
            hVar.J(iVar4.f25773e.length);
            return f19556l;
        }
        i iVar5 = f19552h;
        if (!hVar.k(iVar5)) {
            return charset;
        }
        hVar.J(iVar5.f25773e.length);
        return f19557m;
    }

    public static String c(String str) {
        int i6;
        int i10 = -1;
        int i11 = 0;
        if (!str.contains(PairAppsItem.DELIMITER_USER_ID)) {
            try {
                String lowerCase = IDN.toASCII(str).toLowerCase(Locale.US);
                if (lowerCase.isEmpty()) {
                    return null;
                }
                for (0; i6 < lowerCase.length(); i6 + 1) {
                    char cCharAt = lowerCase.charAt(i6);
                    i6 = (cCharAt > 31 && cCharAt < 127 && " #%/:?@[\\]".indexOf(cCharAt) == -1) ? i6 + 1 : 0;
                    i11 = 1;
                }
                if (i11 != 0) {
                    return null;
                }
                return lowerCase;
            } catch (IllegalArgumentException unused) {
                return null;
            }
        }
        InetAddress inetAddressG = (str.startsWith("[") && str.endsWith("]")) ? g(1, str.length() - 1, str) : g(0, str.length(), str);
        if (inetAddressG == null) {
            return null;
        }
        byte[] address = inetAddressG.getAddress();
        if (address.length != 16) {
            throw new AssertionError(e.r("Invalid IPv6 address: '", str, "'"));
        }
        int i12 = 0;
        int i13 = 0;
        while (i12 < address.length) {
            int i14 = i12;
            while (i14 < 16 && address[i14] == 0 && address[i14 + 1] == 0) {
                i14 += 2;
            }
            int i15 = i14 - i12;
            if (i15 > i13 && i15 >= 4) {
                i10 = i12;
                i13 = i15;
            }
            i12 = i14 + 2;
        }
        f fVar = new f();
        while (i11 < address.length) {
            if (i11 == i10) {
                fVar.k0(58);
                i11 += i13;
                if (i11 == 16) {
                    fVar.k0(58);
                }
            } else {
                if (i11 > 0) {
                    fVar.k0(58);
                }
                fVar.l0(((address[i11] & 255) << 8) | (address[i11 + 1] & 255));
                i11 += 2;
            }
        }
        return fVar.e0();
    }

    public static void d(Closeable closeable) {
        if (closeable != null) {
            try {
                closeable.close();
            } catch (RuntimeException e3) {
                throw e3;
            } catch (Exception unused) {
            }
        }
    }

    public static void e(Socket socket) {
        if (socket != null) {
            try {
                socket.close();
            } catch (AssertionError e3) {
                if (!p(e3)) {
                    throw e3;
                }
            } catch (RuntimeException e10) {
                throw e10;
            } catch (Exception unused) {
            }
        }
    }

    public static int f(char c3) {
        if (c3 >= '0' && c3 <= '9') {
            return c3 - '0';
        }
        char c7 = 'a';
        if (c3 < 'a' || c3 > 'f') {
            c7 = 'A';
            if (c3 < 'A' || c3 > 'F') {
                return -1;
            }
        }
        return (c3 - c7) + 10;
    }

    /* JADX WARN: Code duplicated, block: B:61:0x00ab  */
    /* JADX WARN: Code duplicated, block: B:64:0x00b7 A[LOOP:1: B:60:0x00a9->B:64:0x00b7, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:91:0x00bd A[EDGE_INSN: B:91:0x00bd->B:65:0x00bd BREAK  A[LOOP:1: B:60:0x00a9->B:64:0x00b7], SYNTHETIC] */
    public static InetAddress g(int i6, int i10, String str) {
        int i11;
        int i12;
        int i13;
        int i14;
        int iF;
        int i15 = 16;
        byte[] bArr = new byte[16];
        int i16 = 0;
        int i17 = -1;
        int i18 = i6;
        int i19 = 0;
        int i20 = -1;
        int i21 = -1;
        while (true) {
            if (i18 >= i10) {
                i11 = i15;
                break;
            }
            if (i19 == i15) {
                return null;
            }
            int i22 = i18 + 2;
            if (i22 <= i10 && str.regionMatches(i18, "::", i16, 2)) {
                if (i20 != i17) {
                    return null;
                }
                i19 += 2;
                if (i22 == i10) {
                    i11 = i15;
                    i20 = i19;
                    break;
                }
                i20 = i19;
                i21 = i22;
                i18 = i21;
                i13 = 0;
                while (i18 < i10) {
                    iF = f(str.charAt(i18));
                    if (iF == -1) {
                        break;
                        break;
                    }
                    i13 = (i13 << 4) + iF;
                    i18++;
                }
                i14 = i18 - i21;
                if (i14 != 0) {
                }
                return null;
            }
            if (i19 != 0) {
                if (!str.regionMatches(i18, PairAppsItem.DELIMITER_USER_ID, i16, 1)) {
                    if (!str.regionMatches(i18, ".", i16, 1)) {
                        return null;
                    }
                    int i23 = i19 - 2;
                    int i24 = i23;
                    loop2: while (true) {
                        if (i21 >= i10) {
                            if (i24 == i23 + 4) {
                                i12 = 1;
                                break;
                            }
                            i12 = 0;
                            break loop2;
                        }
                        if (i24 != i15) {
                            if (i24 != i23) {
                                if (str.charAt(i21) == '.') {
                                    i21++;
                                }
                            }
                            int i25 = i16;
                            int i26 = i21;
                            while (true) {
                                if (i26 < i10) {
                                    char cCharAt = str.charAt(i26);
                                    if (cCharAt >= '0' && cCharAt <= '9') {
                                        if ((i25 != 0 || i21 == i26) && (i25 = ((i25 * 10) + cCharAt) - 48) <= 255) {
                                            i26++;
                                        }
                                    }
                                    i12 = 0;
                                    break loop2;
                                }
                                if (i26 - i21 == 0) {
                                    i12 = 0;
                                    break loop2;
                                }
                                bArr[i24] = (byte) i25;
                                i24++;
                                i21 = i26;
                                i15 = 16;
                                i16 = 0;
                            }
                        }
                        i12 = i16;
                        break;
                    }
                    if (i12 != 0) {
                        i19 += 2;
                        i11 = 16;
                        break;
                    }
                    return null;
                }
                i18++;
            }
            i21 = i18;
            i18 = i21;
            i13 = 0;
            while (i18 < i10) {
                iF = f(str.charAt(i18));
                if (iF == -1) {
                    break;
                }
                i13 = (i13 << 4) + iF;
                i18++;
            }
            i14 = i18 - i21;
            if (i14 != 0 || i14 > 4) {
                return null;
            }
            int i27 = i19 + 1;
            bArr[i19] = (byte) ((i13 >>> 8) & ScoverState.TYPE_NFC_SMART_COVER);
            i19 = i27 + 1;
            bArr[i27] = (byte) (i13 & ScoverState.TYPE_NFC_SMART_COVER);
            i15 = 16;
            i16 = 0;
            i17 = -1;
        }
        if (i19 != i11) {
            if (i20 == -1) {
                return null;
            }
            int i28 = i19 - i20;
            System.arraycopy(bArr, i20, bArr, 16 - i28, i28);
            Arrays.fill(bArr, i20, (16 - i19) + i20, (byte) 0);
        }
        try {
            return InetAddress.getByAddress(bArr);
        } catch (UnknownHostException unused) {
            throw new AssertionError();
        }
    }

    public static int h(String str, int i6, int i10, char c3) {
        while (i6 < i10) {
            if (str.charAt(i6) == c3) {
                return i6;
            }
            i6++;
        }
        return i10;
    }

    public static int i(String str, int i6, int i10, String str2) {
        while (i6 < i10) {
            if (str2.indexOf(str.charAt(i6)) != -1) {
                return i6;
            }
            i6++;
        }
        return i10;
    }

    public static boolean j(Object obj, Object obj2) {
        return obj == obj2 || (obj != null && obj.equals(obj2));
    }

    public static String k(String str, Object... objArr) {
        return String.format(Locale.US, str, objArr);
    }

    public static String l(p pVar, boolean z2) {
        boolean zContains = pVar.f18442d.contains(PairAppsItem.DELIMITER_USER_ID);
        String strR = pVar.f18442d;
        if (zContains) {
            strR = e.r("[", strR, "]");
        }
        int i6 = pVar.f18443e;
        if (!z2 && i6 == p.c(pVar.f18439a)) {
            return strR;
        }
        return strR + PairAppsItem.DELIMITER_USER_ID + i6;
    }

    public static List m(List list) {
        return Collections.unmodifiableList(new ArrayList(list));
    }

    public static List n(Object... objArr) {
        return Collections.unmodifiableList(Arrays.asList((Object[]) objArr.clone()));
    }

    public static String[] o(a0 a0Var, String[] strArr, String[] strArr2) {
        ArrayList arrayList = new ArrayList();
        for (String str : strArr) {
            for (String str2 : strArr2) {
                if (a0Var.compare(str, str2) == 0) {
                    arrayList.add(str);
                    break;
                }
            }
        }
        return (String[]) arrayList.toArray(new String[arrayList.size()]);
    }

    public static boolean p(AssertionError assertionError) {
        return (assertionError.getCause() == null || assertionError.getMessage() == null || !assertionError.getMessage().contains("getsockname failed")) ? false : true;
    }

    public static boolean q(a0 a0Var, String[] strArr, String[] strArr2) {
        if (strArr != null && strArr2 != null && strArr.length != 0 && strArr2.length != 0) {
            for (String str : strArr) {
                for (String str2 : strArr2) {
                    if (a0Var.compare(str, str2) == 0) {
                        return true;
                    }
                }
            }
        }
        return false;
    }

    public static boolean r(v vVar, int i6, TimeUnit timeUnit) {
        long jNanoTime = System.nanoTime();
        long jC = vVar.a().e() ? vVar.a().c() - jNanoTime : Long.MAX_VALUE;
        vVar.a().d(Math.min(jC, timeUnit.toNanos(i6)) + jNanoTime);
        try {
            f fVar = new f();
            while (vVar.C(fVar, QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED) != -1) {
                fVar.N();
            }
            if (jC == Long.MAX_VALUE) {
                vVar.a().a();
                return true;
            }
            vVar.a().d(jNanoTime + jC);
            return true;
        } catch (InterruptedIOException unused) {
            if (jC == Long.MAX_VALUE) {
                vVar.a().a();
                return false;
            }
            vVar.a().d(jNanoTime + jC);
            return false;
        } catch (Throwable th2) {
            if (jC == Long.MAX_VALUE) {
                vVar.a().a();
            } else {
                vVar.a().d(jNanoTime + jC);
            }
            throw th2;
        }
    }

    public static int s(int i6, int i10, String str) {
        while (i6 < i10) {
            char cCharAt = str.charAt(i6);
            if (cCharAt != '\t' && cCharAt != '\n' && cCharAt != '\f' && cCharAt != '\r' && cCharAt != ' ') {
                return i6;
            }
            i6++;
        }
        return i10;
    }

    public static int t(int i6, int i10, String str) {
        for (int i11 = i10 - 1; i11 >= i6; i11--) {
            char cCharAt = str.charAt(i11);
            if (cCharAt != '\t' && cCharAt != '\n' && cCharAt != '\f' && cCharAt != '\r' && cCharAt != ' ') {
                return i11 + 1;
            }
        }
        return i6;
    }

    public static o u(ArrayList arrayList) {
        c4.c cVar = new c4.c(2);
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            tn.c cVar2 = (tn.c) it.next();
            qh.a aVar = qh.a.f20936h;
            String strM = cVar2.f23359a.m();
            String strM2 = cVar2.f23360b.m();
            aVar.getClass();
            cVar.a(strM, strM2);
        }
        return new o(cVar);
    }

    public static String v(int i6, int i10, String str) {
        int iS = s(i6, i10, str);
        return str.substring(iS, t(iS, i10, str));
    }
}
