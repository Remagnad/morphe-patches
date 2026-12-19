package nn;

import androidx.appcompat.widget.j4;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import javax.net.ssl.SSLSocket;

/* JADX INFO: loaded from: classes2.dex */
public final class i {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final i f18408e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final i f18409f;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f18410a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f18411b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String[] f18412c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String[] f18413d;

    static {
        g gVar = g.f18395q;
        g gVar2 = g.f18396r;
        g gVar3 = g.f18397s;
        g gVar4 = g.f18398t;
        g gVar5 = g.f18399u;
        g gVar6 = g.f18389k;
        g gVar7 = g.f18391m;
        g gVar8 = g.f18390l;
        g gVar9 = g.f18392n;
        g gVar10 = g.f18394p;
        g gVar11 = g.f18393o;
        g[] gVarArr = {gVar, gVar2, gVar3, gVar4, gVar5, gVar6, gVar7, gVar8, gVar9, gVar10, gVar11};
        g[] gVarArr2 = {gVar, gVar2, gVar3, gVar4, gVar5, gVar6, gVar7, gVar8, gVar9, gVar10, gVar11, g.f18387i, g.f18388j, g.f18385g, g.f18386h, g.f18383e, g.f18384f, g.f18382d};
        j4 j4Var = new j4(true);
        j4Var.b(gVarArr);
        e0 e0Var = e0.TLS_1_3;
        e0 e0Var2 = e0.TLS_1_2;
        j4Var.e(e0Var, e0Var2);
        if (!j4Var.f1117a) {
            throw new IllegalStateException("no TLS extensions for cleartext connections");
        }
        j4Var.f1118b = true;
        new i(j4Var);
        j4 j4Var2 = new j4(true);
        j4Var2.b(gVarArr2);
        e0 e0Var3 = e0.TLS_1_0;
        j4Var2.e(e0Var, e0Var2, e0.TLS_1_1, e0Var3);
        if (!j4Var2.f1117a) {
            throw new IllegalStateException("no TLS extensions for cleartext connections");
        }
        j4Var2.f1118b = true;
        f18408e = new i(j4Var2);
        j4 j4Var3 = new j4(true);
        j4Var3.b(gVarArr2);
        j4Var3.e(e0Var3);
        if (!j4Var3.f1117a) {
            throw new IllegalStateException("no TLS extensions for cleartext connections");
        }
        j4Var3.f1118b = true;
        new i(j4Var3);
        f18409f = new i(new j4(false));
    }

    public i(j4 j4Var) {
        this.f18410a = j4Var.f1117a;
        this.f18412c = (String[]) j4Var.f1119c;
        this.f18413d = (String[]) j4Var.f1120d;
        this.f18411b = j4Var.f1118b;
    }

    public final boolean a(SSLSocket sSLSocket) {
        if (!this.f18410a) {
            return false;
        }
        String[] strArr = this.f18413d;
        if (strArr != null && !on.c.q(on.c.f19559o, strArr, sSLSocket.getEnabledProtocols())) {
            return false;
        }
        String[] strArr2 = this.f18412c;
        return strArr2 == null || on.c.q(g.f18380b, strArr2, sSLSocket.getEnabledCipherSuites());
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof i)) {
            return false;
        }
        if (obj == this) {
            return true;
        }
        i iVar = (i) obj;
        boolean z2 = iVar.f18410a;
        boolean z3 = this.f18410a;
        if (z3 != z2) {
            return false;
        }
        return !z3 || (Arrays.equals(this.f18412c, iVar.f18412c) && Arrays.equals(this.f18413d, iVar.f18413d) && this.f18411b == iVar.f18411b);
    }

    public final int hashCode() {
        if (this.f18410a) {
            return ((((527 + Arrays.hashCode(this.f18412c)) * 31) + Arrays.hashCode(this.f18413d)) * 31) + (!this.f18411b ? 1 : 0);
        }
        return 17;
    }

    public final String toString() {
        String string;
        List listUnmodifiableList;
        if (!this.f18410a) {
            return "ConnectionSpec()";
        }
        List listUnmodifiableList2 = null;
        String string2 = "[all enabled]";
        String[] strArr = this.f18412c;
        if (strArr != null) {
            if (strArr != null) {
                ArrayList arrayList = new ArrayList(strArr.length);
                for (String str : strArr) {
                    arrayList.add(g.a(str));
                }
                listUnmodifiableList = Collections.unmodifiableList(arrayList);
            } else {
                listUnmodifiableList = null;
            }
            string = listUnmodifiableList.toString();
        } else {
            string = "[all enabled]";
        }
        String[] strArr2 = this.f18413d;
        if (strArr2 != null) {
            if (strArr2 != null) {
                ArrayList arrayList2 = new ArrayList(strArr2.length);
                for (String str2 : strArr2) {
                    arrayList2.add(e0.a(str2));
                }
                listUnmodifiableList2 = Collections.unmodifiableList(arrayList2);
            }
            string2 = listUnmodifiableList2.toString();
        }
        return com.honeyspace.ui.common.parser.a.n(i4.e.m("ConnectionSpec(cipherSuites=", string, ", tlsVersions=", string2, ", supportsTlsExtensions="), this.f18411b, ")");
    }
}
