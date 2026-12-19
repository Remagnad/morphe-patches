package com.google.gson;

import java.io.IOException;
import java.math.BigDecimal;

/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX WARN: Unknown enum class pattern. Please report as an issue! */
/* JADX INFO: loaded from: classes.dex */
public abstract class y implements z {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final u f5802e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final v f5803h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final /* synthetic */ y[] f5804i;

    static {
        u uVar = new u();
        f5802e = uVar;
        v vVar = new v();
        f5803h = vVar;
        f5804i = new y[]{uVar, vVar, new y() { // from class: com.google.gson.w
            @Override // com.google.gson.z
            public final Number a(c8.a aVar) throws IOException {
                String strP0 = aVar.p0();
                try {
                    return Long.valueOf(Long.parseLong(strP0));
                } catch (NumberFormatException unused) {
                    try {
                        Double dValueOf = Double.valueOf(strP0);
                        if ((!dValueOf.isInfinite() && !dValueOf.isNaN()) || aVar.f4145h) {
                            return dValueOf;
                        }
                        throw new c8.c("JSON forbids NaN and infinities: " + dValueOf + "; at path " + aVar.d0(true));
                    } catch (NumberFormatException e3) {
                        StringBuilder sbT = android.support.v4.media.e.t("Cannot parse ", strP0, "; at path ");
                        sbT.append(aVar.d0(true));
                        throw new androidx.fragment.app.y(sbT.toString(), e3);
                    }
                }
            }
        }, new y() { // from class: com.google.gson.x
            @Override // com.google.gson.z
            public final Number a(c8.a aVar) throws IOException {
                String strP0 = aVar.p0();
                try {
                    return new BigDecimal(strP0);
                } catch (NumberFormatException e3) {
                    StringBuilder sbT = android.support.v4.media.e.t("Cannot parse ", strP0, "; at path ");
                    sbT.append(aVar.d0(true));
                    throw new androidx.fragment.app.y(sbT.toString(), e3);
                }
            }
        }};
    }

    public y(String str, int i6) {
        super(str, i6);
    }

    public static y valueOf(String str) {
        return (y) Enum.valueOf(y.class, str);
    }

    public static y[] values() {
        return (y[]) f5804i.clone();
    }
}
