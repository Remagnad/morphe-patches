package tn;

import com.android.systemui.shared.system.QuickStepContract;
import java.io.Closeable;
import java.io.EOFException;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.concurrent.RejectedExecutionException;
import java.util.logging.Level;
import java.util.logging.Logger;

/* JADX INFO: loaded from: classes2.dex */
public final class w implements Closeable {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final Logger f23454k = Logger.getLogger(g.class.getName());

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final xn.h f23455e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final v f23456h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f23457i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final d f23458j;

    public w(xn.h hVar, boolean z2) {
        this.f23455e = hVar;
        this.f23457i = z2;
        v vVar = new v(hVar);
        this.f23456h = vVar;
        this.f23458j = new d(vVar);
    }

    public static int N(int i6, byte b3, short s10) {
        if ((b3 & 8) != 0) {
            i6--;
        }
        if (s10 <= i6) {
            return (short) (i6 - s10);
        }
        g.b("PROTOCOL_ERROR padding %s > remaining length %s", Short.valueOf(s10), Integer.valueOf(i6));
        throw null;
    }

    public final boolean U(boolean z2, r rVar) throws Throwable {
        short s10;
        boolean zF;
        boolean z3;
        boolean z9;
        long j10;
        boolean zF2;
        boolean zF3;
        b bVar;
        boolean z10 = false;
        try {
            this.f23455e.T(9L);
            xn.h hVar = this.f23455e;
            int iG = (hVar.G() & 255) | ((hVar.G() & 255) << 16) | ((hVar.G() & 255) << 8);
            if (iG < 0 || iG > 16384) {
                g.b("FRAME_SIZE_ERROR: %s", Integer.valueOf(iG));
                throw null;
            }
            byte bG = (byte) (this.f23455e.G() & 255);
            if (z2 && bG != 4) {
                g.b("Expected a SETTINGS frame but was %s", Byte.valueOf(bG));
                throw null;
            }
            byte bG2 = (byte) (this.f23455e.G() & 255);
            int iN = this.f23455e.n() & Integer.MAX_VALUE;
            Logger logger = f23454k;
            if (logger.isLoggable(Level.FINE)) {
                logger.fine(g.a(true, iN, iG, bG, bG2));
            }
            try {
                switch (bG) {
                    case 0:
                        if (iN == 0) {
                            g.b("PROTOCOL_ERROR: TYPE_DATA streamId == 0", new Object[0]);
                            throw null;
                        }
                        boolean z11 = (bG2 & 1) != 0;
                        if ((bG2 & 32) != 0) {
                            g.b("PROTOCOL_ERROR: FLAG_COMPRESSED without SETTINGS_COMPRESS_DATA", new Object[0]);
                            throw null;
                        }
                        short sG = (bG2 & 8) != 0 ? (short) (this.f23455e.G() & 255) : (short) 0;
                        int iN2 = N(iG, bG2, sG);
                        xn.h hVar2 = this.f23455e;
                        ((u) rVar.f23424j).getClass();
                        if (!(iN != 0 && (iN & 1) == 0)) {
                            z zVarY = ((u) rVar.f23424j).Y(iN);
                            if (zVarY == null) {
                                ((u) rVar.f23424j).e0(iN, b.PROTOCOL_ERROR);
                                long j11 = iN2;
                                ((u) rVar.f23424j).c0(j11);
                                hVar2.J(j11);
                            } else {
                                y yVar = zVarY.f23475g;
                                long j12 = iN2;
                                while (true) {
                                    if (j12 > 0) {
                                        synchronized (yVar.f23468l) {
                                            z3 = yVar.f23467k;
                                            s10 = sG;
                                            z9 = yVar.f23464h.f25770h + j12 > yVar.f23465i ? true : z10;
                                            break;
                                        }
                                        if (z9) {
                                            hVar2.J(j12);
                                            z zVar = yVar.f23468l;
                                            b bVar2 = b.FLOW_CONTROL_ERROR;
                                            if (zVar.d(bVar2)) {
                                                zVar.f23472d.e0(zVar.f23471c, bVar2);
                                            }
                                        } else if (z3) {
                                            hVar2.J(j12);
                                        } else {
                                            long jC = hVar2.C(yVar.f23463e, j12);
                                            if (jC == -1) {
                                                throw new EOFException();
                                            }
                                            j12 -= jC;
                                            z zVar2 = yVar.f23468l;
                                            synchronized (zVar2) {
                                                try {
                                                    if (yVar.f23466j) {
                                                        xn.f fVar = yVar.f23463e;
                                                        j10 = fVar.f25770h;
                                                        fVar.N();
                                                    } else {
                                                        xn.f fVar2 = yVar.f23464h;
                                                        boolean z12 = fVar2.f25770h == 0;
                                                        xn.f fVar3 = yVar.f23463e;
                                                        if (fVar3 == null) {
                                                            throw new IllegalArgumentException("source == null");
                                                        }
                                                        while (fVar3.C(fVar2, QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED) != -1) {
                                                        }
                                                        if (z12) {
                                                            yVar.f23468l.notifyAll();
                                                        }
                                                        j10 = 0;
                                                    }
                                                    try {
                                                    } catch (Throwable th2) {
                                                        th = th2;
                                                        throw th;
                                                    }
                                                } catch (Throwable th3) {
                                                    th = th3;
                                                    zVar2 = zVar2;
                                                }
                                            }
                                            if (j10 > 0) {
                                                yVar.f23468l.f23472d.c0(j10);
                                            }
                                            sG = s10;
                                            z10 = false;
                                        }
                                    } else {
                                        s10 = sG;
                                        yVar.getClass();
                                    }
                                }
                                if (z11) {
                                    synchronized (zVarY) {
                                        zVarY.f23475g.f23467k = true;
                                        zF = zVarY.f();
                                        zVarY.notifyAll();
                                        break;
                                    }
                                    if (!zF) {
                                        zVarY.f23472d.a0(zVarY.f23471c);
                                    }
                                }
                            }
                            this.f23455e.J(s10);
                            return true;
                        }
                        u uVar = (u) rVar.f23424j;
                        uVar.getClass();
                        xn.f fVar4 = new xn.f();
                        long j13 = iN2;
                        hVar2.T(j13);
                        hVar2.C(fVar4, j13);
                        if (fVar4.f25770h != j13) {
                            throw new IOException(fVar4.f25770h + " != " + iN2);
                        }
                        uVar.Z(new m(uVar, new Object[]{uVar.f23433j, Integer.valueOf(iN)}, iN, fVar4, iN2, z11));
                        s10 = sG;
                        this.f23455e.J(s10);
                        return true;
                    case 1:
                        if (iN == 0) {
                            g.b("PROTOCOL_ERROR: TYPE_HEADERS streamId == 0", new Object[0]);
                            throw null;
                        }
                        boolean z13 = (bG2 & 1) != 0;
                        short sG2 = (bG2 & 8) != 0 ? (short) (this.f23455e.G() & 255) : (short) 0;
                        if ((bG2 & 32) != 0) {
                            xn.h hVar3 = this.f23455e;
                            hVar3.n();
                            hVar3.G();
                            rVar.getClass();
                            iG -= 5;
                        }
                        ArrayList arrayListA0 = a0(N(iG, bG2, sG2), sG2, bG2, iN);
                        ((u) rVar.f23424j).getClass();
                        if (!(iN != 0 && (iN & 1) == 0)) {
                            synchronized (((u) rVar.f23424j)) {
                                try {
                                    z zVarY2 = ((u) rVar.f23424j).Y(iN);
                                    if (zVarY2 == null) {
                                        Object obj = rVar.f23424j;
                                        if (!((u) obj).f23436m) {
                                            if (iN > ((u) obj).f23434k) {
                                                if (iN % 2 != ((u) obj).f23435l % 2) {
                                                    z zVar3 = new z(iN, (u) rVar.f23424j, false, z13, on.c.u(arrayListA0));
                                                    Object obj2 = rVar.f23424j;
                                                    ((u) obj2).f23434k = iN;
                                                    ((u) obj2).f23432i.put(Integer.valueOf(iN), zVar3);
                                                    u.f23429z.execute(new r(rVar, new Object[]{((u) rVar.f23424j).f23433j, Integer.valueOf(iN)}, zVar3));
                                                }
                                            }
                                        }
                                    } else {
                                        synchronized (zVarY2) {
                                            zVarY2.f23474f = true;
                                            zVarY2.f23473e.add(on.c.u(arrayListA0));
                                            zF2 = zVarY2.f();
                                            zVarY2.notifyAll();
                                            break;
                                        }
                                        if (!zF2) {
                                            zVarY2.f23472d.a0(zVarY2.f23471c);
                                        }
                                        if (z13) {
                                            synchronized (zVarY2) {
                                                zVarY2.f23475g.f23467k = true;
                                                zF3 = zVarY2.f();
                                                zVarY2.notifyAll();
                                                break;
                                            }
                                            if (!zF3) {
                                                zVarY2.f23472d.a0(zVarY2.f23471c);
                                            }
                                        }
                                    }
                                } catch (Throwable th4) {
                                    throw th4;
                                }
                            }
                            break;
                        } else {
                            u uVar2 = (u) rVar.f23424j;
                            uVar2.getClass();
                            uVar2.Z(new l(uVar2, new Object[]{uVar2.f23433j, Integer.valueOf(iN)}, iN, arrayListA0, z13));
                            break;
                        }
                        return true;
                    case 2:
                        if (iG != 5) {
                            g.b("TYPE_PRIORITY length: %d != 5", Integer.valueOf(iG));
                            throw null;
                        }
                        if (iN == 0) {
                            g.b("TYPE_PRIORITY streamId == 0", new Object[0]);
                            throw null;
                        }
                        xn.h hVar4 = this.f23455e;
                        hVar4.n();
                        hVar4.G();
                        rVar.getClass();
                        return true;
                    case 3:
                        if (iG != 4) {
                            g.b("TYPE_RST_STREAM length: %d != 4", Integer.valueOf(iG));
                            throw null;
                        }
                        if (iN == 0) {
                            g.b("TYPE_RST_STREAM streamId == 0", new Object[0]);
                            throw null;
                        }
                        int iN3 = this.f23455e.n();
                        b[] bVarArrValues = b.values();
                        int length = bVarArrValues.length;
                        int i6 = 0;
                        while (true) {
                            if (i6 < length) {
                                bVar = bVarArrValues[i6];
                                if (bVar.f23348e != iN3) {
                                    i6++;
                                }
                            } else {
                                bVar = null;
                            }
                        }
                        if (bVar == null) {
                            g.b("TYPE_RST_STREAM unexpected error code: %d", Integer.valueOf(iN3));
                            throw null;
                        }
                        u uVar3 = (u) rVar.f23424j;
                        uVar3.getClass();
                        if (!(iN != 0 && (iN & 1) == 0)) {
                            z zVarA0 = uVar3.a0(iN);
                            if (zVarA0 != null) {
                                synchronized (zVarA0) {
                                    if (zVarA0.f23479k == null) {
                                        zVarA0.f23479k = bVar;
                                        zVarA0.notifyAll();
                                    }
                                }
                            }
                            break;
                        } else {
                            uVar3.Z(new j(uVar3, "OkHttp %s Push Reset[%s]", new Object[]{uVar3.f23433j, Integer.valueOf(iN)}, iN, bVar, 1));
                        }
                        return true;
                    case 4:
                        if (iN != 0) {
                            g.b("TYPE_SETTINGS streamId != 0", new Object[0]);
                            throw null;
                        }
                        if ((bG2 & 1) == 0) {
                            if (iG % 6 != 0) {
                                g.b("TYPE_SETTINGS length %% 6 != 0: %s", Integer.valueOf(iG));
                                throw null;
                            }
                            f.o oVar = new f.o();
                            for (int i10 = 0; i10 < iG; i10 += 6) {
                                xn.h hVar5 = this.f23455e;
                                int iS = hVar5.S() & 65535;
                                int iN4 = hVar5.n();
                                if (iS == 2) {
                                    if (iN4 != 0 && iN4 != 1) {
                                        g.b("PROTOCOL_ERROR SETTINGS_ENABLE_PUSH != 0 or 1", new Object[0]);
                                        throw null;
                                    }
                                } else if (iS == 3) {
                                    iS = 4;
                                } else if (iS != 4) {
                                    if (iS == 5 && (iN4 < 16384 || iN4 > 16777215)) {
                                        g.b("PROTOCOL_ERROR SETTINGS_MAX_FRAME_SIZE: %s", Integer.valueOf(iN4));
                                        throw null;
                                    }
                                } else {
                                    if (iN4 < 0) {
                                        g.b("PROTOCOL_ERROR SETTINGS_INITIAL_WINDOW_SIZE > 2^31 - 1", new Object[0]);
                                        throw null;
                                    }
                                    iS = 7;
                                }
                                oVar.f(iS, iN4);
                            }
                            rVar.getClass();
                            Object obj3 = rVar.f23424j;
                            ((u) obj3).f23437n.execute(new s(rVar, new Object[]{((u) obj3).f23433j}, oVar));
                            break;
                        } else {
                            if (iG != 0) {
                                g.b("FRAME_SIZE_ERROR ack frame should be empty!", new Object[0]);
                                throw null;
                            }
                            rVar.getClass();
                        }
                        return true;
                    case 5:
                        c0(rVar, iG, bG2, iN);
                        return true;
                    case 6:
                        b0(rVar, iG, bG2, iN);
                        return true;
                    case 7:
                        Z(rVar, iG, iN);
                        return true;
                    case 8:
                        d0(rVar, iG, iN);
                        return true;
                    default:
                        this.f23455e.J(iG);
                        return true;
                }
            } catch (RejectedExecutionException unused) {
            }
        } catch (IOException unused2) {
            return false;
        }
    }

