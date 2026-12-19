package q0;

import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.XmlResourceParser;
import android.graphics.Color;
import android.util.AttributeSet;
import android.util.StateSet;
import android.util.TypedValue;
import android.util.Xml;
import com.honeyspace.common.constants.ParserConstants;
import com.samsung.android.sdk.cover.ScoverState;
import com.sec.android.app.launcher.R;
import java.io.IOException;
import java.lang.reflect.Array;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes.dex */
public abstract class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final ThreadLocal f20457a = new ThreadLocal();

    public static ColorStateList a(Resources resources, XmlResourceParser xmlResourceParser, Resources.Theme theme) throws XmlPullParserException, IOException {
        int next;
        AttributeSet attributeSetAsAttributeSet = Xml.asAttributeSet(xmlResourceParser);
        do {
            next = xmlResourceParser.next();
            if (next == 2) {
                break;
            }
        } while (next != 1);
        if (next == 2) {
            return b(resources, xmlResourceParser, attributeSetAsAttributeSet, theme);
        }
        throw new XmlPullParserException("No start tag found");
    }

    /* JADX WARN: Code duplicated, block: B:35:0x008f  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v0 */
    /* JADX WARN: Type inference failed for: r0v2, types: [android.content.res.Resources] */
    /* JADX WARN: Type inference failed for: r10v15 */
    /* JADX WARN: Type inference failed for: r10v16 */
    /* JADX WARN: Type inference failed for: r10v21 */
    /* JADX WARN: Type inference failed for: r16v0 */
    /* JADX WARN: Type inference failed for: r33v0, types: [android.content.res.Resources] */
    /* JADX WARN: Type inference failed for: r4v2 */
    /* JADX WARN: Type inference failed for: r4v3, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r4v4 */
    /* JADX WARN: Type inference failed for: r4v5 */
    /* JADX WARN: Type inference failed for: r4v9 */
    /* JADX WARN: Type inference failed for: r9v28 */
    /* JADX WARN: Type inference failed for: r9v29 */
    /* JADX WARN: Type inference failed for: r9v5, types: [android.content.res.TypedArray] */
    public static ColorStateList b(Resources resources, XmlResourceParser xmlResourceParser, AttributeSet attributeSet, Resources.Theme theme) throws XmlPullParserException, IOException {
        int depth;
        int color;
        int[] iArr;
        boolean z2;
        float f10;
        float f11;
        float f12;
        float f13;
        resources = resources;
        attributeSet = attributeSet;
        theme = theme;
        String name = xmlResourceParser.getName();
        if (!name.equals("selector")) {
            throw new XmlPullParserException(xmlResourceParser.getPositionDescription() + ": invalid color state list tag " + name);
        }
        ?? r10 = 1;
        int depth2 = xmlResourceParser.getDepth() + 1;
        Object[] objArr = new int[20][];
        int[] iArr2 = new int[20];
        int i6 = 0;
        int i10 = 0;
        while (true) {
            int next = xmlResourceParser.next();
            if (next == r10 || ((depth = xmlResourceParser.getDepth()) < depth2 && next == 3)) {
                break;
            }
            if (next == 2 && depth <= depth2 && xmlResourceParser.getName().equals(ParserConstants.TAG_ITEM)) {
                int[] iArr3 = l0.a.f16636a;
                ?? ObtainAttributes = theme == null ? resources.obtainAttributes(attributeSet, iArr3) : theme.obtainStyledAttributes(attributeSet, iArr3, i6, i6);
                int resourceId = ObtainAttributes.getResourceId(i6, -1);
                if (resourceId != -1) {
                    ThreadLocal threadLocal = f20457a;
                    TypedValue typedValue = (TypedValue) threadLocal.get();
                    if (typedValue == null) {
                        typedValue = new TypedValue();
                        threadLocal.set(typedValue);
                    }
                    resources.getValue(resourceId, typedValue, r10);
                    int i11 = typedValue.type;
                    if (((i11 < 28 || i11 > 31) ? i6 : r10) == 0) {
                        try {
                            color = a(resources, resources.getXml(resourceId), theme).getDefaultColor();
                        } catch (Exception unused) {
                            color = ObtainAttributes.getColor(i6, -65281);
                        }
                    } else {
                        color = ObtainAttributes.getColor(i6, -65281);
                    }
                } else {
                    color = ObtainAttributes.getColor(i6, -65281);
                }
                float f14 = ObtainAttributes.hasValue(r10) ? ObtainAttributes.getFloat(r10, 1.0f) : ObtainAttributes.hasValue(3) ? ObtainAttributes.getFloat(3, 1.0f) : 1.0f;
                float f15 = ObtainAttributes.hasValue(2) ? ObtainAttributes.getFloat(2, -1.0f) : ObtainAttributes.getFloat(4, -1.0f);
                ObtainAttributes.recycle();
                int attributeCount = attributeSet.getAttributeCount();
                int[] iArr4 = new int[attributeCount];
                int i12 = i6;
                for (int i13 = i12; i13 < attributeCount; i13++) {
                    int attributeNameResource = attributeSet.getAttributeNameResource(i13);
                    if (attributeNameResource != 16843173 && attributeNameResource != 16843551 && attributeNameResource != R.attr.alpha && attributeNameResource != R.attr.lStar) {
                        int i14 = i12 + 1;
                        if (!attributeSet.getAttributeBooleanValue(i13, false)) {
                            attributeNameResource = -attributeNameResource;
                        }
                        iArr4[i12] = attributeNameResource;
                        i12 = i14;
                    }
                }
                int[] iArrTrimStateSet = StateSet.trimStateSet(iArr4, i12);
                float f16 = 0.0f;
                float f17 = 100.0f;
                boolean z3 = f15 >= 0.0f && f15 <= 100.0f;
                if (f14 != 1.0f || z3) {
                    int iK = k9.c.k((int) ((Color.alpha(color) * f14) + 0.5f), 0, ScoverState.TYPE_NFC_SMART_COVER);
                    if (z3) {
                        a aVarA = a.a(color);
                        q qVar = q.f20483k;
                        float f18 = aVarA.f20452b;
                        if (f18 >= 1.0d && Math.round(f15) > 0.0d && Math.round(f15) < 100.0d) {
                            float f19 = aVarA.f20451a;
                            float fMin = f19 < 0.0f ? 0.0f : Math.min(360.0f, f19);
                            float f20 = 0.0f;
                            float f21 = f18;
                            a aVar = null;
                            boolean z9 = true;
                            while (true) {
                                if (Math.abs(f20 - f18) < 0.4f) {
                                    iArr = iArrTrimStateSet;
                                    depth2 = depth2;
                                    z2 = true;
                                    if (aVar != null) {
                                        color = aVar.c(qVar);
                                        break;
                                    }
                                    color = zn.a.F(f15);
                                    break;
                                }
                                float f22 = 1000.0f;
                                float f23 = f16;
                                float f24 = f17;
                                float f25 = 1000.0f;
                                a aVar2 = null;
                                while (true) {
                                    if (Math.abs(f23 - f24) <= 0.01f) {
                                        depth2 = depth2;
                                        f10 = fMin;
                                        f11 = f17;
                                        z2 = true;
                                        float f26 = f16;
                                        iArr = iArrTrimStateSet;
                                        f12 = f26;
                                        break;
                                    }
                                    float f27 = ((f24 - f23) / 2.0f) + f23;
                                    int iC = a.b(f27, f21, fMin).c(q.f20483k);
                                    float fP = zn.a.P(Color.red(iC));
                                    float fP2 = zn.a.P(Color.green(iC));
                                    float fP3 = zn.a.P(Color.blue(iC));
                                    z2 = true;
                                    float[] fArr = zn.a.f26461m[1];
                                    f11 = 100.0f;
                                    float f28 = ((fP3 * fArr[2]) + ((fP2 * fArr[1]) + (fP * fArr[0]))) / 100.0f;
                                    float fCbrt = f28 <= 0.008856452f ? f28 * 903.2963f : (((float) Math.cbrt(f28)) * 116.0f) - 16.0f;
                                    float fAbs = Math.abs(f15 - fCbrt);
                                    if (fAbs < 0.2f) {
                                        a aVarA2 = a.a(iC);
                                        a aVarB = a.b(aVarA2.f20453c, aVarA2.f20452b, fMin);
                                        f13 = f27;
                                        float f29 = aVarA2.f20454d - aVarB.f20454d;
                                        f10 = fMin;
                                        float f30 = aVarA2.f20455e - aVarB.f20455e;
                                        float f31 = aVarA2.f20456f - aVarB.f20456f;
                                        double dSqrt = Math.sqrt((f31 * f31) + (f30 * f30) + (f29 * f29));
                                        iArr = iArrTrimStateSet;
                                        float fPow = (float) (Math.pow(dSqrt, 0.63d) * 1.41d);
                                        if (fPow <= 1.0f) {
                                            f25 = fPow;
                                            aVar2 = aVarA2;
                                            f22 = fAbs;
                                        }
                                    } else {
                                        f13 = f27;
                                        f10 = fMin;
                                        iArr = iArrTrimStateSet;
                                    }
                                    f12 = 0.0f;
                                    if (f22 == 0.0f && f25 == 0.0f) {
                                        break;
                                    }
                                    if (fCbrt < f15) {
                                        f23 = f13;
                                    } else {
                                        f24 = f13;
                                    }
                                    f17 = 100.0f;
                                    depth2 = depth2;
                                    fMin = f10;
                                    int[] iArr5 = iArr;
                                    f16 = 0.0f;
                                    iArrTrimStateSet = iArr5;
                                }
                                a aVar3 = aVar2;
                                if (!z9) {
                                    if (aVar3 == null) {
                                        f18 = f21;
                                        f21 = f20;
                                    } else {
                                        aVar = aVar3;
                                    }
                                    f20 = f21;
                                    f21 = ((f18 - f21) / 2.0f) + f21;
                                } else {
                                    if (aVar3 != null) {
                                        color = aVar3.c(qVar);
                                        break;
                                    }
                                    f21 = ((f18 - f20) / 2.0f) + f20;
                                    z9 = false;
                                }
                                f17 = f11;
                                depth2 = depth2;
                                fMin = f10;
                                int[] iArr6 = iArr;
                                f16 = f12;
                                iArrTrimStateSet = iArr6;
                            }
                        } else {
                            iArr = iArrTrimStateSet;
                            depth2 = depth2;
                            z2 = true;
                            color = zn.a.F(f15);
                        }
                    } else {
                        iArr = iArrTrimStateSet;
                        depth2 = depth2;
                        z2 = true;
                    }
                    color = (16777215 & color) | (iK << 24);
                } else {
                    iArr = iArrTrimStateSet;
                    depth2 = depth2;
                    z2 = true;
                }
                int i15 = i10 + 1;
                if (i15 > iArr2.length) {
                    int[] iArr7 = new int[i10 <= 4 ? 8 : i10 * 2];
                    System.arraycopy(iArr2, 0, iArr7, 0, i10);
                    iArr2 = iArr7;
                }
                iArr2[i10] = color;
                if (i15 > objArr.length) {
                    Object[] objArr2 = (Object[]) Array.newInstance(objArr.getClass().getComponentType(), i10 > 4 ? i10 * 2 : 8);
                    System.arraycopy(objArr, 0, objArr2, 0, i10);
                    objArr = objArr2;
                }
                objArr[i10] = iArr;
                objArr = (int[][]) objArr;
                i10 = i15;
                r10 = z2;
                depth2 = depth2;
                i6 = 0;
            } else {
                r10 = r10 == true ? 1 : 0;
                depth2 = depth2;
                i6 = 0;
            }
        }
        int[] iArr8 = new int[i10];
        int[][] iArr9 = new int[i10][];
        System.arraycopy(iArr2, 0, iArr8, 0, i10);
        System.arraycopy(objArr, 0, iArr9, 0, i10);
        return new ColorStateList(iArr9, iArr8);
    }
}
