package com.google.api.client.json.jackson2;

import android.support.v4.media.e;
import com.google.api.client.json.JsonParser;
import com.google.api.client.json.JsonToken;
import j5.g;
import j5.i;
import j5.l;
import java.math.BigDecimal;
import java.math.BigInteger;
import k5.b;

/* JADX INFO: loaded from: classes.dex */
final class JacksonParser extends JsonParser {
    private final JacksonFactory factory;
    private final i parser;

    public JacksonParser(JacksonFactory jacksonFactory, i iVar) {
        this.factory = jacksonFactory;
        this.parser = iVar;
    }

    @Override // com.google.api.client.json.JsonParser, java.io.Closeable, java.lang.AutoCloseable
    public void close() {
        ((b) this.parser).close();
    }

    @Override // com.google.api.client.json.JsonParser
    public BigInteger getBigIntegerValue() {
        b bVar = (b) this.parser;
        int i6 = bVar.f16133u;
        if ((i6 & 4) == 0) {
            if (i6 == 0) {
                bVar.j0(4);
            }
            int i10 = bVar.f16133u;
            if ((i10 & 4) == 0) {
                if ((i10 & 16) != 0) {
                    bVar.f16136y = bVar.f16137z.toBigInteger();
                } else if ((i10 & 2) != 0) {
                    bVar.f16136y = BigInteger.valueOf(bVar.w);
                } else if ((i10 & 1) != 0) {
                    bVar.f16136y = BigInteger.valueOf(bVar.f16134v);
                } else {
                    if ((i10 & 8) == 0) {
                        p5.i.a();
                        throw null;
                    }
                    bVar.f16136y = BigDecimal.valueOf(bVar.f16135x).toBigInteger();
                }
                bVar.f16133u |= 4;
            }
        }
        return bVar.f16136y;
    }

    @Override // com.google.api.client.json.JsonParser
    public byte getByteValue() throws g {
        i iVar = this.parser;
        int iY = iVar.Y();
        if (iY >= -128 && iY <= 255) {
            return (byte) iY;
        }
        throw new g(iVar, "Numeric value (" + iVar.Z() + ") out of range of Java byte");
    }

    @Override // com.google.api.client.json.JsonParser
    public String getCurrentName() {
        n5.b bVar;
        b bVar2 = (b) this.parser;
        l lVar = bVar2.f16120h;
        return ((lVar == l.START_OBJECT || lVar == l.START_ARRAY) && (bVar = bVar2.f16130r.f18062c) != null) ? bVar.f18065f : bVar2.f16130r.f18065f;
    }

    @Override // com.google.api.client.json.JsonParser
    public JsonToken getCurrentToken() {
        return JacksonFactory.convert(((b) this.parser).f16120h);
    }

    @Override // com.google.api.client.json.JsonParser
    public BigDecimal getDecimalValue() {
        b bVar = (b) this.parser;
        int i6 = bVar.f16133u;
        if ((i6 & 16) == 0) {
            if (i6 == 0) {
                bVar.j0(16);
            }
            int i10 = bVar.f16133u;
            if ((i10 & 16) == 0) {
                if ((i10 & 8) != 0) {
                    String strZ = bVar.Z();
                    String str = m5.g.f17460a;
                    try {
                        bVar.f16137z = new BigDecimal(strZ);
                    } catch (NumberFormatException unused) {
                        throw new NumberFormatException(e.r("Value \"", strZ, "\" can not be represented as BigDecimal"));
                    }
                } else if ((i10 & 4) != 0) {
                    bVar.f16137z = new BigDecimal(bVar.f16136y);
                } else if ((i10 & 2) != 0) {
                    bVar.f16137z = BigDecimal.valueOf(bVar.w);
                } else {
                    if ((i10 & 1) == 0) {
                        p5.i.a();
                        throw null;
                    }
                    bVar.f16137z = BigDecimal.valueOf(bVar.f16134v);
                }
                bVar.f16133u |= 16;
            }
        }
        return bVar.f16137z;
    }

    @Override // com.google.api.client.json.JsonParser
    public double getDoubleValue() {
        return this.parser.U();
    }

    @Override // com.google.api.client.json.JsonParser
    public float getFloatValue() {
        return (float) ((b) this.parser).U();
    }

    @Override // com.google.api.client.json.JsonParser
    public int getIntValue() {
        return this.parser.Y();
    }

    @Override // com.google.api.client.json.JsonParser
    public long getLongValue() {
        b bVar = (b) this.parser;
        int i6 = bVar.f16133u;
        if ((i6 & 2) == 0) {
            if (i6 == 0) {
                bVar.j0(2);
            }
            int i10 = bVar.f16133u;
            if ((i10 & 2) == 0) {
                if ((i10 & 1) != 0) {
                    bVar.w = bVar.f16134v;
                } else if ((i10 & 4) != 0) {
                    if (b.F.compareTo(bVar.f16136y) > 0 || b.G.compareTo(bVar.f16136y) < 0) {
                        bVar.x0();
                        throw null;
                    }
                    bVar.w = bVar.f16136y.longValue();
                } else if ((i10 & 8) != 0) {
                    double d3 = bVar.f16135x;
                    if (d3 < -9.223372036854776E18d || d3 > 9.223372036854776E18d) {
                        bVar.x0();
                        throw null;
                    }
                    bVar.w = (long) d3;
                } else {
                    if ((i10 & 16) == 0) {
                        p5.i.a();
                        throw null;
                    }
                    if (b.H.compareTo(bVar.f16137z) > 0 || b.I.compareTo(bVar.f16137z) < 0) {
                        bVar.x0();
                        throw null;
                    }
                    bVar.w = bVar.f16137z.longValue();
                }
                bVar.f16133u |= 2;
            }
        }
        return bVar.w;
    }

    @Override // com.google.api.client.json.JsonParser
    public short getShortValue() throws g {
        i iVar = this.parser;
        int iY = iVar.Y();
        if (iY >= -32768 && iY <= 32767) {
            return (short) iY;
        }
        throw new g(iVar, "Numeric value (" + iVar.Z() + ") out of range of Java short");
    }

    @Override // com.google.api.client.json.JsonParser
    public String getText() {
        return this.parser.Z();
    }

    @Override // com.google.api.client.json.JsonParser
    public JsonToken nextToken() {
        return JacksonFactory.convert(this.parser.b0());
    }

    @Override // com.google.api.client.json.JsonParser
    public JsonParser skipChildren() throws g {
        b bVar = (b) this.parser;
        l lVar = bVar.f16120h;
        if (lVar == l.START_OBJECT || lVar == l.START_ARRAY) {
            int i6 = 1;
            while (true) {
                l lVarB0 = bVar.b0();
                if (lVarB0 == null) {
                    bVar.f0();
                    break;
                }
                if (lVarB0.f14855k) {
                    i6++;
                } else if (lVarB0.f14856l) {
                    i6--;
                    if (i6 == 0) {
                        break;
                    }
                } else if (lVarB0 == l.NOT_AVAILABLE) {
                    throw new g(bVar, String.format("Not enough content available for `skipChildren()`: non-blocking parser? (%s)", bVar.getClass().getName()));
                }
            }
        }
        return this;
    }

    @Override // com.google.api.client.json.JsonParser
    public JacksonFactory getFactory() {
        return this.factory;
    }
}