    public final void Y(r rVar) {
        if (this.f23457i) {
            if (U(true, rVar)) {
                return;
            }
            g.b("Required SETTINGS preface not received", new Object[0]);
            throw null;
        }
        xn.i iVar = g.f23382a;
        xn.i iVarG = this.f23455e.g(iVar.f25773e.length);
        Level level = Level.FINE;
        Logger logger = f23454k;
        if (logger.isLoggable(level)) {
            logger.fine(on.c.k("<< CONNECTION %s", iVarG.f()));
        }
        if (iVar.equals(iVarG)) {
            return;
        }
        g.b("Expected a connection header but was %s", iVarG.m());
        throw null;
    }

    public final void Z(r rVar, int i6, int i10) {
        b bVar;
        z[] zVarArr;
        if (i6 < 8) {
            g.b("TYPE_GOAWAY length < 8: %s", Integer.valueOf(i6));
            throw null;
        }
        if (i10 != 0) {
            g.b("TYPE_GOAWAY streamId != 0", new Object[0]);
            throw null;
        }
        int iN = this.f23455e.n();
        int iN2 = this.f23455e.n();
        int i11 = i6 - 8;
        b[] bVarArrValues = b.values();
        int length = bVarArrValues.length;
        int i12 = 0;
        while (true) {
            if (i12 >= length) {
                bVar = null;
                break;
            }
            bVar = bVarArrValues[i12];
            if (bVar.f23348e == iN2) {
                break;
            } else {
                i12++;
            }
        }
        if (bVar == null) {
            g.b("TYPE_GOAWAY unexpected error code: %d", Integer.valueOf(iN2));
            throw null;
        }
        xn.i iVarG = xn.i.f25772k;
        if (i11 > 0) {
            iVarG = this.f23455e.g(i11);
        }
        rVar.getClass();
        iVarG.j();
        synchronized (((u) rVar.f23424j)) {
            zVarArr = (z[]) ((u) rVar.f23424j).f23432i.values().toArray(new z[((u) rVar.f23424j).f23432i.size()]);
            ((u) rVar.f23424j).f23436m = true;
        }
        for (z zVar : zVarArr) {
            if (zVar.f23471c > iN && zVar.e()) {
                b bVar2 = b.REFUSED_STREAM;
                synchronized (zVar) {
                    if (zVar.f23479k == null) {
                        zVar.f23479k = bVar2;
                        zVar.notifyAll();
                    }
                }
                ((u) rVar.f23424j).a0(zVar.f23471c);
            }
        }
    }

