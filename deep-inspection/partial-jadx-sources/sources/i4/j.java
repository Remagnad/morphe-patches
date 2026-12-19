package i4;

import a4.a0;
import a4.x;
import android.content.res.AssetManager;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.support.v4.media.n;
import com.honeyspace.common.constants.ParserConstants;
import com.samsung.android.sdk.cover.ScoverState;
import d4.q;
import d4.r;
import d4.t;
import h4.m;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import w8.h0;

/* JADX INFO: loaded from: classes.dex */
public final class j extends b {
    public final StringBuilder C;
    public final RectF D;
    public final Matrix E;
    public final i F;
    public final i G;
    public final HashMap H;
    public final androidx.collection.d I;
    public final r J;
    public final x K;
    public final a4.j L;
    public final d4.e M;
    public t N;
    public final d4.e O;
    public t P;
    public final d4.i Q;
    public t R;
    public final d4.i S;
    public t T;
    public t U;
    public t V;

    public j(x xVar, f fVar) {
        g4.b bVar;
        g4.b bVar2;
        g4.a aVar;
        g4.a aVar2;
        super(xVar, fVar);
        this.C = new StringBuilder(2);
        this.D = new RectF();
        this.E = new Matrix();
        this.F = new i(0);
        this.G = new i(1);
        this.H = new HashMap();
        this.I = new androidx.collection.d();
        this.K = xVar;
        this.L = fVar.f14034b;
        r rVar = new r((List) fVar.f14049q.f24615h);
        this.J = rVar;
        rVar.a(this);
        g(rVar);
        h0 h0Var = fVar.f14050r;
        if (h0Var != null && (aVar2 = (g4.a) h0Var.f24860a) != null) {
            d4.e eVarO = aVar2.o();
            this.M = eVarO;
            eVarO.a(this);
            g(eVarO);
        }
        if (h0Var != null && (aVar = (g4.a) h0Var.f24861b) != null) {
            d4.e eVarO2 = aVar.o();
            this.O = eVarO2;
            eVarO2.a(this);
            g(eVarO2);
        }
        if (h0Var != null && (bVar2 = (g4.b) h0Var.f24862c) != null) {
            d4.e eVarO3 = bVar2.o();
            this.Q = (d4.i) eVarO3;
            eVarO3.a(this);
            g(eVarO3);
        }
        if (h0Var == null || (bVar = (g4.b) h0Var.f24863d) == null) {
            return;
        }
        d4.e eVarO4 = bVar.o();
        this.S = (d4.i) eVarO4;
        eVarO4.a(this);
        g(eVarO4);
    }

    public static void t(String str, i iVar, Canvas canvas) {
        if (iVar.getColor() == 0) {
            return;
        }
        if (iVar.getStyle() == Paint.Style.STROKE && iVar.getStrokeWidth() == 0.0f) {
            return;
        }
        canvas.drawText(str, 0, str.length(), 0.0f, 0.0f, (Paint) iVar);
    }

    public static void u(Path path, i iVar, Canvas canvas) {
        if (iVar.getColor() == 0) {
            return;
        }
        if (iVar.getStyle() == Paint.Style.STROKE && iVar.getStrokeWidth() == 0.0f) {
            return;
        }
        canvas.drawPath(path, iVar);
    }

