package w8;

import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HoneyPositionData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.database.field.ItemType;
import j8.j0;
import java.lang.reflect.InvocationTargetException;

/* JADX INFO: loaded from: classes.dex */
public final class y {
    public static int a(ContainerType containerType) {
        gi.k.m(containerType, "value");
        return containerType.getValue();
    }

    public static int b(DisplayType displayType) {
        gi.k.m(displayType, "value");
        return displayType.getValue();
    }

    public static String c(HoneyPositionData honeyPositionData) throws IllegalAccessException, InvocationTargetException {
        gi.k.m(honeyPositionData, "positionData");
        kn.a aVar = kn.b.f16570b;
        gn.b bVarY = uh.a.Y(aVar.f16571a.f17330k, kotlin.jvm.internal.a0.c(HoneyPositionData.class));
        StringBuilder sb2 = new StringBuilder();
        ln.p pVar = ln.p.OBJ;
        ln.m[] mVarArr = new ln.m[ln.p.values().length];
        gi.k.m(pVar, "mode");
        new ln.m(new ln.k(sb2, aVar), aVar, pVar, mVarArr).l(bVarY, honeyPositionData);
        String string = sb2.toString();
        gi.k.l(string, "result.toString()");
        return string;
    }

    public static HoneyPositionData d(String str) throws IllegalAccessException, InvocationTargetException {
        boolean z2;
        gi.k.m(str, "positionData");
        j0 j0Var = j0.f15016m;
        kn.a aVar = kn.b.f16570b;
        gi.k.m(aVar, "from");
        kn.g gVar = new kn.g(aVar.f16571a);
        j0Var.invoke(gVar);
        if (gVar.f16585h && !gi.k.d(gVar.f16586i, SALogging.Constants.Detail.KEY_TYPE)) {
            throw new IllegalArgumentException("Class discriminator should not be specified when array polymorphism is specified".toString());
        }
        boolean z3 = gVar.f16582e;
        String str2 = gVar.f16583f;
        if (z3) {
            if (!gi.k.d(str2, "    ")) {
                int i6 = 0;
                while (true) {
                    if (i6 >= str2.length()) {
                        z2 = true;
                        break;
                    }
                    char cCharAt = str2.charAt(i6);
                    if (!(cCharAt == ' ' || cCharAt == '\t' || cCharAt == '\r' || cCharAt == '\n')) {
                        z2 = false;
                        break;
                    }
                    i6++;
                }
                if (!z2) {
                    throw new IllegalArgumentException("Only whitespace, tab, newline and carriage return are allowed as pretty print symbols. Had ".concat(str2).toString());
                }
            }
        } else if (!gi.k.d(str2, "    ")) {
            throw new IllegalArgumentException("Indent should not be specified when default printing mode is used".toString());
        }
        ln.c cVar = new ln.c(gVar.f16578a, gVar.f16579b, gVar.f16580c, gVar.f16581d, gVar.f16582e, gVar.f16583f, gVar.f16584g, gVar.f16585h, gVar.f16586i, gVar.f16587j, gVar.f16588k);
        kn.l lVar = new kn.l(cVar);
        gn.b bVarY = uh.a.Y(cVar.f17330k, kotlin.jvm.internal.a0.c(HoneyPositionData.class));
        ln.f fVar = new ln.f(str);
        Object objJ = t5.f.j(new ln.j(lVar, ln.p.OBJ, fVar), bVarY);
        if (fVar.f17332b == 12) {
            return (HoneyPositionData) objJ;
        }
        throw new IllegalStateException(("Reader has not consumed the whole input: " + fVar).toString());
    }

    public static ContainerType e(int i6) {
        return ContainerType.Companion.getType(i6);
    }

    public static DisplayType f(int i6) {
        return DisplayType.Companion.getType(i6);
    }

    public static HiddenType g(int i6) {
        return HiddenType.Companion.getType(i6);
    }

    public static ItemType h(String str) {
        gi.k.m(str, "value");
        return ItemType.Companion.getType(str);
    }
}