    public final ArrayList a0(int i6, short s10, byte b3, int i10) throws IOException {
        v vVar = this.f23456h;
        vVar.f23452k = i6;
        vVar.f23449h = i6;
        vVar.f23453l = s10;
        vVar.f23450i = b3;
        vVar.f23451j = i10;
        while (true) {
            d dVar = this.f23458j;
            xn.q qVar = dVar.f23364b;
            boolean zQ = qVar.q();
            ArrayList arrayList = dVar.f23363a;
            if (zQ) {
                ArrayList arrayList2 = new ArrayList(arrayList);
                arrayList.clear();
                return arrayList2;
            }
            int iG = qVar.G() & 255;
            if (iG == 128) {
                throw new IOException("index == 0");
            }
            boolean z2 = false;
            if ((iG & 128) == 128) {
                int iE = dVar.e(iG, 127) - 1;
                if (iE >= 0 && iE <= f.f23380a.length - 1) {
                    z2 = true;
                }
                if (!z2) {
                    int length = dVar.f23368f + 1 + (iE - f.f23380a.length);
                    if (length >= 0) {
                        c[] cVarArr = dVar.f23367e;
                        if (length < cVarArr.length) {
                            arrayList.add(cVarArr[length]);
                        }
                    }
                    throw new IOException("Header index too large " + (iE + 1));
                }
                arrayList.add(f.f23380a[iE]);
            } else if (iG == 64) {
                xn.i iVarD = dVar.d();
                f.a(iVarD);
                dVar.c(new c(iVarD, dVar.d()));
            } else if ((iG & 64) == 64) {
                dVar.c(new c(dVar.b(dVar.e(iG, 63) - 1), dVar.d()));
            } else if ((iG & 32) == 32) {
                int iE2 = dVar.e(iG, 31);
                dVar.f23366d = iE2;
                if (iE2 < 0 || iE2 > dVar.f23365c) {
                    throw new IOException("Invalid dynamic table size update " + dVar.f23366d);
                }
                int i11 = dVar.f23370h;
                if (iE2 < i11) {
                    if (iE2 == 0) {
                        Arrays.fill(dVar.f23367e, (Object) null);
                        dVar.f23368f = dVar.f23367e.length - 1;
                        dVar.f23369g = 0;
                        dVar.f23370h = 0;
                    } else {
                        dVar.a(i11 - iE2);
                    }
                }
            } else if (iG == 16 || iG == 0) {
                xn.i iVarD2 = dVar.d();
                f.a(iVarD2);
                arrayList.add(new c(iVarD2, dVar.d()));
            } else {
                arrayList.add(new c(dVar.b(dVar.e(iG, 15) - 1), dVar.d()));
            }
        }
    }

