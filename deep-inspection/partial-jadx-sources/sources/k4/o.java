package k4;

import android.graphics.Color;
import android.graphics.PointF;
import androidx.appcompat.widget.b3;
import com.honeyspace.common.constants.ParserConstants;
import com.samsung.android.sdk.cover.ScoverState;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public abstract class o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final android.support.v4.media.n f16097a = android.support.v4.media.n.m("x", ParserConstants.ATTR_Y);

    public static int a(l4.b bVar) {
        bVar.N();
        int iC0 = (int) (bVar.c0() * 255.0d);
        int iC1 = (int) (bVar.c0() * 255.0d);
        int iC2 = (int) (bVar.c0() * 255.0d);
        while (bVar.a0()) {
            bVar.j0();
        }
        bVar.Y();
        return Color.argb(ScoverState.TYPE_NFC_SMART_COVER, iC0, iC1, iC2);
    }

    public static PointF b(l4.b bVar, float f10) {
        int iG = b3.g(bVar.f0());
        if (iG == 0) {
            bVar.N();
            float fC0 = (float) bVar.c0();
            float fC1 = (float) bVar.c0();
            while (bVar.f0() != 2) {
                bVar.j0();
            }
            bVar.Y();
            return new PointF(fC0 * f10, fC1 * f10);
        }
        if (iG != 2) {
            if (iG != 6) {
                throw new IllegalArgumentException("Unknown point starts with ".concat(i4.e.z(bVar.f0())));
            }
            float fC2 = (float) bVar.c0();
            float fC3 = (float) bVar.c0();
            while (bVar.a0()) {
                bVar.j0();
            }
            return new PointF(fC2 * f10, fC3 * f10);
        }
        bVar.U();
        float fD = 0.0f;
        float fD2 = 0.0f;
        while (bVar.a0()) {
            int iH0 = bVar.h0(f16097a);
            if (iH0 == 0) {
                fD = d(bVar);
            } else if (iH0 != 1) {
                bVar.i0();
                bVar.j0();
            } else {
                fD2 = d(bVar);
            }
        }
        bVar.Z();
        return new PointF(fD * f10, fD2 * f10);
    }

    public static ArrayList c(l4.b bVar, float f10) {
        ArrayList arrayList = new ArrayList();
        bVar.N();
        while (bVar.f0() == 1) {
            bVar.N();
            arrayList.add(b(bVar, f10));
            bVar.Y();
        }
        bVar.Y();
        return arrayList;
    }

    public static float d(l4.b bVar) {
        int iF0 = bVar.f0();
        int iG = b3.g(iF0);
        if (iG != 0) {
            if (iG == 6) {
                return (float) bVar.c0();
            }
            throw new IllegalArgumentException("Unknown value for token of type ".concat(i4.e.z(iF0)));
        }
        bVar.N();
        float fC0 = (float) bVar.c0();
        while (bVar.a0()) {
            bVar.j0();
        }
        bVar.Y();
        return fC0;
    }
}