    @Override // i4.b, f4.f
    public final void e(fe.g gVar, Object obj) {
        super.e(gVar, obj);
        if (obj == a0.f22a) {
            t tVar = this.N;
            if (tVar != null) {
                p(tVar);
            }
            if (gVar == null) {
                this.N = null;
                return;
            }
            t tVar2 = new t(gVar, null);
            this.N = tVar2;
            tVar2.a(this);
            g(this.N);
            return;
        }
        if (obj == a0.f23b) {
            t tVar3 = this.P;
            if (tVar3 != null) {
                p(tVar3);
            }
            if (gVar == null) {
                this.P = null;
                return;
            }
            t tVar4 = new t(gVar, null);
            this.P = tVar4;
            tVar4.a(this);
            g(this.P);
            return;
        }
        if (obj == a0.f40s) {
            t tVar5 = this.R;
            if (tVar5 != null) {
                p(tVar5);
            }
            if (gVar == null) {
                this.R = null;
                return;
            }
            t tVar6 = new t(gVar, null);
            this.R = tVar6;
            tVar6.a(this);
            g(this.R);
            return;
        }
        if (obj == a0.f41t) {
            t tVar7 = this.T;
            if (tVar7 != null) {
                p(tVar7);
            }
            if (gVar == null) {
                this.T = null;
                return;
            }
            t tVar8 = new t(gVar, null);
            this.T = tVar8;
            tVar8.a(this);
            g(this.T);
            return;
        }
        if (obj == a0.F) {
            t tVar9 = this.U;
            if (tVar9 != null) {
                p(tVar9);
            }
            if (gVar == null) {
                this.U = null;
                return;
            }
            t tVar10 = new t(gVar, null);
            this.U = tVar10;
            tVar10.a(this);
            g(this.U);
            return;
        }
        if (obj != a0.M) {
            if (obj == a0.O) {
                r rVar = this.J;
                rVar.getClass();
                rVar.k(new q(new n4.b(), gVar, new f4.b()));
                return;
            }
            return;
        }
        t tVar11 = this.V;
        if (tVar11 != null) {
            p(tVar11);
        }
        if (gVar == null) {
            this.V = null;
            return;
        }
        t tVar12 = new t(gVar, null);
        this.V = tVar12;
        tVar12.a(this);
        g(this.V);
    }

    @Override // i4.b, c4.f
    public final void f(RectF rectF, Matrix matrix, boolean z2) {
        super.f(rectF, matrix, z2);
        a4.j jVar = this.L;
        rectF.set(0.0f, 0.0f, jVar.f93j.width(), jVar.f93j.height());
    }