    public final void b0(r rVar, int i6, byte b3, int i10) {
        if (i6 != 8) {
            g.b("TYPE_PING length != 8: %s", Integer.valueOf(i6));
            throw null;
        }
        if (i10 != 0) {
            g.b("TYPE_PING streamId != 0", new Object[0]);
            throw null;
        }
        int iN = this.f23455e.n();
        int iN2 = this.f23455e.n();
        boolean z2 = (b3 & 1) != 0;
        rVar.getClass();
        if (!z2) {
            try {
                Object obj = rVar.f23424j;
                ((u) obj).f23437n.execute(new q((u) obj, true, iN, iN2));
            } catch (RejectedExecutionException unused) {
            }
        } else {
            synchronized (((u) rVar.f23424j)) {
                Object obj2 = rVar.f23424j;
                ((u) obj2).f23440q = false;
                ((u) obj2).notifyAll();
            }
        }
    }

    public final void c0(r rVar, int i6, byte b3, int i10) throws IOException {
        if (i10 == 0) {
            g.b("PROTOCOL_ERROR: TYPE_PUSH_PROMISE streamId == 0", new Object[0]);
            throw null;
        }
        short sG = (b3 & 8) != 0 ? (short) (this.f23455e.G() & 255) : (short) 0;
        int iN = this.f23455e.n() & Integer.MAX_VALUE;
        ArrayList arrayListA0 = a0(N(i6 - 4, b3, sG), sG, b3, i10);
        u uVar = (u) rVar.f23424j;
        synchronized (uVar) {
            if (uVar.f23447y.contains(Integer.valueOf(iN))) {
                uVar.e0(iN, b.PROTOCOL_ERROR);
                return;
            }
            uVar.f23447y.add(Integer.valueOf(iN));
            try {
                uVar.Z(new j(uVar, "OkHttp %s Push Request[%s]", new Object[]{uVar.f23433j, Integer.valueOf(iN)}, iN, arrayListA0, 2));
            } catch (RejectedExecutionException unused) {
            }
        }
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        this.f23455e.close();
    }

    public final void d0(r rVar, int i6, int i10) {
        if (i6 != 4) {
            g.b("TYPE_WINDOW_UPDATE length !=4: %s", Integer.valueOf(i6));
            throw null;
        }
        long jN = ((long) this.f23455e.n()) & 2147483647L;
        if (jN == 0) {
            g.b("windowSizeIncrement was 0", Long.valueOf(jN));
            throw null;
        }
        if (i10 == 0) {
            synchronized (((u) rVar.f23424j)) {
                Object obj = rVar.f23424j;
                ((u) obj).f23442s += jN;
                ((u) obj).notifyAll();
            }
            return;
        }
        z zVarY = ((u) rVar.f23424j).Y(i10);
        if (zVarY != null) {
            synchronized (zVarY) {
                zVarY.f23470b += jN;
                if (jN > 0) {
                    zVarY.notifyAll();
                }
            }
        }
    }
}
