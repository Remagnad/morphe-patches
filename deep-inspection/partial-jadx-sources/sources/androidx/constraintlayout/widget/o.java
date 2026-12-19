package androidx.constraintlayout.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.util.Log;
import android.util.SparseIntArray;
import android.util.Xml;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.appcompat.widget.b3;
import java.io.IOException;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes.dex */
public final class o {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final int[] f1629d = {0, 4, 8};

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final SparseIntArray f1630e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final SparseIntArray f1631f;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HashMap f1632a = new HashMap();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f1633b = true;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final HashMap f1634c = new HashMap();

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f1630e = sparseIntArray;
        SparseIntArray sparseIntArray2 = new SparseIntArray();
        f1631f = sparseIntArray2;
        sparseIntArray.append(82, 25);
        sparseIntArray.append(83, 26);
        sparseIntArray.append(85, 29);
        sparseIntArray.append(86, 30);
        sparseIntArray.append(92, 36);
        sparseIntArray.append(91, 35);
        sparseIntArray.append(63, 4);
        sparseIntArray.append(62, 3);
        sparseIntArray.append(58, 1);
        sparseIntArray.append(60, 91);
        sparseIntArray.append(59, 92);
        sparseIntArray.append(101, 6);
        sparseIntArray.append(102, 7);
        sparseIntArray.append(70, 17);
        sparseIntArray.append(71, 18);
        sparseIntArray.append(72, 19);
        sparseIntArray.append(54, 99);
        sparseIntArray.append(0, 27);
        sparseIntArray.append(87, 32);
        sparseIntArray.append(88, 33);
        sparseIntArray.append(69, 10);
        sparseIntArray.append(68, 9);
        sparseIntArray.append(106, 13);
        sparseIntArray.append(109, 16);
        sparseIntArray.append(107, 14);
        sparseIntArray.append(104, 11);
        sparseIntArray.append(108, 15);
        sparseIntArray.append(105, 12);
        sparseIntArray.append(95, 40);
        sparseIntArray.append(80, 39);
        sparseIntArray.append(79, 41);
        sparseIntArray.append(94, 42);
        sparseIntArray.append(78, 20);
        sparseIntArray.append(93, 37);
        sparseIntArray.append(67, 5);
        sparseIntArray.append(81, 87);
        sparseIntArray.append(90, 87);
        sparseIntArray.append(84, 87);
        sparseIntArray.append(61, 87);
        sparseIntArray.append(57, 87);
        sparseIntArray.append(5, 24);
        sparseIntArray.append(7, 28);
        sparseIntArray.append(23, 31);
        sparseIntArray.append(24, 8);
        sparseIntArray.append(6, 34);
        sparseIntArray.append(8, 2);
        sparseIntArray.append(3, 23);
        sparseIntArray.append(4, 21);
        sparseIntArray.append(96, 95);
        sparseIntArray.append(73, 96);
        sparseIntArray.append(2, 22);
        sparseIntArray.append(13, 43);
        sparseIntArray.append(26, 44);
        sparseIntArray.append(21, 45);
        sparseIntArray.append(22, 46);
        sparseIntArray.append(20, 60);
        sparseIntArray.append(18, 47);
        sparseIntArray.append(19, 48);
        sparseIntArray.append(14, 49);
        sparseIntArray.append(15, 50);
        sparseIntArray.append(16, 51);
        sparseIntArray.append(17, 52);
        sparseIntArray.append(25, 53);
        sparseIntArray.append(97, 54);
        sparseIntArray.append(74, 55);
        sparseIntArray.append(98, 56);
        sparseIntArray.append(75, 57);
        sparseIntArray.append(99, 58);
        sparseIntArray.append(76, 59);
        sparseIntArray.append(64, 61);
        sparseIntArray.append(66, 62);
        sparseIntArray.append(65, 63);
        sparseIntArray.append(28, 64);
        sparseIntArray.append(121, 65);
        sparseIntArray.append(35, 66);
        sparseIntArray.append(122, 67);
        sparseIntArray.append(113, 79);
        sparseIntArray.append(1, 38);
        sparseIntArray.append(112, 68);
        sparseIntArray.append(100, 69);
        sparseIntArray.append(77, 70);
        sparseIntArray.append(111, 97);
        sparseIntArray.append(32, 71);
        sparseIntArray.append(30, 72);
        sparseIntArray.append(31, 73);
        sparseIntArray.append(33, 74);
        sparseIntArray.append(29, 75);
        sparseIntArray.append(114, 76);
        sparseIntArray.append(89, 77);
        sparseIntArray.append(123, 78);
        sparseIntArray.append(56, 80);
        sparseIntArray.append(55, 81);
        sparseIntArray.append(116, 82);
        sparseIntArray.append(120, 83);
        sparseIntArray.append(119, 84);
        sparseIntArray.append(118, 85);
        sparseIntArray.append(117, 86);
        sparseIntArray2.append(85, 6);
        sparseIntArray2.append(85, 7);
        sparseIntArray2.append(0, 27);
        sparseIntArray2.append(89, 13);
        sparseIntArray2.append(92, 16);
        sparseIntArray2.append(90, 14);
        sparseIntArray2.append(87, 11);
        sparseIntArray2.append(91, 15);
        sparseIntArray2.append(88, 12);
        sparseIntArray2.append(78, 40);
        sparseIntArray2.append(71, 39);
        sparseIntArray2.append(70, 41);
        sparseIntArray2.append(77, 42);
        sparseIntArray2.append(69, 20);
        sparseIntArray2.append(76, 37);
        sparseIntArray2.append(60, 5);
        sparseIntArray2.append(72, 87);
        sparseIntArray2.append(75, 87);
        sparseIntArray2.append(73, 87);
        sparseIntArray2.append(57, 87);
        sparseIntArray2.append(56, 87);
        sparseIntArray2.append(5, 24);
        sparseIntArray2.append(7, 28);
        sparseIntArray2.append(23, 31);
        sparseIntArray2.append(24, 8);
        sparseIntArray2.append(6, 34);
        sparseIntArray2.append(8, 2);
        sparseIntArray2.append(3, 23);
        sparseIntArray2.append(4, 21);
        sparseIntArray2.append(79, 95);
        sparseIntArray2.append(64, 96);
        sparseIntArray2.append(2, 22);
        sparseIntArray2.append(13, 43);
        sparseIntArray2.append(26, 44);
        sparseIntArray2.append(21, 45);
        sparseIntArray2.append(22, 46);
        sparseIntArray2.append(20, 60);
        sparseIntArray2.append(18, 47);
        sparseIntArray2.append(19, 48);
        sparseIntArray2.append(14, 49);
        sparseIntArray2.append(15, 50);
        sparseIntArray2.append(16, 51);
        sparseIntArray2.append(17, 52);
        sparseIntArray2.append(25, 53);
        sparseIntArray2.append(80, 54);
        sparseIntArray2.append(65, 55);
        sparseIntArray2.append(81, 56);
        sparseIntArray2.append(66, 57);
        sparseIntArray2.append(82, 58);
        sparseIntArray2.append(67, 59);
        sparseIntArray2.append(59, 62);
        sparseIntArray2.append(58, 63);
        sparseIntArray2.append(28, 64);
        sparseIntArray2.append(105, 65);
        sparseIntArray2.append(34, 66);
        sparseIntArray2.append(106, 67);
        sparseIntArray2.append(96, 79);
        sparseIntArray2.append(1, 38);
        sparseIntArray2.append(97, 98);
        sparseIntArray2.append(95, 68);
        sparseIntArray2.append(83, 69);
        sparseIntArray2.append(68, 70);
        sparseIntArray2.append(32, 71);
        sparseIntArray2.append(30, 72);
        sparseIntArray2.append(31, 73);
        sparseIntArray2.append(33, 74);
        sparseIntArray2.append(29, 75);
        sparseIntArray2.append(98, 76);
        sparseIntArray2.append(74, 77);
        sparseIntArray2.append(107, 78);
        sparseIntArray2.append(55, 80);
        sparseIntArray2.append(54, 81);
        sparseIntArray2.append(100, 82);
        sparseIntArray2.append(104, 83);
        sparseIntArray2.append(103, 84);
        sparseIntArray2.append(102, 85);
        sparseIntArray2.append(101, 86);
        sparseIntArray2.append(94, 97);
    }

    public static int[] e(Barrier barrier, String str) {
        int iIntValue;
        Object designInformation;
        String[] strArrSplit = str.split(",");
        Context context = barrier.getContext();
        int[] iArr = new int[strArrSplit.length];
        int i6 = 0;
        int i10 = 0;
        while (i6 < strArrSplit.length) {
            String strTrim = strArrSplit[i6].trim();
            try {
                iIntValue = q.class.getField(strTrim).getInt(null);
            } catch (Exception unused) {
                iIntValue = 0;
            }
            if (iIntValue == 0) {
                iIntValue = context.getResources().getIdentifier(strTrim, "id", context.getPackageName());
            }
            if (iIntValue == 0 && barrier.isInEditMode() && (barrier.getParent() instanceof ConstraintLayout) && (designInformation = ((ConstraintLayout) barrier.getParent()).getDesignInformation(0, strTrim)) != null && (designInformation instanceof Integer)) {
                iIntValue = ((Integer) designInformation).intValue();
            }
            iArr[i10] = iIntValue;
            i6++;
            i10++;
        }
        return i10 != strArrSplit.length ? Arrays.copyOf(iArr, i10) : iArr;
    }

    public static j f(Context context, AttributeSet attributeSet, boolean z2) {
        String str;
        String[] strArr;
        String str2;
        j jVar = new j();
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, z2 ? r.f1637c : r.f1635a);
        String[] strArr2 = zn.a.f26455e;
        int[] iArr = f1629d;
        SparseIntArray sparseIntArray = f1630e;
        m mVar = jVar.f1556b;
        n nVar = jVar.f1559e;
        l lVar = jVar.f1557c;
        k kVar = jVar.f1558d;
        String str3 = "unused attribute 0x";
        if (z2) {
            int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
            String str4 = "Unknown attribute 0x";
            i iVar = new i();
            lVar.getClass();
            kVar.getClass();
            mVar.getClass();
            nVar.getClass();
            int i6 = 0;
            while (i6 < indexCount) {
                int i10 = indexCount;
                int index = typedArrayObtainStyledAttributes.getIndex(i6);
                int i11 = i6;
                switch (f1631f.get(index)) {
                    case 2:
                        strArr = strArr2;
                        iVar.b(2, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, kVar.I));
                        break;
                    case 3:
                    case 4:
                    case 9:
                    case 10:
                    case 25:
                    case 26:
                    case 29:
                    case 30:
                    case 32:
                    case 33:
                    case 35:
                    case 36:
                    case 61:
                    case 88:
                    case 89:
                    case 90:
                    case 91:
                    case 92:
                    default:
                        strArr = strArr2;
                        str2 = str4;
                        Log.w("ConstraintSet", str2 + Integer.toHexString(index) + "   " + sparseIntArray.get(index));
                        continue;
                        indexCount = i10;
                        iVar = iVar;
                        str4 = str2;
                        i6 = i11 + 1;
                        strArr2 = strArr;
                        break;
                    case 5:
                        strArr = strArr2;
                        iVar.c(5, typedArrayObtainStyledAttributes.getString(index));
                        break;
                    case 6:
                        strArr = strArr2;
                        iVar.b(6, typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, kVar.C));
                        break;
                    case 7:
                        strArr = strArr2;
                        iVar.b(7, typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, kVar.D));
                        break;
                    case 8:
                        strArr = strArr2;
                        iVar.b(8, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, kVar.J));
                        break;
                    case 11:
                        strArr = strArr2;
                        iVar.b(11, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, kVar.P));
                        break;
                    case 12:
                        strArr = strArr2;
                        iVar.b(12, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, kVar.Q));
                        break;
                    case 13:
                        strArr = strArr2;
                        iVar.b(13, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, kVar.M));
                        break;
                    case 14:
                        strArr = strArr2;
                        iVar.b(14, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, kVar.O));
                        break;
                    case 15:
                        strArr = strArr2;
                        iVar.b(15, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, kVar.R));
                        break;
                    case 16:
                        strArr = strArr2;
                        iVar.b(16, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, kVar.N));
                        break;
                    case 17:
                        strArr = strArr2;
                        iVar.b(17, typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, kVar.f1568d));
                        break;
                    case 18:
                        strArr = strArr2;
                        iVar.b(18, typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, kVar.f1570e));
                        break;
                    case 19:
                        strArr = strArr2;
                        iVar.a(typedArrayObtainStyledAttributes.getFloat(index, kVar.f1572f), 19);
                        break;
                    case 20:
                        strArr = strArr2;
                        iVar.a(typedArrayObtainStyledAttributes.getFloat(index, kVar.w), 20);
                        break;
                    case 21:
                        strArr = strArr2;
                        iVar.b(21, typedArrayObtainStyledAttributes.getLayoutDimension(index, kVar.f1566c));
                        break;
                    case 22:
                        strArr = strArr2;
                        iVar.b(22, iArr[typedArrayObtainStyledAttributes.getInt(index, mVar.f1611a)]);
                        break;
                    case 23:
                        strArr = strArr2;
                        iVar.b(23, typedArrayObtainStyledAttributes.getLayoutDimension(index, kVar.f1564b));
                        break;
                    case 24:
                        strArr = strArr2;
                        iVar.b(24, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, kVar.F));
                        break;
                    case 27:
                        strArr = strArr2;
                        iVar.b(27, typedArrayObtainStyledAttributes.getInt(index, kVar.E));
                        break;
                    case 28:
                        strArr = strArr2;
                        iVar.b(28, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, kVar.G));
                        break;
                    case 31:
                        strArr = strArr2;
                        iVar.b(31, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, kVar.K));
                        break;
                    case 34:
                        strArr = strArr2;
                        iVar.b(34, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, kVar.H));
                        break;
                    case 37:
                        strArr = strArr2;
                        iVar.a(typedArrayObtainStyledAttributes.getFloat(index, kVar.f1598x), 37);
                        break;
                    case 38:
                        strArr = strArr2;
                        int resourceId = typedArrayObtainStyledAttributes.getResourceId(index, jVar.f1555a);
                        jVar.f1555a = resourceId;
                        iVar.b(38, resourceId);
                        break;
                    case 39:
                        strArr = strArr2;
                        iVar.a(typedArrayObtainStyledAttributes.getFloat(index, kVar.U), 39);
                        break;
                    case 40:
                        strArr = strArr2;
                        iVar.a(typedArrayObtainStyledAttributes.getFloat(index, kVar.T), 40);
                        break;
                    case 41:
                        strArr = strArr2;
                        iVar.b(41, typedArrayObtainStyledAttributes.getInt(index, kVar.V));
                        break;
                    case 42:
                        strArr = strArr2;
                        iVar.b(42, typedArrayObtainStyledAttributes.getInt(index, kVar.W));
                        break;
                    case 43:
                        strArr = strArr2;
                        iVar.a(typedArrayObtainStyledAttributes.getFloat(index, mVar.f1613c), 43);
                        break;
                    case 44:
                        strArr = strArr2;
                        iVar.d(44, true);
                        iVar.a(typedArrayObtainStyledAttributes.getDimension(index, nVar.f1628m), 44);
                        break;
                    case 45:
                        strArr = strArr2;
                        iVar.a(typedArrayObtainStyledAttributes.getFloat(index, nVar.f1617b), 45);
                        break;
                    case 46:
                        strArr = strArr2;
                        iVar.a(typedArrayObtainStyledAttributes.getFloat(index, nVar.f1618c), 46);
                        break;
                    case 47:
                        strArr = strArr2;
                        iVar.a(typedArrayObtainStyledAttributes.getFloat(index, nVar.f1619d), 47);
                        break;
                    case 48:
                        strArr = strArr2;
                        iVar.a(typedArrayObtainStyledAttributes.getFloat(index, nVar.f1620e), 48);
                        break;
                    case 49:
                        strArr = strArr2;
                        iVar.a(typedArrayObtainStyledAttributes.getDimension(index, nVar.f1621f), 49);
                        break;
                    case 50:
                        strArr = strArr2;
                        iVar.a(typedArrayObtainStyledAttributes.getDimension(index, nVar.f1622g), 50);
                        break;
                    case 51:
                        strArr = strArr2;
                        iVar.a(typedArrayObtainStyledAttributes.getDimension(index, nVar.f1624i), 51);
                        break;
                    case 52:
                        strArr = strArr2;
                        iVar.a(typedArrayObtainStyledAttributes.getDimension(index, nVar.f1625j), 52);
                        break;
                    case 53:
                        strArr = strArr2;
                        iVar.a(typedArrayObtainStyledAttributes.getDimension(index, nVar.f1626k), 53);
                        break;
                    case 54:
                        strArr = strArr2;
                        iVar.b(54, typedArrayObtainStyledAttributes.getInt(index, kVar.X));
                        break;
                    case 55:
                        strArr = strArr2;
                        iVar.b(55, typedArrayObtainStyledAttributes.getInt(index, kVar.Y));
                        break;
                    case 56:
                        strArr = strArr2;
                        iVar.b(56, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, kVar.Z));
                        break;
                    case 57:
                        strArr = strArr2;
                        iVar.b(57, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, kVar.f1563a0));
                        break;
                    case 58:
                        strArr = strArr2;
                        iVar.b(58, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, kVar.f1565b0));
                        break;
                    case 59:
                        strArr = strArr2;
                        iVar.b(59, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, kVar.f1567c0));
                        break;
                    case 60:
                        strArr = strArr2;
                        iVar.a(typedArrayObtainStyledAttributes.getFloat(index, nVar.f1616a), 60);
                        break;
                    case 62:
                        strArr = strArr2;
                        iVar.b(62, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, kVar.A));
                        break;
                    case 63:
                        strArr = strArr2;
                        iVar.a(typedArrayObtainStyledAttributes.getFloat(index, kVar.B), 63);
                        break;
                    case 64:
                        strArr = strArr2;
                        iVar.b(64, h(typedArrayObtainStyledAttributes, index, lVar.f1602a));
                        break;
                    case 65:
                        strArr = strArr2;
                        if (typedArrayObtainStyledAttributes.peekValue(index).type != 3) {
                            iVar.c(65, strArr[typedArrayObtainStyledAttributes.getInteger(index, 0)]);
                        } else {
                            iVar.c(65, typedArrayObtainStyledAttributes.getString(index));
                        }
                        break;
                    case 66:
                        strArr = strArr2;
                        iVar.b(66, typedArrayObtainStyledAttributes.getInt(index, 0));
                        break;
                    case 67:
                        strArr = strArr2;
                        iVar.a(typedArrayObtainStyledAttributes.getFloat(index, lVar.f1606e), 67);
                        break;
                    case 68:
                        strArr = strArr2;
                        iVar.a(typedArrayObtainStyledAttributes.getFloat(index, mVar.f1614d), 68);
                        break;
                    case 69:
                        strArr = strArr2;
                        iVar.a(typedArrayObtainStyledAttributes.getFloat(index, 1.0f), 69);
                        break;
                    case 70:
                        strArr = strArr2;
                        iVar.a(typedArrayObtainStyledAttributes.getFloat(index, 1.0f), 70);
                        break;
                    case 71:
                        strArr = strArr2;
                        Log.e("ConstraintSet", "CURRENTLY UNSUPPORTED");
                        break;
                    case 72:
                        strArr = strArr2;
                        iVar.b(72, typedArrayObtainStyledAttributes.getInt(index, kVar.f0));
                        break;
                    case 73:
                        strArr = strArr2;
                        iVar.b(73, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, kVar.f1574g0));
                        break;
                    case 74:
                        strArr = strArr2;
                        iVar.c(74, typedArrayObtainStyledAttributes.getString(index));
                        break;
                    case 75:
                        strArr = strArr2;
                        iVar.d(75, typedArrayObtainStyledAttributes.getBoolean(index, kVar.f1588n0));
                        break;
                    case 76:
                        strArr = strArr2;
                        iVar.b(76, typedArrayObtainStyledAttributes.getInt(index, lVar.f1604c));
                        break;
                    case 77:
                        strArr = strArr2;
                        iVar.c(77, typedArrayObtainStyledAttributes.getString(index));
                        break;
                    case 78:
                        strArr = strArr2;
                        iVar.b(78, typedArrayObtainStyledAttributes.getInt(index, mVar.f1612b));
                        break;
                    case 79:
                        strArr = strArr2;
                        iVar.a(typedArrayObtainStyledAttributes.getFloat(index, lVar.f1605d), 79);
                        break;
                    case 80:
                        strArr = strArr2;
                        iVar.d(80, typedArrayObtainStyledAttributes.getBoolean(index, kVar.f1584l0));
                        break;
                    case 81:
                        strArr = strArr2;
                        iVar.d(81, typedArrayObtainStyledAttributes.getBoolean(index, kVar.f1586m0));
                        break;
                    case 82:
                        strArr = strArr2;
                        iVar.b(82, typedArrayObtainStyledAttributes.getInteger(index, lVar.f1603b));
                        break;
                    case 83:
                        strArr = strArr2;
                        iVar.b(83, h(typedArrayObtainStyledAttributes, index, nVar.f1623h));
                        break;
                    case 84:
                        strArr = strArr2;
                        iVar.b(84, typedArrayObtainStyledAttributes.getInteger(index, lVar.f1608g));
                        break;
                    case 85:
                        strArr = strArr2;
                        iVar.a(typedArrayObtainStyledAttributes.getFloat(index, lVar.f1607f), 85);
                        break;
                    case 86:
                        strArr = strArr2;
                        int i12 = typedArrayObtainStyledAttributes.peekValue(index).type;
                        if (i12 == 1) {
                            int resourceId2 = typedArrayObtainStyledAttributes.getResourceId(index, -1);
                            lVar.f1610i = resourceId2;
                            iVar.b(89, resourceId2);
                            if (lVar.f1610i != -1) {
                                iVar.b(88, -2);
                            }
                        } else if (i12 != 3) {
                            iVar.b(88, typedArrayObtainStyledAttributes.getInteger(index, lVar.f1610i));
                        } else {
                            String string = typedArrayObtainStyledAttributes.getString(index);
                            lVar.f1609h = string;
                            iVar.c(90, string);
                            if (lVar.f1609h.indexOf("/") <= 0) {
                                iVar.b(88, -1);
                            } else {
                                int resourceId3 = typedArrayObtainStyledAttributes.getResourceId(index, -1);
                                lVar.f1610i = resourceId3;
                                iVar.b(89, resourceId3);
                                iVar.b(88, -2);
                            }
                        }
                        break;
                    case 87:
                        strArr = strArr2;
                        Log.w("ConstraintSet", "unused attribute 0x" + Integer.toHexString(index) + "   " + sparseIntArray.get(index));
                        break;
                    case 93:
                        strArr = strArr2;
                        iVar.b(93, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, kVar.L));
                        break;
                    case 94:
                        strArr = strArr2;
                        iVar.b(94, typedArrayObtainStyledAttributes.getDimensionPixelSize(index, kVar.S));
                        break;
                    case 95:
                        strArr = strArr2;
                        i(iVar, typedArrayObtainStyledAttributes, index, 0);
                        break;
                    case 96:
                        strArr = strArr2;
                        i(iVar, typedArrayObtainStyledAttributes, index, 1);
                        break;
                    case 97:
                        strArr = strArr2;
                        iVar.b(97, typedArrayObtainStyledAttributes.getInt(index, kVar.f1590o0));
                        break;
                    case 98:
                        int i13 = i0.a.f13995e;
                        strArr = strArr2;
                        if (typedArrayObtainStyledAttributes.peekValue(index).type != 3) {
                            jVar.f1555a = typedArrayObtainStyledAttributes.getResourceId(index, jVar.f1555a);
                        } else {
                            typedArrayObtainStyledAttributes.getString(index);
                        }
                        break;
                    case 99:
                        iVar.d(99, typedArrayObtainStyledAttributes.getBoolean(index, kVar.f1573g));
                        strArr = strArr2;
                        break;
                }
                str2 = str4;
                indexCount = i10;
                iVar = iVar;
                str4 = str2;
                i6 = i11 + 1;
                strArr2 = strArr;
            }
        } else {
            int indexCount2 = typedArrayObtainStyledAttributes.getIndexCount();
            int i14 = 0;
            while (i14 < indexCount2) {
                int index2 = typedArrayObtainStyledAttributes.getIndex(i14);
                int i15 = indexCount2;
                if (index2 != 1 && 23 != index2) {
                    if (24 != index2) {
                        lVar.getClass();
                        kVar.getClass();
                        mVar.getClass();
                        nVar.getClass();
                    }
                }
                switch (sparseIntArray.get(index2)) {
                    case 1:
                        str = str3;
                        kVar.f1591p = h(typedArrayObtainStyledAttributes, index2, kVar.f1591p);
                        break;
                    case 2:
                        str = str3;
                        kVar.I = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, kVar.I);
                        break;
                    case 3:
                        str = str3;
                        kVar.f1589o = h(typedArrayObtainStyledAttributes, index2, kVar.f1589o);
                        break;
                    case 4:
                        str = str3;
                        kVar.f1587n = h(typedArrayObtainStyledAttributes, index2, kVar.f1587n);
                        break;
                    case 5:
                        str = str3;
                        kVar.f1599y = typedArrayObtainStyledAttributes.getString(index2);
                        break;
                    case 6:
                        str = str3;
                        kVar.C = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index2, kVar.C);
                        break;
                    case 7:
                        str = str3;
                        kVar.D = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index2, kVar.D);
                        break;
                    case 8:
                        str = str3;
                        kVar.J = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, kVar.J);
                        break;
                    case 9:
                        str = str3;
                        kVar.f1597v = h(typedArrayObtainStyledAttributes, index2, kVar.f1597v);
                        break;
                    case 10:
                        str = str3;
                        kVar.f1596u = h(typedArrayObtainStyledAttributes, index2, kVar.f1596u);
                        break;
                    case 11:
                        str = str3;
                        kVar.P = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, kVar.P);
                        break;
                    case 12:
                        str = str3;
                        kVar.Q = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, kVar.Q);
                        break;
                    case 13:
                        str = str3;
                        kVar.M = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, kVar.M);
                        break;
                    case 14:
                        str = str3;
                        kVar.O = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, kVar.O);
                        break;
                    case 15:
                        str = str3;
                        kVar.R = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, kVar.R);
                        break;
                    case 16:
                        str = str3;
                        kVar.N = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, kVar.N);
                        break;
                    case 17:
                        str = str3;
                        kVar.f1568d = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index2, kVar.f1568d);
                        break;
                    case 18:
                        str = str3;
                        kVar.f1570e = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index2, kVar.f1570e);
                        break;
                    case 19:
                        str = str3;
                        kVar.f1572f = typedArrayObtainStyledAttributes.getFloat(index2, kVar.f1572f);
                        break;
                    case 20:
                        str = str3;
                        kVar.w = typedArrayObtainStyledAttributes.getFloat(index2, kVar.w);
                        break;
                    case 21:
                        str = str3;
                        kVar.f1566c = typedArrayObtainStyledAttributes.getLayoutDimension(index2, kVar.f1566c);
                        break;
                    case 22:
                        str = str3;
                        mVar.f1611a = iArr[typedArrayObtainStyledAttributes.getInt(index2, mVar.f1611a)];
                        break;
                    case 23:
                        str = str3;
                        kVar.f1564b = typedArrayObtainStyledAttributes.getLayoutDimension(index2, kVar.f1564b);
                        break;
                    case 24:
                        str = str3;
                        kVar.F = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, kVar.F);
                        break;
                    case 25:
                        str = str3;
                        kVar.f1575h = h(typedArrayObtainStyledAttributes, index2, kVar.f1575h);
                        break;
                    case 26:
                        str = str3;
                        kVar.f1577i = h(typedArrayObtainStyledAttributes, index2, kVar.f1577i);
                        break;
                    case 27:
                        str = str3;
                        kVar.E = typedArrayObtainStyledAttributes.getInt(index2, kVar.E);
                        break;
                    case 28:
                        str = str3;
                        kVar.G = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, kVar.G);
                        break;
                    case 29:
                        str = str3;
                        kVar.f1579j = h(typedArrayObtainStyledAttributes, index2, kVar.f1579j);
                        break;
                    case 30:
                        str = str3;
                        kVar.f1581k = h(typedArrayObtainStyledAttributes, index2, kVar.f1581k);
                        break;
                    case 31:
                        str = str3;
                        kVar.K = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, kVar.K);
                        break;
                    case 32:
                        str = str3;
                        kVar.f1594s = h(typedArrayObtainStyledAttributes, index2, kVar.f1594s);
                        break;
                    case 33:
                        str = str3;
                        kVar.f1595t = h(typedArrayObtainStyledAttributes, index2, kVar.f1595t);
                        break;
                    case 34:
                        str = str3;
                        kVar.H = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, kVar.H);
                        break;
                    case 35:
                        str = str3;
                        kVar.f1585m = h(typedArrayObtainStyledAttributes, index2, kVar.f1585m);
                        break;
                    case 36:
                        str = str3;
                        kVar.f1583l = h(typedArrayObtainStyledAttributes, index2, kVar.f1583l);
                        break;
                    case 37:
                        str = str3;
                        kVar.f1598x = typedArrayObtainStyledAttributes.getFloat(index2, kVar.f1598x);
                        break;
                    case 38:
                        str = str3;
                        jVar.f1555a = typedArrayObtainStyledAttributes.getResourceId(index2, jVar.f1555a);
                        break;
                    case 39:
                        str = str3;
                        kVar.U = typedArrayObtainStyledAttributes.getFloat(index2, kVar.U);
                        break;
                    case 40:
                        str = str3;
                        kVar.T = typedArrayObtainStyledAttributes.getFloat(index2, kVar.T);
                        break;
                    case 41:
                        str = str3;
                        kVar.V = typedArrayObtainStyledAttributes.getInt(index2, kVar.V);
                        break;
                    case 42:
                        str = str3;
                        kVar.W = typedArrayObtainStyledAttributes.getInt(index2, kVar.W);
                        break;
                    case 43:
                        str = str3;
                        mVar.f1613c = typedArrayObtainStyledAttributes.getFloat(index2, mVar.f1613c);
                        break;
                    case 44:
                        str = str3;
                        nVar.f1627l = true;
                        nVar.f1628m = typedArrayObtainStyledAttributes.getDimension(index2, nVar.f1628m);
                        break;
                    case 45:
                        str = str3;
                        nVar.f1617b = typedArrayObtainStyledAttributes.getFloat(index2, nVar.f1617b);
                        break;
                    case 46:
                        str = str3;
                        nVar.f1618c = typedArrayObtainStyledAttributes.getFloat(index2, nVar.f1618c);
                        break;
                    case 47:
                        str = str3;
                        nVar.f1619d = typedArrayObtainStyledAttributes.getFloat(index2, nVar.f1619d);
                        break;
                    case 48:
                        str = str3;
                        nVar.f1620e = typedArrayObtainStyledAttributes.getFloat(index2, nVar.f1620e);
                        break;
                    case 49:
                        str = str3;
                        nVar.f1621f = typedArrayObtainStyledAttributes.getDimension(index2, nVar.f1621f);
                        break;
                    case 50:
                        str = str3;
                        nVar.f1622g = typedArrayObtainStyledAttributes.getDimension(index2, nVar.f1622g);
                        break;
                    case 51:
                        str = str3;
                        nVar.f1624i = typedArrayObtainStyledAttributes.getDimension(index2, nVar.f1624i);
                        break;
                    case 52:
                        str = str3;
                        nVar.f1625j = typedArrayObtainStyledAttributes.getDimension(index2, nVar.f1625j);
                        break;
                    case 53:
                        str = str3;
                        nVar.f1626k = typedArrayObtainStyledAttributes.getDimension(index2, nVar.f1626k);
                        break;
                    case 54:
                        str = str3;
                        kVar.X = typedArrayObtainStyledAttributes.getInt(index2, kVar.X);
                        break;
                    case 55:
                        str = str3;
                        kVar.Y = typedArrayObtainStyledAttributes.getInt(index2, kVar.Y);
                        break;
                    case 56:
                        str = str3;
                        kVar.Z = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, kVar.Z);
                        break;
                    case 57:
                        str = str3;
                        kVar.f1563a0 = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, kVar.f1563a0);
                        break;
                    case 58:
                        str = str3;
                        kVar.f1565b0 = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, kVar.f1565b0);
                        break;
                    case 59:
                        str = str3;
                        kVar.f1567c0 = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, kVar.f1567c0);
                        break;
                    case 60:
                        str = str3;
                        nVar.f1616a = typedArrayObtainStyledAttributes.getFloat(index2, nVar.f1616a);
                        break;
                    case 61:
                        str = str3;
                        kVar.f1600z = h(typedArrayObtainStyledAttributes, index2, kVar.f1600z);
                        break;
                    case 62:
                        str = str3;
                        kVar.A = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, kVar.A);
                        break;
                    case 63:
                        str = str3;
                        kVar.B = typedArrayObtainStyledAttributes.getFloat(index2, kVar.B);
                        break;
                    case 64:
                        str = str3;
                        lVar.f1602a = h(typedArrayObtainStyledAttributes, index2, lVar.f1602a);
                        break;
                    case 65:
                        str = str3;
                        if (typedArrayObtainStyledAttributes.peekValue(index2).type != 3) {
                            String str5 = strArr2[typedArrayObtainStyledAttributes.getInteger(index2, 0)];
                            lVar.getClass();
                        } else {
                            typedArrayObtainStyledAttributes.getString(index2);
                            lVar.getClass();
                        }
                        break;
                    case 66:
                        str = str3;
                        typedArrayObtainStyledAttributes.getInt(index2, 0);
                        lVar.getClass();
                        break;
                    case 67:
                        str = str3;
                        lVar.f1606e = typedArrayObtainStyledAttributes.getFloat(index2, lVar.f1606e);
                        break;
                    case 68:
                        str = str3;
                        mVar.f1614d = typedArrayObtainStyledAttributes.getFloat(index2, mVar.f1614d);
                        break;
                    case 69:
                        str = str3;
                        kVar.f1569d0 = typedArrayObtainStyledAttributes.getFloat(index2, 1.0f);
                        break;
                    case 70:
                        str = str3;
                        kVar.f1571e0 = typedArrayObtainStyledAttributes.getFloat(index2, 1.0f);
                        break;
                    case 71:
                        str = str3;
                        Log.e("ConstraintSet", "CURRENTLY UNSUPPORTED");
                        break;
                    case 72:
                        str = str3;
                        kVar.f0 = typedArrayObtainStyledAttributes.getInt(index2, kVar.f0);
                        break;
                    case 73:
                        str = str3;
                        kVar.f1574g0 = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, kVar.f1574g0);
                        break;
                    case 74:
                        str = str3;
                        kVar.f1580j0 = typedArrayObtainStyledAttributes.getString(index2);
                        break;
                    case 75:
                        str = str3;
                        kVar.f1588n0 = typedArrayObtainStyledAttributes.getBoolean(index2, kVar.f1588n0);
                        break;
                    case 76:
                        str = str3;
                        lVar.f1604c = typedArrayObtainStyledAttributes.getInt(index2, lVar.f1604c);
                        break;
                    case 77:
                        str = str3;
                        kVar.f1582k0 = typedArrayObtainStyledAttributes.getString(index2);
                        break;
                    case 78:
                        str = str3;
                        mVar.f1612b = typedArrayObtainStyledAttributes.getInt(index2, mVar.f1612b);
                        break;
                    case 79:
                        str = str3;
                        lVar.f1605d = typedArrayObtainStyledAttributes.getFloat(index2, lVar.f1605d);
                        break;
                    case 80:
                        str = str3;
                        kVar.f1584l0 = typedArrayObtainStyledAttributes.getBoolean(index2, kVar.f1584l0);
                        break;
                    case 81:
                        str = str3;
                        kVar.f1586m0 = typedArrayObtainStyledAttributes.getBoolean(index2, kVar.f1586m0);
                        break;
                    case 82:
                        str = str3;
                        lVar.f1603b = typedArrayObtainStyledAttributes.getInteger(index2, lVar.f1603b);
                        break;
                    case 83:
                        str = str3;
                        nVar.f1623h = h(typedArrayObtainStyledAttributes, index2, nVar.f1623h);
                        break;
                    case 84:
                        str = str3;
                        lVar.f1608g = typedArrayObtainStyledAttributes.getInteger(index2, lVar.f1608g);
                        break;
                    case 85:
                        str = str3;
                        lVar.f1607f = typedArrayObtainStyledAttributes.getFloat(index2, lVar.f1607f);
                        break;
                    case 86:
                        str = str3;
                        int i16 = typedArrayObtainStyledAttributes.peekValue(index2).type;
                        if (i16 == 1) {
                            lVar.f1610i = typedArrayObtainStyledAttributes.getResourceId(index2, -1);
                        } else if (i16 == 3) {
                            String string2 = typedArrayObtainStyledAttributes.getString(index2);
                            lVar.f1609h = string2;
                            if (string2.indexOf("/") > 0) {
                                lVar.f1610i = typedArrayObtainStyledAttributes.getResourceId(index2, -1);
                            }
                        } else {
                            typedArrayObtainStyledAttributes.getInteger(index2, lVar.f1610i);
                        }
                        break;
                    case 87:
                        StringBuilder sb2 = new StringBuilder(str3);
                        str = str3;
                        sb2.append(Integer.toHexString(index2));
                        sb2.append("   ");
                        sb2.append(sparseIntArray.get(index2));
                        Log.w("ConstraintSet", sb2.toString());
                        break;
                    case 88:
                    case 89:
                    case 90:
                    default:
                        str = str3;
                        Log.w("ConstraintSet", "Unknown attribute 0x" + Integer.toHexString(index2) + "   " + sparseIntArray.get(index2));
                        break;
                    case 91:
                        kVar.f1592q = h(typedArrayObtainStyledAttributes, index2, kVar.f1592q);
                        str = str3;
                        break;
                    case 92:
                        kVar.f1593r = h(typedArrayObtainStyledAttributes, index2, kVar.f1593r);
                        str = str3;
                        break;
                    case 93:
                        kVar.L = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, kVar.L);
                        str = str3;
                        break;
                    case 94:
                        kVar.S = typedArrayObtainStyledAttributes.getDimensionPixelSize(index2, kVar.S);
                        str = str3;
                        break;
                    case 95:
                        i(kVar, typedArrayObtainStyledAttributes, index2, 0);
                        str = str3;
                        break;
                    case 96:
                        i(kVar, typedArrayObtainStyledAttributes, index2, 1);
                        str = str3;
                        break;
                    case 97:
                        kVar.f1590o0 = typedArrayObtainStyledAttributes.getInt(index2, kVar.f1590o0);
                        str = str3;
                        break;
                }
                i14++;
                indexCount2 = i15;
                str3 = str;
            }
            if (kVar.f1580j0 != null) {
                kVar.f1578i0 = null;
            }
        }
        typedArrayObtainStyledAttributes.recycle();
        return jVar;
    }

    public static int h(TypedArray typedArray, int i6, int i10) {
        int resourceId = typedArray.getResourceId(i6, i10);
        return resourceId == -1 ? typedArray.getInt(i6, -1) : resourceId;
    }

    /* JADX WARN: Code duplicated, block: B:110:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:19:0x0033  */
    /* JADX WARN: Code duplicated, block: B:21:0x0037  */
    /* JADX WARN: Code duplicated, block: B:22:0x003c  */
    /* JADX WARN: Code duplicated, block: B:23:0x0041  */
    /* JADX WARN: Code duplicated, block: B:25:0x0045  */
    /* JADX WARN: Code duplicated, block: B:27:0x0049  */
    /* JADX WARN: Code duplicated, block: B:28:0x004e  */
    /* JADX WARN: Code duplicated, block: B:29:0x0053  */
    /* JADX WARN: Code duplicated, block: B:31:0x0057  */
    /* JADX WARN: Code duplicated, block: B:33:0x005b  */
    /* JADX WARN: Code duplicated, block: B:34:0x0064  */
    public static void i(Object obj, TypedArray typedArray, int i6, int i10) {
        int dimensionPixelSize;
        i iVar;
        k kVar;
        d dVar;
        if (obj == null) {
            return;
        }
        int i11 = typedArray.peekValue(i6).type;
        boolean z2 = true;
        int i12 = 0;
        if (i11 != 3) {
            if (i11 != 5) {
                dimensionPixelSize = typedArray.getInt(i6, 0);
                if (dimensionPixelSize == -4) {
                    i12 = -2;
                } else if (dimensionPixelSize == -3 || (dimensionPixelSize != -2 && dimensionPixelSize != -1)) {
                    z2 = false;
                }
                if (obj instanceof d) {
                    dVar = (d) obj;
                    if (i10 == 0) {
                        ((ViewGroup.MarginLayoutParams) dVar).width = i12;
                        dVar.W = z2;
                        return;
                    } else {
                        ((ViewGroup.MarginLayoutParams) dVar).height = i12;
                        dVar.X = z2;
                        return;
                    }
                }
                if (obj instanceof k) {
                    kVar = (k) obj;
                    if (i10 == 0) {
                        kVar.f1564b = i12;
                        kVar.f1584l0 = z2;
                        return;
                    } else {
                        kVar.f1566c = i12;
                        kVar.f1586m0 = z2;
                        return;
                    }
                }
                if (obj instanceof i) {
                    iVar = (i) obj;
                    if (i10 == 0) {
                        iVar.b(23, i12);
                        iVar.d(80, z2);
                        return;
                    } else {
                        iVar.b(21, i12);
                        iVar.d(81, z2);
                        return;
                    }
                }
                return;
            }
            dimensionPixelSize = typedArray.getDimensionPixelSize(i6, 0);
            z2 = false;
            i12 = dimensionPixelSize;
            if (obj instanceof d) {
                dVar = (d) obj;
                if (i10 == 0) {
                    ((ViewGroup.MarginLayoutParams) dVar).width = i12;
                    dVar.W = z2;
                    return;
                } else {
                    ((ViewGroup.MarginLayoutParams) dVar).height = i12;
                    dVar.X = z2;
                    return;
                }
            }
            if (obj instanceof k) {
                kVar = (k) obj;
                if (i10 == 0) {
                    kVar.f1564b = i12;
                    kVar.f1584l0 = z2;
                    return;
                } else {
                    kVar.f1566c = i12;
                    kVar.f1586m0 = z2;
                    return;
                }
            }
            if (obj instanceof i) {
                iVar = (i) obj;
                if (i10 == 0) {
                    iVar.b(23, i12);
                    iVar.d(80, z2);
                    return;
                } else {
                    iVar.b(21, i12);
                    iVar.d(81, z2);
                    return;
                }
            }
            return;
        }
        String string = typedArray.getString(i6);
        if (string == null) {
            return;
        }
        int iIndexOf = string.indexOf(61);
        int length = string.length();
        if (iIndexOf <= 0 || iIndexOf >= length - 1) {
            return;
        }
        String strSubstring = string.substring(0, iIndexOf);
        String strSubstring2 = string.substring(iIndexOf + 1);
        if (strSubstring2.length() > 0) {
            String strTrim = strSubstring.trim();
            String strTrim2 = strSubstring2.trim();
            if ("ratio".equalsIgnoreCase(strTrim)) {
                if (obj instanceof d) {
                    d dVar2 = (d) obj;
                    if (i10 == 0) {
                        ((ViewGroup.MarginLayoutParams) dVar2).width = 0;
                    } else {
                        ((ViewGroup.MarginLayoutParams) dVar2).height = 0;
                    }
                    j(dVar2, strTrim2);
                    return;
                }
                if (obj instanceof k) {
                    ((k) obj).f1599y = strTrim2;
                    return;
                } else {
                    if (obj instanceof i) {
                        ((i) obj).c(5, strTrim2);
                        return;
                    }
                    return;
                }
            }
            try {
                if ("weight".equalsIgnoreCase(strTrim)) {
                    float f10 = Float.parseFloat(strTrim2);
                    if (obj instanceof d) {
                        d dVar3 = (d) obj;
                        if (i10 == 0) {
                            ((ViewGroup.MarginLayoutParams) dVar3).width = 0;
                            dVar3.H = f10;
                        } else {
                            ((ViewGroup.MarginLayoutParams) dVar3).height = 0;
                            dVar3.I = f10;
                        }
                    } else if (obj instanceof k) {
                        k kVar2 = (k) obj;
                        if (i10 == 0) {
                            kVar2.f1564b = 0;
                            kVar2.U = f10;
                        } else {
                            kVar2.f1566c = 0;
                            kVar2.T = f10;
                        }
                    } else if (obj instanceof i) {
                        i iVar2 = (i) obj;
                        if (i10 == 0) {
                            iVar2.b(23, 0);
                            iVar2.a(f10, 39);
                        } else {
                            iVar2.b(21, 0);
                            iVar2.a(f10, 40);
                        }
                    }
                } else {
                    if (!"parent".equalsIgnoreCase(strTrim)) {
                        return;
                    }
                    float fMax = Math.max(0.0f, Math.min(1.0f, Float.parseFloat(strTrim2)));
                    if (obj instanceof d) {
                        d dVar4 = (d) obj;
                        if (i10 == 0) {
                            ((ViewGroup.MarginLayoutParams) dVar4).width = 0;
                            dVar4.R = fMax;
                            dVar4.L = 2;
                        } else {
                            ((ViewGroup.MarginLayoutParams) dVar4).height = 0;
                            dVar4.S = fMax;
                            dVar4.M = 2;
                        }
                    } else if (obj instanceof k) {
                        k kVar3 = (k) obj;
                        if (i10 == 0) {
                            kVar3.f1564b = 0;
                            kVar3.f1569d0 = fMax;
                            kVar3.X = 2;
                        } else {
                            kVar3.f1566c = 0;
                            kVar3.f1571e0 = fMax;
                            kVar3.Y = 2;
                        }
                    } else if (obj instanceof i) {
                        i iVar3 = (i) obj;
                        if (i10 == 0) {
                            iVar3.b(23, 0);
                            iVar3.b(54, 2);
                        } else {
                            iVar3.b(21, 0);
                            iVar3.b(55, 2);
                        }
                    }
                }
            } catch (NumberFormatException unused) {
            }
        }
    }

    public static void j(d dVar, String str) {
        if (str != null) {
            int length = str.length();
            int iIndexOf = str.indexOf(44);
            int i6 = 0;
            int i10 = -1;
            if (iIndexOf > 0 && iIndexOf < length - 1) {
                String strSubstring = str.substring(0, iIndexOf);
                if (!strSubstring.equalsIgnoreCase("W")) {
                    i6 = strSubstring.equalsIgnoreCase("H") ? 1 : -1;
                }
                i10 = i6;
                i6 = iIndexOf + 1;
            }
            int iIndexOf2 = str.indexOf(58);
            try {
                if (iIndexOf2 < 0 || iIndexOf2 >= length - 1) {
                    String strSubstring2 = str.substring(i6);
                    if (strSubstring2.length() > 0) {
                        Float.parseFloat(strSubstring2);
                    }
                } else {
                    String strSubstring3 = str.substring(i6, iIndexOf2);
                    String strSubstring4 = str.substring(iIndexOf2 + 1);
                    if (strSubstring3.length() > 0 && strSubstring4.length() > 0) {
                        float f10 = Float.parseFloat(strSubstring3);
                        float f11 = Float.parseFloat(strSubstring4);
                        if (f10 > 0.0f && f11 > 0.0f) {
                            if (i10 == 1) {
                                Math.abs(f11 / f10);
                            } else {
                                Math.abs(f10 / f11);
                            }
                        }
                    }
                }
            } catch (NumberFormatException unused) {
            }
        }
        dVar.G = str;
    }

    public final void a(ConstraintLayout constraintLayout) {
        b(constraintLayout);
        constraintLayout.setConstraintSet(null);
        constraintLayout.requestLayout();
    }

    public final void b(ConstraintLayout constraintLayout) {
        int i6;
        int i10;
        String resourceEntryName;
        o oVar = this;
        int childCount = constraintLayout.getChildCount();
        HashMap map = oVar.f1634c;
        HashSet<Integer> hashSet = new HashSet(map.keySet());
        int i11 = 0;
        while (i11 < childCount) {
            View childAt = constraintLayout.getChildAt(i11);
            int id2 = childAt.getId();
            if (!map.containsKey(Integer.valueOf(id2))) {
                StringBuilder sb2 = new StringBuilder("id unknown ");
                try {
                    resourceEntryName = childAt.getContext().getResources().getResourceEntryName(childAt.getId());
                } catch (Exception unused) {
                    resourceEntryName = "UNKNOWN";
                }
                sb2.append(resourceEntryName);
                Log.w("ConstraintSet", sb2.toString());
            } else {
                if (oVar.f1633b && id2 == -1) {
                    throw new RuntimeException("All children of ConstraintLayout must have ids to use ConstraintSet");
                }
                if (id2 != -1) {
                    if (map.containsKey(Integer.valueOf(id2))) {
                        hashSet.remove(Integer.valueOf(id2));
                        j jVar = (j) map.get(Integer.valueOf(id2));
                        if (jVar != null) {
                            if (childAt instanceof Barrier) {
                                k kVar = jVar.f1558d;
                                kVar.f1576h0 = 1;
                                Barrier barrier = (Barrier) childAt;
                                barrier.setId(id2);
                                barrier.setType(kVar.f0);
                                barrier.setMargin(kVar.f1574g0);
                                barrier.setAllowsGoneWidget(kVar.f1588n0);
                                int[] iArr = kVar.f1578i0;
                                if (iArr != null) {
                                    barrier.setReferencedIds(iArr);
                                } else {
                                    String str = kVar.f1580j0;
                                    if (str != null) {
                                        int[] iArrE = e(barrier, str);
                                        kVar.f1578i0 = iArrE;
                                        barrier.setReferencedIds(iArrE);
                                    }
                                }
                            }
                            d dVar = (d) childAt.getLayoutParams();
                            dVar.a();
                            jVar.a(dVar);
                            HashMap map2 = jVar.f1560f;
                            Class<?> cls = childAt.getClass();
                            Iterator it = map2.keySet().iterator();
                            while (it.hasNext()) {
                                String str2 = (String) it.next();
                                a aVar = (a) map2.get(str2);
                                HashMap map3 = map2;
                                String strQ = !aVar.f1465a ? android.support.v4.media.e.q("set", str2) : str2;
                                Iterator it2 = it;
                                try {
                                    switch (b3.g(aVar.f1466b)) {
                                        case 0:
                                            i10 = childCount;
                                            cls.getMethod(strQ, Integer.TYPE).invoke(childAt, Integer.valueOf(aVar.f1467c));
                                            break;
                                        case 1:
                                            i10 = childCount;
                                            cls.getMethod(strQ, Float.TYPE).invoke(childAt, Float.valueOf(aVar.f1468d));
                                            break;
                                        case 2:
                                            i10 = childCount;
                                            cls.getMethod(strQ, Integer.TYPE).invoke(childAt, Integer.valueOf(aVar.f1471g));
                                            break;
                                        case 3:
                                            i10 = childCount;
                                            Method method = cls.getMethod(strQ, Drawable.class);
                                            ColorDrawable colorDrawable = new ColorDrawable();
                                            colorDrawable.setColor(aVar.f1471g);
                                            method.invoke(childAt, colorDrawable);
                                            break;
                                        case 4:
                                            i10 = childCount;
                                            cls.getMethod(strQ, CharSequence.class).invoke(childAt, aVar.f1469e);
                                            break;
                                        case 5:
                                            i10 = childCount;
                                            cls.getMethod(strQ, Boolean.TYPE).invoke(childAt, Boolean.valueOf(aVar.f1470f));
                                            break;
                                        case 6:
                                            i10 = childCount;
                                            cls.getMethod(strQ, Float.TYPE).invoke(childAt, Float.valueOf(aVar.f1468d));
                                            break;
                                        case 7:
                                            i10 = childCount;
                                            try {
                                                cls.getMethod(strQ, Integer.TYPE).invoke(childAt, Integer.valueOf(aVar.f1467c));
                                            } catch (IllegalAccessException e3) {
                                                e = e3;
                                                StringBuilder sbT = android.support.v4.media.e.t(" Custom Attribute \"", str2, "\" not found on ");
                                                sbT.append(cls.getName());
                                                Log.e("TransitionLayout", sbT.toString());
                                                e.printStackTrace();
                                            } catch (NoSuchMethodException e10) {
                                                e = e10;
                                                Log.e("TransitionLayout", e.getMessage());
                                                Log.e("TransitionLayout", " Custom Attribute \"" + str2 + "\" not found on " + cls.getName());
                                                Log.e("TransitionLayout", cls.getName() + " must have a method " + strQ);
                                            } catch (InvocationTargetException e11) {
                                                e = e11;
                                                StringBuilder sbT2 = android.support.v4.media.e.t(" Custom Attribute \"", str2, "\" not found on ");
                                                sbT2.append(cls.getName());
                                                Log.e("TransitionLayout", sbT2.toString());
                                                e.printStackTrace();
                                            }
                                            break;
                                        default:
                                            i10 = childCount;
                                            break;
                                    }
                                } catch (IllegalAccessException e12) {
                                    e = e12;
                                    i10 = childCount;
                                } catch (NoSuchMethodException e13) {
                                    e = e13;
                                    i10 = childCount;
                                } catch (InvocationTargetException e14) {
                                    e = e14;
                                    i10 = childCount;
                                }
                                map2 = map3;
                                it = it2;
                                childCount = i10;
                            }
                            i6 = childCount;
                            childAt.setLayoutParams(dVar);
                            m mVar = jVar.f1556b;
                            if (mVar.f1612b == 0) {
                                childAt.setVisibility(mVar.f1611a);
                            }
                            childAt.setAlpha(mVar.f1613c);
                            n nVar = jVar.f1559e;
                            childAt.setRotation(nVar.f1616a);
                            childAt.setRotationX(nVar.f1617b);
                            childAt.setRotationY(nVar.f1618c);
                            childAt.setScaleX(nVar.f1619d);
                            childAt.setScaleY(nVar.f1620e);
                            if (nVar.f1623h != -1) {
                                View viewFindViewById = ((View) childAt.getParent()).findViewById(nVar.f1623h);
                                if (viewFindViewById != null) {
                                    float bottom = (viewFindViewById.getBottom() + viewFindViewById.getTop()) / 2.0f;
                                    float right = (viewFindViewById.getRight() + viewFindViewById.getLeft()) / 2.0f;
                                    if (childAt.getRight() - childAt.getLeft() > 0 && childAt.getBottom() - childAt.getTop() > 0) {
                                        float left = right - childAt.getLeft();
                                        float top = bottom - childAt.getTop();
                                        childAt.setPivotX(left);
                                        childAt.setPivotY(top);
                                    }
                                }
                            } else {
                                if (!Float.isNaN(nVar.f1621f)) {
                                    childAt.setPivotX(nVar.f1621f);
                                }
                                if (!Float.isNaN(nVar.f1622g)) {
                                    childAt.setPivotY(nVar.f1622g);
                                }
                            }
                            childAt.setTranslationX(nVar.f1624i);
                            childAt.setTranslationY(nVar.f1625j);
                            childAt.setTranslationZ(nVar.f1626k);
                            if (nVar.f1627l) {
                                childAt.setElevation(nVar.f1628m);
                            }
                        }
                    } else {
                        i6 = childCount;
                        Log.v("ConstraintSet", "WARNING NO CONSTRAINTS for view " + id2);
                    }
                }
                i11++;
                oVar = this;
                childCount = i6;
            }
            i6 = childCount;
            i11++;
            oVar = this;
            childCount = i6;
        }
        int i12 = childCount;
        for (Integer num : hashSet) {
            j jVar2 = (j) map.get(num);
            if (jVar2 != null) {
                k kVar2 = jVar2.f1558d;
                if (kVar2.f1576h0 == 1) {
                    Barrier barrier2 = new Barrier(constraintLayout.getContext());
                    barrier2.setId(num.intValue());
                    int[] iArr2 = kVar2.f1578i0;
                    if (iArr2 != null) {
                        barrier2.setReferencedIds(iArr2);
                    } else {
                        String str3 = kVar2.f1580j0;
                        if (str3 != null) {
                            int[] iArrE2 = e(barrier2, str3);
                            kVar2.f1578i0 = iArrE2;
                            barrier2.setReferencedIds(iArrE2);
                        }
                    }
                    barrier2.setType(kVar2.f0);
                    barrier2.setMargin(kVar2.f1574g0);
                    d dVarGenerateDefaultLayoutParams = constraintLayout.generateDefaultLayoutParams();
                    barrier2.f();
                    jVar2.a(dVarGenerateDefaultLayoutParams);
                    constraintLayout.addView(barrier2, dVarGenerateDefaultLayoutParams);
                }
                if (kVar2.f1562a) {
                    View guideline = new Guideline(constraintLayout.getContext());
                    guideline.setId(num.intValue());
                    d dVarGenerateDefaultLayoutParams2 = constraintLayout.generateDefaultLayoutParams();
                    jVar2.a(dVarGenerateDefaultLayoutParams2);
                    constraintLayout.addView(guideline, dVarGenerateDefaultLayoutParams2);
                }
            }
        }
        for (int i13 = 0; i13 < i12; i13++) {
            View childAt2 = constraintLayout.getChildAt(i13);
            if (childAt2 instanceof b) {
                ((b) childAt2).getClass();
            }
        }
    }

    public final void c(Context context, int i6) {
        d((ConstraintLayout) LayoutInflater.from(context).inflate(i6, (ViewGroup) null));
    }

    public final void d(ConstraintLayout constraintLayout) {
        int i6;
        int i10;
        o oVar = this;
        int childCount = constraintLayout.getChildCount();
        HashMap map = oVar.f1634c;
        map.clear();
        int i11 = 0;
        while (i11 < childCount) {
            View childAt = constraintLayout.getChildAt(i11);
            d dVar = (d) childAt.getLayoutParams();
            int id2 = childAt.getId();
            if (oVar.f1633b && id2 == -1) {
                throw new RuntimeException("All children of ConstraintLayout must have ids to use ConstraintSet");
            }
            if (!map.containsKey(Integer.valueOf(id2))) {
                map.put(Integer.valueOf(id2), new j());
            }
            j jVar = (j) map.get(Integer.valueOf(id2));
            if (jVar == null) {
                i6 = childCount;
            } else {
                HashMap map2 = oVar.f1632a;
                HashMap map3 = new HashMap();
                Class<?> cls = childAt.getClass();
                for (String str : map2.keySet()) {
                    a aVar = (a) map2.get(str);
                    try {
                        if (str.equals("BackgroundColor")) {
                            map3.put(str, new a(aVar, Integer.valueOf(((ColorDrawable) childAt.getBackground()).getColor())));
                        } else {
                            i10 = childCount;
                            try {
                                map3.put(str, new a(aVar, cls.getMethod("getMap" + str, new Class[0]).invoke(childAt, new Object[0])));
                            } catch (IllegalAccessException e3) {
                                e = e3;
                                e.printStackTrace();
                            } catch (NoSuchMethodException e10) {
                                e = e10;
                                e.printStackTrace();
                            } catch (InvocationTargetException e11) {
                                e = e11;
                                e.printStackTrace();
                            }
                            childCount = i10;
                        }
                    } catch (IllegalAccessException e12) {
                        e = e12;
                        i10 = childCount;
                    } catch (NoSuchMethodException e13) {
                        e = e13;
                        i10 = childCount;
                    } catch (InvocationTargetException e14) {
                        e = e14;
                        i10 = childCount;
                    }
                }
                i6 = childCount;
                jVar.f1560f = map3;
                jVar.f1555a = id2;
                int i12 = dVar.f1488e;
                k kVar = jVar.f1558d;
                kVar.f1575h = i12;
                kVar.f1577i = dVar.f1490f;
                kVar.f1579j = dVar.f1491g;
                kVar.f1581k = dVar.f1493h;
                kVar.f1583l = dVar.f1495i;
                kVar.f1585m = dVar.f1497j;
                kVar.f1587n = dVar.f1499k;
                kVar.f1589o = dVar.f1501l;
                kVar.f1591p = dVar.f1503m;
                kVar.f1592q = dVar.f1505n;
                kVar.f1593r = dVar.f1507o;
                kVar.f1594s = dVar.f1513s;
                kVar.f1595t = dVar.f1514t;
                kVar.f1596u = dVar.f1515u;
                kVar.f1597v = dVar.f1516v;
                kVar.w = dVar.E;
                kVar.f1598x = dVar.F;
                kVar.f1599y = dVar.G;
                kVar.f1600z = dVar.f1509p;
                kVar.A = dVar.f1511q;
                kVar.B = dVar.f1512r;
                kVar.C = dVar.T;
                kVar.D = dVar.U;
                kVar.E = dVar.V;
                kVar.f1572f = dVar.f1484c;
                kVar.f1568d = dVar.f1480a;
                kVar.f1570e = dVar.f1482b;
                kVar.f1564b = ((ViewGroup.MarginLayoutParams) dVar).width;
                kVar.f1566c = ((ViewGroup.MarginLayoutParams) dVar).height;
                kVar.F = ((ViewGroup.MarginLayoutParams) dVar).leftMargin;
                kVar.G = ((ViewGroup.MarginLayoutParams) dVar).rightMargin;
                kVar.H = ((ViewGroup.MarginLayoutParams) dVar).topMargin;
                kVar.I = ((ViewGroup.MarginLayoutParams) dVar).bottomMargin;
                kVar.L = dVar.D;
                kVar.T = dVar.I;
                kVar.U = dVar.H;
                kVar.W = dVar.K;
                kVar.V = dVar.J;
                kVar.f1584l0 = dVar.W;
                kVar.f1586m0 = dVar.X;
                kVar.X = dVar.L;
                kVar.Y = dVar.M;
                kVar.Z = dVar.P;
                kVar.f1563a0 = dVar.Q;
                kVar.f1565b0 = dVar.N;
                kVar.f1567c0 = dVar.O;
                kVar.f1569d0 = dVar.R;
                kVar.f1571e0 = dVar.S;
                kVar.f1582k0 = dVar.Y;
                kVar.N = dVar.f1517x;
                kVar.P = dVar.f1519z;
                kVar.M = dVar.w;
                kVar.O = dVar.f1518y;
                kVar.R = dVar.A;
                kVar.Q = dVar.B;
                kVar.S = dVar.C;
                kVar.f1590o0 = dVar.Z;
                kVar.J = dVar.getMarginEnd();
                kVar.K = dVar.getMarginStart();
                int visibility = childAt.getVisibility();
                m mVar = jVar.f1556b;
                mVar.f1611a = visibility;
                mVar.f1613c = childAt.getAlpha();
                float rotation = childAt.getRotation();
                n nVar = jVar.f1559e;
                nVar.f1616a = rotation;
                nVar.f1617b = childAt.getRotationX();
                nVar.f1618c = childAt.getRotationY();
                nVar.f1619d = childAt.getScaleX();
                nVar.f1620e = childAt.getScaleY();
                float pivotX = childAt.getPivotX();
                float pivotY = childAt.getPivotY();
                if (pivotX != 0.0d || pivotY != 0.0d) {
                    nVar.f1621f = pivotX;
                    nVar.f1622g = pivotY;
                }
                nVar.f1624i = childAt.getTranslationX();
                nVar.f1625j = childAt.getTranslationY();
                nVar.f1626k = childAt.getTranslationZ();
                if (nVar.f1627l) {
                    nVar.f1628m = childAt.getElevation();
                }
                if (childAt instanceof Barrier) {
                    Barrier barrier = (Barrier) childAt;
                    kVar.f1588n0 = barrier.getAllowsGoneWidget();
                    kVar.f1578i0 = barrier.getReferencedIds();
                    kVar.f0 = barrier.getType();
                    kVar.f1574g0 = barrier.getMargin();
                }
            }
            i11++;
            oVar = this;
            childCount = i6;
        }
    }

    public final void g(Context context, int i6) {
        XmlResourceParser xml = context.getResources().getXml(i6);
        try {
            for (int eventType = xml.getEventType(); eventType != 1; eventType = xml.next()) {
                if (eventType == 0) {
                    xml.getName();
                } else if (eventType == 2) {
                    String name = xml.getName();
                    j jVarF = f(context, Xml.asAttributeSet(xml), false);
                    if (name.equalsIgnoreCase("Guideline")) {
                        jVarF.f1558d.f1562a = true;
                    }
                    this.f1634c.put(Integer.valueOf(jVarF.f1555a), jVarF);
                }
            }
        } catch (IOException e3) {
            e3.printStackTrace();
        } catch (XmlPullParserException e10) {
            e10.printStackTrace();
        }
    }
}