    /* JADX WARN: Code duplicated, block: B:150:0x0420  */
    /* JADX WARN: Code duplicated, block: B:152:0x043a  */
    /* JADX WARN: Code duplicated, block: B:154:0x043e  */
    /* JADX WARN: Code duplicated, block: B:157:0x0442  */
    /* JADX WARN: Code duplicated, block: B:158:0x044a  */
    /* JADX WARN: Code duplicated, block: B:162:0x0464  */
    /* JADX WARN: Code duplicated, block: B:165:0x0473  */
    /* JADX WARN: Code duplicated, block: B:179:0x04ab  */
    /* JADX WARN: Code duplicated, block: B:182:0x04af A[LOOP:7: B:163:0x046d->B:182:0x04af, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:186:0x04c4  */
    /* JADX WARN: Code duplicated, block: B:189:0x04d3  */
    /* JADX WARN: Code duplicated, block: B:190:0x04d5  */
    /* JADX WARN: Code duplicated, block: B:192:0x04d8  */
    /* JADX WARN: Code duplicated, block: B:193:0x04e0  */
    /* JADX WARN: Code duplicated, block: B:195:0x04e9 A[LOOP:8: B:194:0x04e7->B:195:0x04e9, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:199:0x0509  */
    /* JADX WARN: Code duplicated, block: B:200:0x0510  */
    /* JADX WARN: Code duplicated, block: B:220:0x0539 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:224:0x04bb A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:225:0x04bd A[EDGE_INSN: B:225:0x04bd->B:184:0x04bd BREAK  A[LOOP:7: B:163:0x046d->B:182:0x04af], SYNTHETIC] */
    @Override // i4.b
    public final void k(Canvas canvas, Matrix matrix, int i6) {
        y1.a aVar;
        Typeface typefaceCreate;
        int i10;
        float fFloatValue;
        float fC;
        List listAsList;
        int size;
        int i11;
        String str;
        float length;
        int i12;
        int i13;
        int length2;
        int iCodePointAt;
        int iCharCount;
        List list;
        long j10;
        androidx.collection.d dVar;
        boolean z2;
        StringBuilder sb2;
        int iCharCount2;
        String str2;
        int iCodePointAt2;
        boolean z3;
        int i14;
        List list2;
        String str3;
        i iVar;
        float f10;
        float fFloatValue2;
        i iVar2;
        i iVar3;
        j jVar = this;
        canvas.save();
        x xVar = jVar.K;
        if (!(xVar.f133e.f90g.d() > 0)) {
            canvas.concat(matrix);
        }
        f4.b bVar = (f4.b) jVar.J.f();
        a4.j jVar2 = jVar.L;
        f4.c cVar = (f4.c) jVar2.f88e.get(bVar.f10309b);
        if (cVar == null) {
            canvas.restore();
            return;
        }
        t tVar = jVar.N;
        i iVar4 = jVar.F;
        if (tVar != null) {
            iVar4.setColor(((Integer) tVar.f()).intValue());
        } else {
            d4.e eVar = jVar.M;
            if (eVar != null) {
                iVar4.setColor(((Integer) eVar.f()).intValue());
            } else {
                iVar4.setColor(bVar.f10315h);
            }
        }
        t tVar2 = jVar.P;
        i iVar5 = jVar.G;
        if (tVar2 != null) {
            iVar5.setColor(((Integer) tVar2.f()).intValue());
        } else {
            d4.e eVar2 = jVar.O;
            if (eVar2 != null) {
                iVar5.setColor(((Integer) eVar2.f()).intValue());
            } else {
                iVar5.setColor(bVar.f10316i);
            }
        }
        d4.e eVar3 = jVar.w.f8329j;
        int iIntValue = ((eVar3 == null ? 100 : ((Integer) eVar3.f()).intValue()) * ScoverState.TYPE_NFC_SMART_COVER) / 100;
        iVar4.setAlpha(iIntValue);
        iVar5.setAlpha(iIntValue);
        t tVar3 = jVar.R;
        if (tVar3 != null) {
            iVar5.setStrokeWidth(((Float) tVar3.f()).floatValue());
        } else {
            d4.i iVar6 = jVar.Q;
            if (iVar6 != null) {
                iVar5.setStrokeWidth(((Float) iVar6.f()).floatValue());
            } else {
                iVar5.setStrokeWidth(m4.g.c() * bVar.f10317j * m4.g.d(matrix));
            }
        }
        boolean z9 = xVar.f133e.f90g.d() > 0;
        d4.i iVar7 = jVar.S;
        String str4 = cVar.f10320b;
        String str5 = cVar.f10319a;
        if (z9) {
            t tVar4 = jVar.U;
            float fFloatValue3 = (tVar4 != null ? ((Float) tVar4.f()).floatValue() : bVar.f10310c) / 100.0f;
            float fD = m4.g.d(matrix);
            String str6 = bVar.f10308a;
            float fC2 = m4.g.c() * bVar.f10313f;
            List listAsList2 = Arrays.asList(str6.replaceAll("\r\n", "\r").replaceAll(ParserConstants.NEW_LINE, "\r").split("\r"));
            int size2 = listAsList2.size();
            int i15 = 0;
            while (i15 < size2) {
                String str7 = (String) listAsList2.get(i15);
                List list3 = listAsList2;
                i iVar8 = iVar5;
                float fC3 = 0.0f;
                int i16 = 0;
                while (i16 < str7.length()) {
                    i iVar9 = iVar4;
                    x xVar2 = xVar;
                    f4.d dVar2 = (f4.d) jVar2.f90g.b(f4.d.a(str7.charAt(i16), str5, str4), null);
                    a4.j jVar3 = jVar2;
                    if (dVar2 != null) {
                        fC3 = (float) ((dVar2.f10323c * ((double) fFloatValue3) * ((double) m4.g.c()) * ((double) fD)) + ((double) fC3));
                    }
                    i16++;
                    jVar2 = jVar3;
                    i15 = i15;
                    iVar4 = iVar9;
                    xVar = xVar2;
                    str7 = str7;
                    fFloatValue3 = fFloatValue3;
                }
                x xVar3 = xVar;
                a4.j jVar4 = jVar2;
                float f11 = fFloatValue3;
                i iVar10 = iVar4;
                int i17 = i15;
                String str8 = str7;
                canvas.save();
                int i18 = bVar.f10311d;
                if (i18 == 0) {
                    throw null;
                }
                int i19 = i18 - 1;
                if (i19 == 1) {
                    canvas.translate(-fC3, 0.0f);
                } else if (i19 == 2) {
                    canvas.translate((-fC3) / 2.0f, 0.0f);
                }
                canvas.translate(0.0f, (i17 * fC2) - (((size2 - 1) * fC2) / 2.0f));
                int i20 = 0;
                while (i20 < str8.length()) {
                    String str9 = str8;
                    f4.d dVar3 = (f4.d) jVar4.f90g.b(f4.d.a(str9.charAt(i20), str5, str4), null);
                    if (dVar3 == null) {
                        jVar4 = jVar4;
                        i14 = size2;
                        str3 = str9;
                        iVar = iVar10;
                        xVar3 = xVar3;
                        f10 = f11;
                    } else {
                        HashMap map = jVar.H;
                        if (map.containsKey(dVar3)) {
                            list2 = (List) map.get(dVar3);
                            i14 = size2;
                        } else {
                            List list4 = dVar3.f10321a;
                            int size3 = list4.size();
                            ArrayList arrayList = new ArrayList(size3);
                            int i21 = 0;
                            while (i21 < size3) {
                                arrayList.add(new c4.e(xVar3, jVar, (m) list4.get(i21)));
                                i21++;
                                size2 = size2;
                                list4 = list4;
                                size3 = size3;
                            }
                            i14 = size2;
                            map.put(dVar3, arrayList);
                            list2 = arrayList;
                        }
                        int i22 = 0;
                        while (i22 < list2.size()) {
                            Path pathB = ((c4.e) list2.get(i22)).b();
                            pathB.computeBounds(jVar.D, false);
                            Matrix matrix2 = jVar.E;
                            matrix2.set(matrix);
                            List list5 = list2;
                            String str10 = str9;
                            matrix2.preTranslate(0.0f, (-bVar.f10314g) * m4.g.c());
                            float f12 = f11;
                            matrix2.preScale(f12, f12);
                            pathB.transform(matrix2);
                            if (bVar.f10318k) {
                                iVar3 = iVar10;
                                u(pathB, iVar3, canvas);
                                iVar2 = iVar8;
                                u(pathB, iVar2, canvas);
                            } else {
                                iVar2 = iVar8;
                                iVar3 = iVar10;
                                u(pathB, iVar2, canvas);
                                u(pathB, iVar3, canvas);
                            }
                            i22++;
                            f11 = f12;
                            iVar10 = iVar3;
                            iVar8 = iVar2;
                            list2 = list5;
                            str9 = str10;
                        }
                        str3 = str9;
                        iVar = iVar10;
                        f10 = f11;
                        float fC4 = m4.g.c() * ((float) dVar3.f10323c) * f10 * fD;
                        float f13 = bVar.f10312e / 10.0f;
                        t tVar5 = jVar.T;
                        if (tVar5 != null) {
                            fFloatValue2 = ((Float) tVar5.f()).floatValue();
                        } else {
                            if (iVar7 != null) {
                                fFloatValue2 = ((Float) iVar7.f()).floatValue();
                            }
                            canvas.translate((f13 * fD) + fC4, 0.0f);
                        }
                        f13 += fFloatValue2;
                        canvas.translate((f13 * fD) + fC4, 0.0f);
                    }
                    i20++;
                    f11 = f10;
                    iVar10 = iVar;
                    xVar3 = xVar3;
                    jVar4 = jVar4;
                    size2 = i14;
                    str8 = str3;
                }
                a4.j jVar5 = jVar4;
                fFloatValue3 = f11;
                canvas.restore();
                int i23 = i17 + 1;
                iVar4 = iVar10;
                listAsList2 = list3;
                iVar5 = iVar8;
                jVar2 = jVar5;
                size2 = size2;
                i15 = i23;
                xVar = xVar3;
            }
        } else {
            t tVar6 = jVar.V;
            if (tVar6 == null || (typefaceCreate = (Typeface) tVar6.f()) == null) {
                if (xVar.getCallback() == null) {
                    aVar = null;
                } else {
                    if (xVar.f141o == null) {
                        xVar.f141o = new y1.a(xVar.getCallback());
                    }
                    aVar = xVar.f141o;
                }
                if (aVar != null) {
                    n nVar = (n) aVar.f25910a;
                    nVar.f587h = str5;
                    nVar.f588i = str4;
                    Map map2 = (Map) aVar.f25911b;
                    Typeface typeface = (Typeface) map2.get(nVar);
                    if (typeface != null) {
                        typefaceCreate = typeface;
                    } else {
                        Map map3 = (Map) aVar.f25912c;
                        Typeface typefaceCreateFromAsset = (Typeface) map3.get(str5);
                        if (typefaceCreateFromAsset == null) {
                            android.support.v4.media.e.w(aVar.f25914e);
                            android.support.v4.media.e.w(aVar.f25914e);
                            typefaceCreateFromAsset = Typeface.createFromAsset((AssetManager) aVar.f25913d, "fonts/" + str5 + ((String) aVar.f25915f));
                            map3.put(str5, typefaceCreateFromAsset);
                        }
                        boolean zContains = str4.contains("Italic");
                        boolean zContains2 = str4.contains("Bold");
                        if (zContains && zContains2) {
                            i10 = 3;
                        } else if (zContains) {
                            i10 = 2;
                        } else {
                            i10 = zContains2 ? 1 : 0;
                        }
                        typefaceCreate = typefaceCreateFromAsset.getStyle() == i10 ? typefaceCreateFromAsset : Typeface.create(typefaceCreateFromAsset, i10);
                        map2.put(nVar, typefaceCreate);
                    }
                } else {
                    typefaceCreate = null;
                }
                if (typefaceCreate == null) {
                    typefaceCreate = null;
                }
            }
            if (typefaceCreate != null) {
                String str11 = bVar.f10308a;
                iVar4.setTypeface(typefaceCreate);
                t tVar7 = jVar.U;
                float fFloatValue4 = tVar7 != null ? ((Float) tVar7.f()).floatValue() : bVar.f10310c;
                iVar4.setTextSize(m4.g.c() * fFloatValue4);
                iVar5.setTypeface(iVar4.getTypeface());
                iVar5.setTextSize(iVar4.getTextSize());
                float fC5 = m4.g.c() * bVar.f10313f;
                float f14 = bVar.f10312e / 10.0f;
                t tVar8 = jVar.T;
                if (tVar8 != null) {
                    fFloatValue = ((Float) tVar8.f()).floatValue();
                } else {
                    if (iVar7 != null) {
                        fFloatValue = ((Float) iVar7.f()).floatValue();
                    }
                    fC = ((m4.g.c() * f14) * fFloatValue4) / 100.0f;
                    listAsList = Arrays.asList(str11.replaceAll("\r\n", "\r").replaceAll(ParserConstants.NEW_LINE, "\r").split("\r"));
                    size = listAsList.size();
                    i11 = 0;
                    while (i11 < size) {
                        str = (String) listAsList.get(i11);
                        length = ((str.length() - 1) * fC) + iVar5.measureText(str);
                        canvas.save();
                        i12 = bVar.f10311d;
                        if (i12 != 0) {
                            throw null;
                        }
                        i13 = i12 - 1;
                        if (i13 != 1) {
                            canvas.translate(-length, 0.0f);
                        } else if (i13 == 2) {
                            canvas.translate((-length) / 2.0f, 0.0f);
                        }
                        canvas.translate(0.0f, (i11 * fC5) - (((size - 1) * fC5) / 2.0f));
                        length2 = 0;
                        while (length2 < str.length()) {
                            iCodePointAt = str.codePointAt(length2);
                            iCharCount = Character.charCount(iCodePointAt) + length2;
                            while (true) {
                                if (iCharCount < str.length()) {
                                    list = listAsList;
                                    break;
                                }
                                iCodePointAt2 = str.codePointAt(iCharCount);
                                list = listAsList;
                                if (Character.getType(iCodePointAt2) != 16 || Character.getType(iCodePointAt2) == 27 || Character.getType(iCodePointAt2) == 6 || Character.getType(iCodePointAt2) == 28 || Character.getType(iCodePointAt2) == 8 || Character.getType(iCodePointAt2) == 19) {
                                    z3 = true;
                                } else {
                                    z3 = false;
                                }
                                if (!z3) {
                                    break;
                                }
                                iCharCount += Character.charCount(iCodePointAt2);
                                iCodePointAt = (iCodePointAt * 31) + iCodePointAt2;
                                listAsList = list;
                            }
                            j10 = iCodePointAt;
                            dVar = jVar.I;
                            if (dVar.f1411e) {
                                dVar.c();
                            }
                            int i24 = size;
                            if (k9.c.g(dVar.f1412h, dVar.f1414j, j10) >= 0) {
                                z2 = true;
                            } else {
                                z2 = false;
                            }
                            if (z2) {
                                str2 = (String) dVar.d(null, j10);
                            } else {
                                sb2 = jVar.C;
                                sb2.setLength(0);
                                iCharCount2 = length2;
                                while (iCharCount2 < iCharCount) {
                                    int iCodePointAt3 = str.codePointAt(iCharCount2);
                                    sb2.appendCodePoint(iCodePointAt3);
                                    iCharCount2 += Character.charCount(iCodePointAt3);
                                }
                                String string = sb2.toString();
                                dVar.e(string, j10);
                                str2 = string;
                            }
                            length2 += str2.length();
                            if (bVar.f10318k) {
                                t(str2, iVar4, canvas);
                                t(str2, iVar5, canvas);
                            } else {
                                t(str2, iVar5, canvas);
                                t(str2, iVar4, canvas);
                            }
                            canvas.translate(iVar4.measureText(str2) + fC, 0.0f);
                            jVar = this;
                            listAsList = list;
                            size = i24;
                        }
                        canvas.restore();
                        i11++;
                        jVar = this;
                        listAsList = listAsList;
                    }
                }
                f14 += fFloatValue;
                fC = ((m4.g.c() * f14) * fFloatValue4) / 100.0f;
                listAsList = Arrays.asList(str11.replaceAll("\r\n", "\r").replaceAll(ParserConstants.NEW_LINE, "\r").split("\r"));
                size = listAsList.size();
                i11 = 0;
                while (i11 < size) {
                    str = (String) listAsList.get(i11);
                    length = ((str.length() - 1) * fC) + iVar5.measureText(str);
                    canvas.save();
                    i12 = bVar.f10311d;
                    if (i12 != 0) {
                        throw null;
                    }
                    i13 = i12 - 1;
                    if (i13 != 1) {
                        canvas.translate(-length, 0.0f);
                    } else if (i13 == 2) {
                        canvas.translate((-length) / 2.0f, 0.0f);
                    }
                    canvas.translate(0.0f, (i11 * fC5) - (((size - 1) * fC5) / 2.0f));
                    length2 = 0;
                    while (length2 < str.length()) {
                        iCodePointAt = str.codePointAt(length2);
                        iCharCount = Character.charCount(iCodePointAt) + length2;
                        while (true) {
                            if (iCharCount < str.length()) {
                                list = listAsList;
                                break;
                            }
                            iCodePointAt2 = str.codePointAt(iCharCount);
                            list = listAsList;
                            if (Character.getType(iCodePointAt2) != 16) {
                                z3 = true;
                            } else {
                                z3 = true;
                            }
                            if (!z3) {
                                break;
                                break;
                            } else {
                                iCharCount += Character.charCount(iCodePointAt2);
                                iCodePointAt = (iCodePointAt * 31) + iCodePointAt2;
                                listAsList = list;
                            }
                        }
                        j10 = iCodePointAt;
                        dVar = jVar.I;
                        if (dVar.f1411e) {
                            dVar.c();
                        }
                        int i25 = size;
                        if (k9.c.g(dVar.f1412h, dVar.f1414j, j10) >= 0) {
                            z2 = true;
                        } else {
                            z2 = false;
                        }
                        if (z2) {
                            str2 = (String) dVar.d(null, j10);
                        } else {
                            sb2 = jVar.C;
                            sb2.setLength(0);
                            iCharCount2 = length2;
                            while (iCharCount2 < iCharCount) {
                                int iCodePointAt4 = str.codePointAt(iCharCount2);
                                sb2.appendCodePoint(iCodePointAt4);
                                iCharCount2 += Character.charCount(iCodePointAt4);
                            }
                            String string2 = sb2.toString();
                            dVar.e(string2, j10);
                            str2 = string2;
                        }
                        length2 += str2.length();
                        if (bVar.f10318k) {
                            t(str2, iVar4, canvas);
                            t(str2, iVar5, canvas);
                        } else {
                            t(str2, iVar5, canvas);
                            t(str2, iVar4, canvas);
                        }
                        canvas.translate(iVar4.measureText(str2) + fC, 0.0f);
                        jVar = this;
                        listAsList = list;
                        size = i25;
                    }
                    canvas.restore();
                    i11++;
                    jVar = this;
                    listAsList = listAsList;
                }
            }
        }
        canvas.restore();
    }
}
