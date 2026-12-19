package qn;

import androidx.appcompat.widget.j4;
import hb.a0;
import java.net.UnknownServiceException;
import java.util.Arrays;
import java.util.List;
import javax.net.ssl.SSLSocket;
import nn.g;
import nn.i;

/* JADX INFO: loaded from: classes2.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final List f21036a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f21037b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f21038c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f21039d;

    public a(List list) {
        this.f21036a = list;
    }

    public final i a(SSLSocket sSLSocket) throws UnknownServiceException {
        i iVar;
        boolean z2;
        int i6 = this.f21037b;
        List list = this.f21036a;
        int size = list.size();
        while (true) {
            if (i6 >= size) {
                iVar = null;
                break;
            }
            iVar = (i) list.get(i6);
            if (iVar.a(sSLSocket)) {
                this.f21037b = i6 + 1;
                break;
            }
            i6++;
        }
        if (iVar == null) {
            throw new UnknownServiceException("Unable to find acceptable protocols. isFallback=" + this.f21039d + ", modes=" + list + ", supported protocols=" + Arrays.toString(sSLSocket.getEnabledProtocols()));
        }
        int i10 = this.f21037b;
        while (true) {
            if (i10 >= list.size()) {
                z2 = false;
                break;
            }
            if (((i) list.get(i10)).a(sSLSocket)) {
                z2 = true;
                break;
            }
            i10++;
        }
        this.f21038c = z2;
        qh.a aVar = qh.a.f20936h;
        boolean z3 = this.f21039d;
        aVar.getClass();
        String[] strArr = iVar.f18412c;
        String[] strArrO = strArr != null ? on.c.o(g.f18380b, sSLSocket.getEnabledCipherSuites(), strArr) : sSLSocket.getEnabledCipherSuites();
        String[] strArr2 = iVar.f18413d;
        String[] strArrO2 = strArr2 != null ? on.c.o(on.c.f19559o, sSLSocket.getEnabledProtocols(), strArr2) : sSLSocket.getEnabledProtocols();
        String[] supportedCipherSuites = sSLSocket.getSupportedCipherSuites();
        a0 a0Var = g.f18380b;
        byte[] bArr = on.c.f19545a;
        int length = supportedCipherSuites.length;
        int i11 = 0;
        while (true) {
            if (i11 >= length) {
                i11 = -1;
                break;
            }
            if (a0Var.compare(supportedCipherSuites[i11], "TLS_FALLBACK_SCSV") == 0) {
                break;
            }
            i11++;
        }
        if (z3 && i11 != -1) {
            String str = supportedCipherSuites[i11];
            int length2 = strArrO.length + 1;
            String[] strArr3 = new String[length2];
            System.arraycopy(strArrO, 0, strArr3, 0, strArrO.length);
            strArr3[length2 - 1] = str;
            strArrO = strArr3;
        }
        j4 j4Var = new j4(iVar);
        j4Var.a(strArrO);
        j4Var.d(strArrO2);
        i iVar2 = new i(j4Var);
        String[] strArr4 = iVar2.f18413d;
        if (strArr4 != null) {
            sSLSocket.setEnabledProtocols(strArr4);
        }
        String[] strArr5 = iVar2.f18412c;
        if (strArr5 != null) {
            sSLSocket.setEnabledCipherSuites(strArr5);
        }
        return iVar;
    }
}
