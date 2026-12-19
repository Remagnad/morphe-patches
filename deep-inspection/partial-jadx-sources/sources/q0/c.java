package q0;

import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.graphics.LinearGradient;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.graphics.SweepGradient;
import android.util.AttributeSet;
import android.util.Xml;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.SALogging;
import java.net.ProtocolException;
import java.util.ArrayList;
import nn.u;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f20458a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f20459b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object f20460c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Object f20461d;

    public c(String str, int i6) {
        this.f20458a = 1;
        this.f20460c = str;
        this.f20461d = new c6.e[i6];
        this.f20459b = 0;
    }

    public static c c(Resources resources, int i6, Resources.Theme theme) {
        int next;
        float f10;
        float f11;
        Shader radialGradient;
        Shader.TileMode tileMode;
        Shader.TileMode tileMode2;
        XmlResourceParser xml = resources.getXml(i6);
        AttributeSet attributeSetAsAttributeSet = Xml.asAttributeSet(xml);
        do {
            next = xml.next();
            if (next == 2) {
                break;
            }
        } while (next != 1);
        if (next != 2) {
            throw new XmlPullParserException("No start tag found");
        }
        String name = xml.getName();
        name.getClass();
        if (!name.equals("gradient")) {
            if (name.equals("selector")) {
                ColorStateList colorStateListB = b.b(resources, xml, attributeSetAsAttributeSet, theme);
                return new c((Shader) null, colorStateListB, colorStateListB.getDefaultColor());
            }
            throw new XmlPullParserException(xml.getPositionDescription() + ": unsupported complex color tag " + name);
        }
        String name2 = xml.getName();
        if (!name2.equals("gradient")) {
            throw new XmlPullParserException(xml.getPositionDescription() + ": invalid gradient color tag " + name2);
        }
        TypedArray typedArrayX0 = k9.c.x0(resources, theme, attributeSetAsAttributeSet, l0.a.f16639d);
        float fX = k9.c.X(typedArrayX0, xml, "startX", 8, 0.0f);
        float fX2 = k9.c.X(typedArrayX0, xml, "startY", 9, 0.0f);
        float fX3 = k9.c.X(typedArrayX0, xml, "endX", 10, 0.0f);
        float fX4 = k9.c.X(typedArrayX0, xml, "endY", 11, 0.0f);
        float fX5 = k9.c.X(typedArrayX0, xml, "centerX", 3, 0.0f);
        float fX6 = k9.c.X(typedArrayX0, xml, "centerY", 4, 0.0f);
        int iY = k9.c.Y(typedArrayX0, xml, SALogging.Constants.Detail.KEY_TYPE, 2, 0);
        int color = !k9.c.h0(xml, "startColor") ? 0 : typedArrayX0.getColor(0, 0);
        boolean zH0 = k9.c.h0(xml, "centerColor");
        int color2 = !k9.c.h0(xml, "centerColor") ? 0 : typedArrayX0.getColor(7, 0);
        int color3 = !k9.c.h0(xml, "endColor") ? 0 : typedArrayX0.getColor(1, 0);
        int iY2 = k9.c.Y(typedArrayX0, xml, "tileMode", 6, 0);
        float fX7 = k9.c.X(typedArrayX0, xml, "gradientRadius", 5, 0.0f);
        typedArrayX0.recycle();
        int depth = xml.getDepth() + 1;
        ArrayList arrayList = new ArrayList(20);
        ArrayList arrayList2 = new ArrayList(20);
        while (true) {
            int next2 = xml.next();
            f10 = fX3;
            if (next2 == 1) {
                f11 = fX2;
                break;
            }
            int depth2 = xml.getDepth();
            f11 = fX2;
            if (depth2 < depth && next2 == 3) {
                break;
            }
            if (next2 == 2 && depth2 <= depth && xml.getName().equals(ParserConstants.TAG_ITEM)) {
                TypedArray typedArrayX1 = k9.c.x0(resources, theme, attributeSetAsAttributeSet, l0.a.f16640e);
                boolean zHasValue = typedArrayX1.hasValue(0);
                boolean zHasValue2 = typedArrayX1.hasValue(1);
                if (!zHasValue || !zHasValue2) {
                    throw new XmlPullParserException(xml.getPositionDescription() + ": <item> tag requires a 'color' attribute and a 'offset' attribute!");
                }
                int color4 = typedArrayX1.getColor(0, 0);
                float f12 = typedArrayX1.getFloat(1, 0.0f);
                typedArrayX1.recycle();
                arrayList2.add(Integer.valueOf(color4));
                arrayList.add(Float.valueOf(f12));
            }
            fX3 = f10;
            fX2 = f11;
        }
        android.support.v4.media.n nVar = arrayList2.size() > 0 ? new android.support.v4.media.n(arrayList2, arrayList) : null;
        if (nVar == null) {
            nVar = zH0 ? new android.support.v4.media.n(color, color2, color3) : new android.support.v4.media.n(color, color3);
        }
        if (iY != 1) {
            if (iY != 2) {
                int[] iArr = (int[]) nVar.f587h;
                float[] fArr = (float[]) nVar.f588i;
                if (iY2 != 1) {
                    tileMode2 = iY2 != 2 ? Shader.TileMode.CLAMP : Shader.TileMode.MIRROR;
                } else {
                    tileMode2 = Shader.TileMode.REPEAT;
                }
                radialGradient = new LinearGradient(fX, f11, f10, fX4, iArr, fArr, tileMode2);
            } else {
                radialGradient = new SweepGradient(fX5, fX6, (int[]) nVar.f587h, (float[]) nVar.f588i);
            }
        } else {
            if (fX7 <= 0.0f) {
                throw new XmlPullParserException("<gradient> tag requires 'gradientRadius' attribute with radial type");
            }
            int[] iArr2 = (int[]) nVar.f587h;
            float[] fArr2 = (float[]) nVar.f588i;
            if (iY2 != 1) {
                tileMode = iY2 != 2 ? Shader.TileMode.CLAMP : Shader.TileMode.MIRROR;
            } else {
                tileMode = Shader.TileMode.REPEAT;
            }
            radialGradient = new RadialGradient(fX5, fX6, fX7, iArr2, fArr2, tileMode);
        }
        return new c(radialGradient, (ColorStateList) null, 0);
    }

    public static c g(String str) throws ProtocolException {
        int i6;
        String strSubstring;
        boolean zStartsWith = str.startsWith("HTTP/1.");
        u uVar = u.HTTP_1_0;
        if (zStartsWith) {
            i6 = 9;
            if (str.length() < 9 || str.charAt(8) != ' ') {
                throw new ProtocolException("Unexpected status line: ".concat(str));
            }
            int iCharAt = str.charAt(7) - '0';
            if (iCharAt != 0) {
                if (iCharAt != 1) {
                    throw new ProtocolException("Unexpected status line: ".concat(str));
                }
                uVar = u.HTTP_1_1;
            }
        } else {
            if (!str.startsWith("ICY ")) {
                throw new ProtocolException("Unexpected status line: ".concat(str));
            }
            i6 = 4;
        }
        int i10 = i6 + 3;
        if (str.length() < i10) {
            throw new ProtocolException("Unexpected status line: ".concat(str));
        }
        try {
            int i11 = Integer.parseInt(str.substring(i6, i10));
            if (str.length() <= i10) {
                strSubstring = "";
            } else {
                if (str.charAt(i10) != ' ') {
                    throw new ProtocolException("Unexpected status line: ".concat(str));
                }
                strSubstring = str.substring(i6 + 4);
            }
            return new c(uVar, i11, strSubstring);
        } catch (NumberFormatException unused) {
            throw new ProtocolException("Unexpected status line: ".concat(str));
        }
    }

    public final void a(String str) {
        d(str, 0, 0.0f);
    }

    public final void b(int i6, String str) {
        d(str, 2, i6);
    }

    public final void d(String str, int i6, float f10) {
        int i10 = this.f20459b;
        c6.e[] eVarArr = (c6.e[]) this.f20461d;
        int length = eVarArr.length;
        int i11 = i10 + length;
        int i12 = (i11 - 1) % length;
        int i13 = (i11 - 2) % length;
        c6.e eVar = eVarArr[i12];
        boolean z2 = false;
        if (eVar != null && eVar.f4131e == i6 && eVar.f4132h.equals(str)) {
            c6.e eVar2 = eVarArr[i13];
            if (eVar2 != null && eVar2.f4131e == i6 && eVar2.f4132h.equals(str)) {
                z2 = true;
            }
            if (z2) {
                c6.e eVar3 = eVarArr[i12];
                eVar3.f4131e = i6;
                eVar3.f4132h = str;
                System.currentTimeMillis();
                eVarArr[i13].getClass();
                return;
            }
        }
        int i14 = this.f20459b;
        if (eVarArr[i14] == null) {
            eVarArr[i14] = new c6.e();
        }
        c6.e eVar4 = eVarArr[i14];
        eVar4.f4131e = i6;
        eVar4.f4132h = str;
        System.currentTimeMillis();
        this.f20459b = (this.f20459b + 1) % eVarArr.length;
    }

    public final boolean e() {
        if (((Shader) this.f20460c) == null) {
            Object obj = this.f20461d;
            if (((ColorStateList) obj) != null && ((ColorStateList) obj).isStateful()) {
                return true;
            }
        }
        return false;
    }

    public final boolean f(int[] iArr) {
        if (e()) {
            ColorStateList colorStateList = (ColorStateList) this.f20461d;
            int colorForState = colorStateList.getColorForState(iArr, colorStateList.getDefaultColor());
            if (colorForState != this.f20459b) {
                this.f20459b = colorForState;
                return true;
            }
        }
        return false;
    }

    public final String toString() {
        switch (this.f20458a) {
            case 2:
                StringBuilder sb2 = new StringBuilder();
                sb2.append(((u) this.f20460c) == u.HTTP_1_0 ? "HTTP/1.0" : "HTTP/1.1");
                sb2.append(' ');
                sb2.append(this.f20459b);
                String str = (String) this.f20461d;
                if (str != null) {
                    sb2.append(' ');
                    sb2.append(str);
                }
                return sb2.toString();
            default:
                return super.toString();
        }
    }

    public c(u uVar, int i6, String str) {
        this.f20458a = 2;
        this.f20460c = uVar;
        this.f20459b = i6;
        this.f20461d = str;
    }

    public c(Shader shader, ColorStateList colorStateList, int i6) {
        this.f20458a = 0;
        this.f20460c = shader;
        this.f20461d = colorStateList;
        this.f20459b = i6;
    }
}
