package w8;

import android.database.Cursor;
import android.graphics.Bitmap;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HoneyPositionData;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.entity.MultiDisplayPosition;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import f3.l0;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Object f24826a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Object f24827b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Object f24828c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Object f24829d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object f24830e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Object f24831f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public Object f24832g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f24833h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Object f24834i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Object f24835j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Object f24836k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Object f24837l;

    public d(f3.d0 d0Var) {
        this.f24830e = new y();
        this.f24831f = new oc.a();
        this.f24826a = d0Var;
        int i6 = 0;
        this.f24827b = new a(this, d0Var, i6);
        int i10 = 1;
        this.f24828c = new a(this, d0Var, i10);
        int i11 = 2;
        this.f24829d = new a(this, d0Var, i11);
        this.f24832g = new b(this, d0Var, i6);
        this.f24833h = new b(this, d0Var, i10);
        this.f24834i = new c(d0Var, i6);
        this.f24835j = new c(d0Var, i10);
        this.f24836k = new c(d0Var, i11);
        this.f24837l = new c(d0Var, 3);
    }

    public static void b(g.b bVar) {
        if (bVar instanceof w6.j) {
        } else if (bVar instanceof w6.d) {
        }
    }

    public final w6.k a() {
        return new w6.k(this);
    }

    public final ArrayList c() throws Throwable {
        l0 l0Var;
        d dVar = this;
        l0 l0VarY = l0.Y(0, "SELECT * FROM item_group");
        ((f3.d0) dVar.f24826a).b();
        Cursor cursorT = zn.a.T((f3.d0) dVar.f24826a, l0VarY);
        try {
            int iU = xn.s.u(cursorT, "id");
            int iU2 = xn.s.u(cursorT, SALogging.Constants.Detail.KEY_TYPE);
            int iU3 = xn.s.u(cursorT, "container_id");
            int iU4 = xn.s.u(cursorT, "item_group_position");
            int iU5 = xn.s.u(cursorT, "grid_x");
            int iU6 = xn.s.u(cursorT, "grid_y");
            int iU7 = xn.s.u(cursorT, ExternalMethodEvent.RANK);
            int iU8 = xn.s.u(cursorT, "display_type");
            int iU9 = xn.s.u(cursorT, "background");
            int iU10 = xn.s.u(cursorT, "arrangement");
            int iU11 = xn.s.u(cursorT, "alpha");
            int iU12 = xn.s.u(cursorT, "scale");
            int iU13 = xn.s.u(cursorT, "angle");
            l0Var = l0VarY;
            try {
                int iU14 = xn.s.u(cursorT, "reference_package_name");
                int iU15 = xn.s.u(cursorT, "extend_style");
                int i6 = iU13;
                ArrayList arrayList = new ArrayList(cursorT.getCount());
                while (cursorT.moveToNext()) {
                    int i10 = cursorT.getInt(iU);
                    String string = cursorT.isNull(iU2) ? null : cursorT.getString(iU2);
                    int i11 = cursorT.getInt(iU3);
                    String string2 = cursorT.isNull(iU4) ? null : cursorT.getString(iU4);
                    ((y) dVar.f24830e).getClass();
                    HoneyPositionData honeyPositionDataD = y.d(string2);
                    int i12 = cursorT.getInt(iU5);
                    int i13 = cursorT.getInt(iU6);
                    int i14 = cursorT.getInt(iU7);
                    int i15 = cursorT.getInt(iU8);
                    ((y) dVar.f24830e).getClass();
                    DisplayType displayTypeF = y.f(i15);
                    byte[] blob = cursorT.isNull(iU9) ? null : cursorT.getBlob(iU9);
                    ((oc.a) dVar.f24831f).getClass();
                    Bitmap bitmapA = oc.a.A(blob);
                    int i16 = cursorT.getInt(iU10);
                    float f10 = cursorT.getFloat(iU11);
                    float f11 = cursorT.getFloat(iU12);
                    int i17 = i6;
                    float f12 = cursorT.getFloat(i17);
                    int i18 = iU14;
                    String string3 = cursorT.isNull(i18) ? null : cursorT.getString(i18);
                    int i19 = cursorT.getInt(iU15);
                    iU15 = iU15;
                    arrayList.add(new ItemGroupData(i10, string, i11, honeyPositionDataD, i12, i13, i14, displayTypeF, bitmapA, i16, f10, f11, f12, string3, i19));
                    dVar = this;
                    i6 = i17;
                    iU14 = i18;
                    iU = iU;
                }
                cursorT.close();
                l0Var.Z();
                return arrayList;
            } catch (Throwable th2) {
                th = th2;
                cursorT.close();
                l0Var.Z();
                throw th;
            }
        } catch (Throwable th3) {
            th = th3;
            l0Var = l0VarY;
        }
    }

    public final ArrayList d() throws Throwable {
        l0 l0Var;
        d dVar = this;
        l0 l0VarY = l0.Y(0, "SELECT * FROM item");
        ((f3.d0) dVar.f24826a).b();
        Cursor cursorT = zn.a.T((f3.d0) dVar.f24826a, l0VarY);
        try {
            int iU = xn.s.u(cursorT, "id");
            int iU2 = xn.s.u(cursorT, SALogging.Constants.Detail.KEY_TYPE);
            int iU3 = xn.s.u(cursorT, "title");
            int iU4 = xn.s.u(cursorT, "intent");
            int iU5 = xn.s.u(cursorT, "component");
            int iU6 = xn.s.u(cursorT, "app_widget_id");
            int iU7 = xn.s.u(cursorT, ParserConstants.ATTR_ICON);
            int iU8 = xn.s.u(cursorT, "icon_package");
            int iU9 = xn.s.u(cursorT, "icon_resource");
            int iU10 = xn.s.u(cursorT, ParserConstants.ATTR_OPTIONS);
            int iU11 = xn.s.u(cursorT, ParserConstants.ATTR_COLOR);
            int iU12 = xn.s.u(cursorT, "profile_id");
            int iU13 = xn.s.u(cursorT, "restored");
            l0Var = l0VarY;
            try {
                int iU14 = xn.s.u(cursorT, ParserConstants.ATTR_HIDDEN);
                int iU15 = xn.s.u(cursorT, ParserConstants.ATTR_SPAN_X);
                int iU16 = xn.s.u(cursorT, ParserConstants.ATTR_SPAN_Y);
                int iU17 = xn.s.u(cursorT, ExternalMethodEvent.RANK);
                int iU18 = xn.s.u(cursorT, "item_position");
                int iU19 = xn.s.u(cursorT, "position_x");
                int iU20 = xn.s.u(cursorT, "position_y");
                int iU21 = xn.s.u(cursorT, "container_type");
                int iU22 = xn.s.u(cursorT, "container_id");
                int iU23 = xn.s.u(cursorT, "alpha");
                int iU24 = xn.s.u(cursorT, "scale");
                int iU25 = xn.s.u(cursorT, "angle");
                int iU26 = xn.s.u(cursorT, "reference_package_name");
                int iU27 = xn.s.u(cursorT, "extend_style");
                int i6 = iU13;
                ArrayList arrayList = new ArrayList(cursorT.getCount());
                while (cursorT.moveToNext()) {
                    int i10 = cursorT.getInt(iU);
                    String string = cursorT.isNull(iU2) ? null : cursorT.getString(iU2);
                    ((y) dVar.f24830e).getClass();
                    ItemType itemTypeH = y.h(string);
                    String string2 = cursorT.isNull(iU3) ? null : cursorT.getString(iU3);
                    String string3 = cursorT.isNull(iU4) ? null : cursorT.getString(iU4);
                    String string4 = cursorT.isNull(iU5) ? null : cursorT.getString(iU5);
                    int i11 = cursorT.getInt(iU6);
                    byte[] blob = cursorT.isNull(iU7) ? null : cursorT.getBlob(iU7);
                    ((oc.a) dVar.f24831f).getClass();
                    Bitmap bitmapA = oc.a.A(blob);
                    String string5 = cursorT.isNull(iU8) ? null : cursorT.getString(iU8);
                    String string6 = cursorT.isNull(iU9) ? null : cursorT.getString(iU9);
                    int i12 = cursorT.getInt(iU10);
                    int i13 = cursorT.getInt(iU11);
                    int i14 = cursorT.getInt(iU12);
                    int i15 = i6;
                    int i16 = cursorT.getInt(i15);
                    int i17 = iU14;
                    int i18 = cursorT.getInt(i17);
                    i6 = i15;
                    ((y) dVar.f24830e).getClass();
                    HiddenType hiddenTypeG = y.g(i18);
                    int i19 = iU15;
                    int i20 = cursorT.getInt(i19);
                    iU15 = i19;
                    int i21 = iU16;
                    int i22 = cursorT.getInt(i21);
                    iU16 = i21;
                    int i23 = iU17;
                    int i24 = cursorT.getInt(i23);
                    iU17 = i23;
                    iU18 = iU18;
                    String string7 = cursorT.isNull(iU18) ? null : cursorT.getString(iU18);
                    ((y) dVar.f24830e).getClass();
                    HoneyPositionData honeyPositionDataD = y.d(string7);
                    int i25 = iU19;
                    int i26 = cursorT.getInt(i25);
                    iU19 = i25;
                    int i27 = iU20;
                    int i28 = cursorT.getInt(i27);
                    iU20 = i27;
                    int i29 = iU21;
                    int i30 = cursorT.getInt(i29);
                    iU21 = i29;
                    ((y) dVar.f24830e).getClass();
                    ContainerType containerTypeE = y.e(i30);
                    int i31 = iU22;
                    int i32 = cursorT.getInt(i31);
                    int i33 = iU23;
                    float f10 = cursorT.getFloat(i33);
                    iU23 = i33;
                    int i34 = iU24;
                    float f11 = cursorT.getFloat(i34);
                    iU24 = i34;
                    int i35 = iU25;
                    float f12 = cursorT.getFloat(i35);
                    iU25 = i35;
                    iU26 = iU26;
                    String string8 = cursorT.isNull(iU26) ? null : cursorT.getString(iU26);
                    int i36 = cursorT.getInt(iU27);
                    iU27 = iU27;
                    arrayList.add(new ItemData(i10, itemTypeH, string2, string3, string4, i11, bitmapA, string5, string6, i12, i13, i14, i16, hiddenTypeG, i20, i22, i24, honeyPositionDataD, i26, i28, containerTypeE, i32, f10, f11, f12, string8, i36));
                    dVar = this;
                    iU22 = i31;
                    iU14 = i17;
                    iU = iU;
                }
                cursorT.close();
                l0Var.Z();
                return arrayList;
            } catch (Throwable th2) {
                th = th2;
                cursorT.close();
                l0Var.Z();
                throw th;
            }
        } catch (Throwable th3) {
            th = th3;
            l0Var = l0VarY;
        }
    }

    public final ArrayList e() {
        l0 l0VarY = l0.Y(0, "SELECT * FROM multi_display_position");
        ((f3.d0) this.f24826a).b();
        Cursor cursorT = zn.a.T((f3.d0) this.f24826a, l0VarY);
        try {
            int iU = xn.s.u(cursorT, "id");
            int iU2 = xn.s.u(cursorT, "item_id");
            int iU3 = xn.s.u(cursorT, "display_type");
            int iU4 = xn.s.u(cursorT, "container_type");
            int iU5 = xn.s.u(cursorT, "container_id");
            int iU6 = xn.s.u(cursorT, "position_x");
            int iU7 = xn.s.u(cursorT, "position_y");
            int iU8 = xn.s.u(cursorT, ExternalMethodEvent.RANK);
            ArrayList arrayList = new ArrayList(cursorT.getCount());
            while (cursorT.moveToNext()) {
                int i6 = cursorT.getInt(iU);
                int i10 = cursorT.getInt(iU2);
                int i11 = cursorT.getInt(iU3);
                ((y) this.f24830e).getClass();
                DisplayType displayTypeF = y.f(i11);
                int i12 = cursorT.getInt(iU4);
                ((y) this.f24830e).getClass();
                arrayList.add(new MultiDisplayPosition(i6, i10, displayTypeF, y.e(i12), cursorT.getInt(iU5), cursorT.getInt(iU6), cursorT.getInt(iU7), cursorT.getInt(iU8)));
            }
            cursorT.close();
            l0VarY.Z();
            return arrayList;
        } catch (Throwable th2) {
            cursorT.close();
            l0VarY.Z();
            throw th2;
        }
    }

    public final int f(String str, DisplayType displayType) {
        l0 l0VarY = l0.Y(2, "SELECT * FROM item_group WHERE type = ? AND display_type = ?");
        if (str == null) {
            l0VarY.L(1);
        } else {
            l0VarY.i(1, str);
        }
        ((y) this.f24830e).getClass();
        gi.k.m(displayType, "value");
        l0VarY.x(2, displayType.getValue());
        ((f3.d0) this.f24826a).b();
        Cursor cursorT = zn.a.T((f3.d0) this.f24826a, l0VarY);
        try {
            return cursorT.moveToFirst() ? cursorT.getInt(0) : 0;
        } finally {
            cursorT.close();
            l0VarY.Z();
        }
    }

    public final ArrayList g(int i6) throws Throwable {
        l0 l0Var;
        d dVar = this;
        l0 l0VarY = l0.Y(1, "SELECT * FROM item WHERE container_type = 1 and container_id = ? ORDER BY rank");
        l0VarY.x(1, i6);
        ((f3.d0) dVar.f24826a).b();
        Cursor cursorT = zn.a.T((f3.d0) dVar.f24826a, l0VarY);
        try {
            int iU = xn.s.u(cursorT, "id");
            int iU2 = xn.s.u(cursorT, SALogging.Constants.Detail.KEY_TYPE);
            int iU3 = xn.s.u(cursorT, "title");
            int iU4 = xn.s.u(cursorT, "intent");
            int iU5 = xn.s.u(cursorT, "component");
            int iU6 = xn.s.u(cursorT, "app_widget_id");
            int iU7 = xn.s.u(cursorT, ParserConstants.ATTR_ICON);
            int iU8 = xn.s.u(cursorT, "icon_package");
            int iU9 = xn.s.u(cursorT, "icon_resource");
            int iU10 = xn.s.u(cursorT, ParserConstants.ATTR_OPTIONS);
            int iU11 = xn.s.u(cursorT, ParserConstants.ATTR_COLOR);
            int iU12 = xn.s.u(cursorT, "profile_id");
            int iU13 = xn.s.u(cursorT, "restored");
            l0Var = l0VarY;
            try {
                int iU14 = xn.s.u(cursorT, ParserConstants.ATTR_HIDDEN);
                int iU15 = xn.s.u(cursorT, ParserConstants.ATTR_SPAN_X);
                int iU16 = xn.s.u(cursorT, ParserConstants.ATTR_SPAN_Y);
                int iU17 = xn.s.u(cursorT, ExternalMethodEvent.RANK);
                int iU18 = xn.s.u(cursorT, "item_position");
                int iU19 = xn.s.u(cursorT, "position_x");
                int iU20 = xn.s.u(cursorT, "position_y");
                int iU21 = xn.s.u(cursorT, "container_type");
                int iU22 = xn.s.u(cursorT, "container_id");
                int iU23 = xn.s.u(cursorT, "alpha");
                int iU24 = xn.s.u(cursorT, "scale");
                int iU25 = xn.s.u(cursorT, "angle");
                int iU26 = xn.s.u(cursorT, "reference_package_name");
                int iU27 = xn.s.u(cursorT, "extend_style");
                int i10 = iU13;
                ArrayList arrayList = new ArrayList(cursorT.getCount());
                while (cursorT.moveToNext()) {
                    int i11 = cursorT.getInt(iU);
                    String string = cursorT.isNull(iU2) ? null : cursorT.getString(iU2);
                    ((y) dVar.f24830e).getClass();
                    ItemType itemTypeH = y.h(string);
                    String string2 = cursorT.isNull(iU3) ? null : cursorT.getString(iU3);
                    String string3 = cursorT.isNull(iU4) ? null : cursorT.getString(iU4);
                    String string4 = cursorT.isNull(iU5) ? null : cursorT.getString(iU5);
                    int i12 = cursorT.getInt(iU6);
                    byte[] blob = cursorT.isNull(iU7) ? null : cursorT.getBlob(iU7);
                    ((oc.a) dVar.f24831f).getClass();
                    Bitmap bitmapA = oc.a.A(blob);
                    String string5 = cursorT.isNull(iU8) ? null : cursorT.getString(iU8);
                    String string6 = cursorT.isNull(iU9) ? null : cursorT.getString(iU9);
                    int i13 = cursorT.getInt(iU10);
                    int i14 = cursorT.getInt(iU11);
                    int i15 = cursorT.getInt(iU12);
                    int i16 = i10;
                    int i17 = cursorT.getInt(i16);
                    int i18 = iU14;
                    int i19 = cursorT.getInt(i18);
                    ((y) dVar.f24830e).getClass();
                    HiddenType hiddenTypeG = y.g(i19);
                    int i20 = iU15;
                    int i21 = cursorT.getInt(i20);
                    iU15 = i20;
                    int i22 = iU16;
                    int i23 = cursorT.getInt(i22);
                    iU16 = i22;
                    int i24 = iU17;
                    int i25 = cursorT.getInt(i24);
                    iU17 = i24;
                    int i26 = iU18;
                    String string7 = cursorT.isNull(i26) ? null : cursorT.getString(i26);
                    ((y) dVar.f24830e).getClass();
                    HoneyPositionData honeyPositionDataD = y.d(string7);
                    int i27 = iU19;
                    int i28 = cursorT.getInt(i27);
                    iU19 = i27;
                    int i29 = iU20;
                    int i30 = cursorT.getInt(i29);
                    iU20 = i29;
                    int i31 = iU21;
                    int i32 = cursorT.getInt(i31);
                    iU21 = i31;
                    ((y) dVar.f24830e).getClass();
                    ContainerType containerTypeE = y.e(i32);
                    int i33 = iU22;
                    int i34 = cursorT.getInt(i33);
                    int i35 = iU23;
                    float f10 = cursorT.getFloat(i35);
                    iU23 = i35;
                    int i36 = iU24;
                    float f11 = cursorT.getFloat(i36);
                    iU24 = i36;
                    int i37 = iU25;
                    float f12 = cursorT.getFloat(i37);
                    iU25 = i37;
                    iU26 = iU26;
                    String string8 = cursorT.isNull(iU26) ? null : cursorT.getString(iU26);
                    int i38 = cursorT.getInt(iU27);
                    iU27 = iU27;
                    arrayList.add(new ItemData(i11, itemTypeH, string2, string3, string4, i12, bitmapA, string5, string6, i13, i14, i15, i17, hiddenTypeG, i21, i23, i25, honeyPositionDataD, i28, i30, containerTypeE, i34, f10, f11, f12, string8, i38));
                    dVar = this;
                    iU22 = i33;
                    iU18 = i26;
                    iU = iU;
                    i10 = i16;
                    iU14 = i18;
                }
                cursorT.close();
                l0Var.Z();
                return arrayList;
            } catch (Throwable th2) {
                th = th2;
                cursorT.close();
                l0Var.Z();
                throw th;
            }
        } catch (Throwable th3) {
            th = th3;
            l0Var = l0VarY;
        }
    }

    public final ItemData h(int i6) throws Throwable {
        l0 l0Var;
        l0 l0VarY = l0.Y(1, "SELECT * FROM item WHERE id = ?");
        l0VarY.x(1, i6);
        ((f3.d0) this.f24826a).b();
        Cursor cursorT = zn.a.T((f3.d0) this.f24826a, l0VarY);
        try {
            int iU = xn.s.u(cursorT, "id");
            int iU2 = xn.s.u(cursorT, SALogging.Constants.Detail.KEY_TYPE);
            int iU3 = xn.s.u(cursorT, "title");
            int iU4 = xn.s.u(cursorT, "intent");
            int iU5 = xn.s.u(cursorT, "component");
            int iU6 = xn.s.u(cursorT, "app_widget_id");
            int iU7 = xn.s.u(cursorT, ParserConstants.ATTR_ICON);
            int iU8 = xn.s.u(cursorT, "icon_package");
            int iU9 = xn.s.u(cursorT, "icon_resource");
            int iU10 = xn.s.u(cursorT, ParserConstants.ATTR_OPTIONS);
            int iU11 = xn.s.u(cursorT, ParserConstants.ATTR_COLOR);
            int iU12 = xn.s.u(cursorT, "profile_id");
            int iU13 = xn.s.u(cursorT, "restored");
            l0Var = l0VarY;
            try {
                int iU14 = xn.s.u(cursorT, ParserConstants.ATTR_HIDDEN);
                int iU15 = xn.s.u(cursorT, ParserConstants.ATTR_SPAN_X);
                int iU16 = xn.s.u(cursorT, ParserConstants.ATTR_SPAN_Y);
                int iU17 = xn.s.u(cursorT, ExternalMethodEvent.RANK);
                int iU18 = xn.s.u(cursorT, "item_position");
                int iU19 = xn.s.u(cursorT, "position_x");
                int iU20 = xn.s.u(cursorT, "position_y");
                int iU21 = xn.s.u(cursorT, "container_type");
                int iU22 = xn.s.u(cursorT, "container_id");
                int iU23 = xn.s.u(cursorT, "alpha");
                int iU24 = xn.s.u(cursorT, "scale");
                int iU25 = xn.s.u(cursorT, "angle");
                int iU26 = xn.s.u(cursorT, "reference_package_name");
                int iU27 = xn.s.u(cursorT, "extend_style");
                ItemData itemData = null;
                if (cursorT.moveToFirst()) {
                    int i10 = cursorT.getInt(iU);
                    String string = cursorT.isNull(iU2) ? null : cursorT.getString(iU2);
                    ((y) this.f24830e).getClass();
                    ItemType itemTypeH = y.h(string);
                    String string2 = cursorT.isNull(iU3) ? null : cursorT.getString(iU3);
                    String string3 = cursorT.isNull(iU4) ? null : cursorT.getString(iU4);
                    String string4 = cursorT.isNull(iU5) ? null : cursorT.getString(iU5);
                    int i11 = cursorT.getInt(iU6);
                    byte[] blob = cursorT.isNull(iU7) ? null : cursorT.getBlob(iU7);
                    ((oc.a) this.f24831f).getClass();
                    Bitmap bitmapA = oc.a.A(blob);
                    String string5 = cursorT.isNull(iU8) ? null : cursorT.getString(iU8);
                    String string6 = cursorT.isNull(iU9) ? null : cursorT.getString(iU9);
                    int i12 = cursorT.getInt(iU10);
                    int i13 = cursorT.getInt(iU11);
                    int i14 = cursorT.getInt(iU12);
                    int i15 = cursorT.getInt(iU13);
                    int i16 = cursorT.getInt(iU14);
                    ((y) this.f24830e).getClass();
                    HiddenType hiddenTypeG = y.g(i16);
                    int i17 = cursorT.getInt(iU15);
                    int i18 = cursorT.getInt(iU16);
                    int i19 = cursorT.getInt(iU17);
                    String string7 = cursorT.isNull(iU18) ? null : cursorT.getString(iU18);
                    ((y) this.f24830e).getClass();
                    HoneyPositionData honeyPositionDataD = y.d(string7);
                    int i20 = cursorT.getInt(iU19);
                    int i21 = cursorT.getInt(iU20);
                    int i22 = cursorT.getInt(iU21);
                    ((y) this.f24830e).getClass();
                    itemData = new ItemData(i10, itemTypeH, string2, string3, string4, i11, bitmapA, string5, string6, i12, i13, i14, i15, hiddenTypeG, i17, i18, i19, honeyPositionDataD, i20, i21, y.e(i22), cursorT.getInt(iU22), cursorT.getFloat(iU23), cursorT.getFloat(iU24), cursorT.getFloat(iU25), cursorT.isNull(iU26) ? null : cursorT.getString(iU26), cursorT.getInt(iU27));
                }
                cursorT.close();
                l0Var.Z();
                return itemData;
            } catch (Throwable th2) {
                th = th2;
                cursorT.close();
                l0Var.Z();
                throw th;
            }
        } catch (Throwable th3) {
            th = th3;
            l0Var = l0VarY;
        }
    }

    public final ItemGroupData i(int i6) throws Throwable {
        l0 l0Var;
        l0 l0VarY = l0.Y(1, "SELECT * FROM item_group WHERE id = ?");
        l0VarY.x(1, i6);
        ((f3.d0) this.f24826a).b();
        Cursor cursorT = zn.a.T((f3.d0) this.f24826a, l0VarY);
        try {
            int iU = xn.s.u(cursorT, "id");
            int iU2 = xn.s.u(cursorT, SALogging.Constants.Detail.KEY_TYPE);
            int iU3 = xn.s.u(cursorT, "container_id");
            int iU4 = xn.s.u(cursorT, "item_group_position");
            int iU5 = xn.s.u(cursorT, "grid_x");
            int iU6 = xn.s.u(cursorT, "grid_y");
            int iU7 = xn.s.u(cursorT, ExternalMethodEvent.RANK);
            int iU8 = xn.s.u(cursorT, "display_type");
            int iU9 = xn.s.u(cursorT, "background");
            int iU10 = xn.s.u(cursorT, "arrangement");
            int iU11 = xn.s.u(cursorT, "alpha");
            int iU12 = xn.s.u(cursorT, "scale");
            int iU13 = xn.s.u(cursorT, "angle");
            l0Var = l0VarY;
            try {
                int iU14 = xn.s.u(cursorT, "reference_package_name");
                int iU15 = xn.s.u(cursorT, "extend_style");
                ItemGroupData itemGroupData = null;
                if (cursorT.moveToFirst()) {
                    int i10 = cursorT.getInt(iU);
                    String string = cursorT.isNull(iU2) ? null : cursorT.getString(iU2);
                    int i11 = cursorT.getInt(iU3);
                    String string2 = cursorT.isNull(iU4) ? null : cursorT.getString(iU4);
                    ((y) this.f24830e).getClass();
                    HoneyPositionData honeyPositionDataD = y.d(string2);
                    int i12 = cursorT.getInt(iU5);
                    int i13 = cursorT.getInt(iU6);
                    int i14 = cursorT.getInt(iU7);
                    int i15 = cursorT.getInt(iU8);
                    ((y) this.f24830e).getClass();
                    DisplayType displayTypeF = y.f(i15);
                    byte[] blob = cursorT.isNull(iU9) ? null : cursorT.getBlob(iU9);
                    ((oc.a) this.f24831f).getClass();
                    itemGroupData = new ItemGroupData(i10, string, i11, honeyPositionDataD, i12, i13, i14, displayTypeF, oc.a.A(blob), cursorT.getInt(iU10), cursorT.getFloat(iU11), cursorT.getFloat(iU12), cursorT.getFloat(iU13), cursorT.isNull(iU14) ? null : cursorT.getString(iU14), cursorT.getInt(iU15));
                }
                cursorT.close();
                l0Var.Z();
                return itemGroupData;
            } catch (Throwable th2) {
                th = th2;
                cursorT.close();
                l0Var.Z();
                throw th;
            }
        } catch (Throwable th3) {
            th = th3;
            l0Var = l0VarY;
        }
    }

    public final ArrayList j(int i6, DisplayType displayType) throws Throwable {
        l0 l0Var;
        d dVar = this;
        l0 l0VarY = l0.Y(2, "SELECT * FROM item_group WHERE container_id = ? AND display_type = ?");
        l0VarY.x(1, i6);
        ((y) dVar.f24830e).getClass();
        gi.k.m(displayType, "value");
        l0VarY.x(2, displayType.getValue());
        ((f3.d0) dVar.f24826a).b();
        Cursor cursorT = zn.a.T((f3.d0) dVar.f24826a, l0VarY);
        try {
            int iU = xn.s.u(cursorT, "id");
            int iU2 = xn.s.u(cursorT, SALogging.Constants.Detail.KEY_TYPE);
            int iU3 = xn.s.u(cursorT, "container_id");
            int iU4 = xn.s.u(cursorT, "item_group_position");
            int iU5 = xn.s.u(cursorT, "grid_x");
            int iU6 = xn.s.u(cursorT, "grid_y");
            int iU7 = xn.s.u(cursorT, ExternalMethodEvent.RANK);
            int iU8 = xn.s.u(cursorT, "display_type");
            int iU9 = xn.s.u(cursorT, "background");
            int iU10 = xn.s.u(cursorT, "arrangement");
            int iU11 = xn.s.u(cursorT, "alpha");
            int iU12 = xn.s.u(cursorT, "scale");
            int iU13 = xn.s.u(cursorT, "angle");
            l0Var = l0VarY;
            try {
                int iU14 = xn.s.u(cursorT, "reference_package_name");
                int iU15 = xn.s.u(cursorT, "extend_style");
                int i10 = iU13;
                ArrayList arrayList = new ArrayList(cursorT.getCount());
                while (cursorT.moveToNext()) {
                    int i11 = cursorT.getInt(iU);
                    String string = cursorT.isNull(iU2) ? null : cursorT.getString(iU2);
                    int i12 = cursorT.getInt(iU3);
                    String string2 = cursorT.isNull(iU4) ? null : cursorT.getString(iU4);
                    ((y) dVar.f24830e).getClass();
                    HoneyPositionData honeyPositionDataD = y.d(string2);
                    int i13 = cursorT.getInt(iU5);
                    int i14 = cursorT.getInt(iU6);
                    int i15 = cursorT.getInt(iU7);
                    int i16 = cursorT.getInt(iU8);
                    ((y) dVar.f24830e).getClass();
                    DisplayType displayTypeF = y.f(i16);
                    byte[] blob = cursorT.isNull(iU9) ? null : cursorT.getBlob(iU9);
                    ((oc.a) dVar.f24831f).getClass();
                    Bitmap bitmapA = oc.a.A(blob);
                    int i17 = cursorT.getInt(iU10);
                    float f10 = cursorT.getFloat(iU11);
                    float f11 = cursorT.getFloat(iU12);
                    int i18 = i10;
                    float f12 = cursorT.getFloat(i18);
                    int i19 = iU14;
                    String string3 = cursorT.isNull(i19) ? null : cursorT.getString(i19);
                    int i20 = cursorT.getInt(iU15);
                    iU15 = iU15;
                    arrayList.add(new ItemGroupData(i11, string, i12, honeyPositionDataD, i13, i14, i15, displayTypeF, bitmapA, i17, f10, f11, f12, string3, i20));
                    dVar = this;
                    i10 = i18;
                    iU14 = i19;
                    iU = iU;
                }
                cursorT.close();
                l0Var.Z();
                return arrayList;
            } catch (Throwable th2) {
                th = th2;
                cursorT.close();
                l0Var.Z();
                throw th;
            }
        } catch (Throwable th3) {
            th = th3;
            l0Var = l0VarY;
        }
    }

    public final ArrayList k() throws Throwable {
        l0 l0Var;
        d dVar = this;
        l0 l0VarY = l0.Y(0, "SELECT * FROM item WHERE restored = 64");
        ((f3.d0) dVar.f24826a).b();
        Cursor cursorT = zn.a.T((f3.d0) dVar.f24826a, l0VarY);
        try {
            int iU = xn.s.u(cursorT, "id");
            int iU2 = xn.s.u(cursorT, SALogging.Constants.Detail.KEY_TYPE);
            int iU3 = xn.s.u(cursorT, "title");
            int iU4 = xn.s.u(cursorT, "intent");
            int iU5 = xn.s.u(cursorT, "component");
            int iU6 = xn.s.u(cursorT, "app_widget_id");
            int iU7 = xn.s.u(cursorT, ParserConstants.ATTR_ICON);
            int iU8 = xn.s.u(cursorT, "icon_package");
            int iU9 = xn.s.u(cursorT, "icon_resource");
            int iU10 = xn.s.u(cursorT, ParserConstants.ATTR_OPTIONS);
            int iU11 = xn.s.u(cursorT, ParserConstants.ATTR_COLOR);
            int iU12 = xn.s.u(cursorT, "profile_id");
            int iU13 = xn.s.u(cursorT, "restored");
            l0Var = l0VarY;
            try {
                int iU14 = xn.s.u(cursorT, ParserConstants.ATTR_HIDDEN);
                int iU15 = xn.s.u(cursorT, ParserConstants.ATTR_SPAN_X);
                int iU16 = xn.s.u(cursorT, ParserConstants.ATTR_SPAN_Y);
                int iU17 = xn.s.u(cursorT, ExternalMethodEvent.RANK);
                int iU18 = xn.s.u(cursorT, "item_position");
                int iU19 = xn.s.u(cursorT, "position_x");
                int iU20 = xn.s.u(cursorT, "position_y");
                int iU21 = xn.s.u(cursorT, "container_type");
                int iU22 = xn.s.u(cursorT, "container_id");
                int iU23 = xn.s.u(cursorT, "alpha");
                int iU24 = xn.s.u(cursorT, "scale");
                int iU25 = xn.s.u(cursorT, "angle");
                int iU26 = xn.s.u(cursorT, "reference_package_name");
                int iU27 = xn.s.u(cursorT, "extend_style");
                int i6 = iU13;
                ArrayList arrayList = new ArrayList(cursorT.getCount());
                while (cursorT.moveToNext()) {
                    int i10 = cursorT.getInt(iU);
                    String string = cursorT.isNull(iU2) ? null : cursorT.getString(iU2);
                    ((y) dVar.f24830e).getClass();
                    ItemType itemTypeH = y.h(string);
                    String string2 = cursorT.isNull(iU3) ? null : cursorT.getString(iU3);
                    String string3 = cursorT.isNull(iU4) ? null : cursorT.getString(iU4);
                    String string4 = cursorT.isNull(iU5) ? null : cursorT.getString(iU5);
                    int i11 = cursorT.getInt(iU6);
                    byte[] blob = cursorT.isNull(iU7) ? null : cursorT.getBlob(iU7);
                    ((oc.a) dVar.f24831f).getClass();
                    Bitmap bitmapA = oc.a.A(blob);
                    String string5 = cursorT.isNull(iU8) ? null : cursorT.getString(iU8);
                    String string6 = cursorT.isNull(iU9) ? null : cursorT.getString(iU9);
                    int i12 = cursorT.getInt(iU10);
                    int i13 = cursorT.getInt(iU11);
                    int i14 = cursorT.getInt(iU12);
                    int i15 = i6;
                    int i16 = cursorT.getInt(i15);
                    int i17 = iU14;
                    int i18 = cursorT.getInt(i17);
                    i6 = i15;
                    ((y) dVar.f24830e).getClass();
                    HiddenType hiddenTypeG = y.g(i18);
                    int i19 = iU15;
                    int i20 = cursorT.getInt(i19);
                    iU15 = i19;
                    int i21 = iU16;
                    int i22 = cursorT.getInt(i21);
                    iU16 = i21;
                    int i23 = iU17;
                    int i24 = cursorT.getInt(i23);
                    iU17 = i23;
                    iU18 = iU18;
                    String string7 = cursorT.isNull(iU18) ? null : cursorT.getString(iU18);
                    ((y) dVar.f24830e).getClass();
                    HoneyPositionData honeyPositionDataD = y.d(string7);
                    int i25 = iU19;
                    int i26 = cursorT.getInt(i25);
                    iU19 = i25;
                    int i27 = iU20;
                    int i28 = cursorT.getInt(i27);
                    iU20 = i27;
                    int i29 = iU21;
                    int i30 = cursorT.getInt(i29);
                    iU21 = i29;
                    ((y) dVar.f24830e).getClass();
                    ContainerType containerTypeE = y.e(i30);
                    int i31 = iU22;
                    int i32 = cursorT.getInt(i31);
                    int i33 = iU23;
                    float f10 = cursorT.getFloat(i33);
                    iU23 = i33;
                    int i34 = iU24;
                    float f11 = cursorT.getFloat(i34);
                    iU24 = i34;
                    int i35 = iU25;
                    float f12 = cursorT.getFloat(i35);
                    iU25 = i35;
                    iU26 = iU26;
                    String string8 = cursorT.isNull(iU26) ? null : cursorT.getString(iU26);
                    int i36 = cursorT.getInt(iU27);
                    iU27 = iU27;
                    arrayList.add(new ItemData(i10, itemTypeH, string2, string3, string4, i11, bitmapA, string5, string6, i12, i13, i14, i16, hiddenTypeG, i20, i22, i24, honeyPositionDataD, i26, i28, containerTypeE, i32, f10, f11, f12, string8, i36));
                    dVar = this;
                    iU22 = i31;
                    iU14 = i17;
                    iU = iU;
                }
                cursorT.close();
                l0Var.Z();
                return arrayList;
            } catch (Throwable th2) {
                th = th2;
                cursorT.close();
                l0Var.Z();
                throw th;
            }
        } catch (Throwable th3) {
            th = th3;
            l0Var = l0VarY;
        }
    }

    public final void l(ItemData itemData) {
        ((f3.d0) this.f24826a).b();
        ((f3.d0) this.f24826a).c();
        try {
            ((f3.m) this.f24828c).k(itemData);
            ((f3.d0) this.f24826a).p();
        } finally {
            ((f3.d0) this.f24826a).l();
        }
    }

    public final void m(ItemGroupData itemGroupData) {
        ((f3.d0) this.f24826a).b();
        ((f3.d0) this.f24826a).c();
        try {
            ((f3.m) this.f24827b).k(itemGroupData);
            ((f3.d0) this.f24826a).p();
        } finally {
            ((f3.d0) this.f24826a).l();
        }
    }

    public final void n(MultiDisplayPosition multiDisplayPosition) {
        ((f3.d0) this.f24826a).b();
        ((f3.d0) this.f24826a).c();
        try {
            ((f3.m) this.f24829d).k(multiDisplayPosition);
            ((f3.d0) this.f24826a).p();
        } finally {
            ((f3.d0) this.f24826a).l();
        }
    }

    public final void o(ItemData itemData) {
        ((f3.d0) this.f24826a).b();
        ((f3.d0) this.f24826a).c();
        try {
            ((f3.m) this.f24832g).j(itemData);
            ((f3.d0) this.f24826a).p();
        } finally {
            ((f3.d0) this.f24826a).l();
        }
    }

    public final void p(ItemGroupData itemGroupData) {
        ((f3.d0) this.f24826a).b();
        ((f3.d0) this.f24826a).c();
        try {
            ((f3.m) this.f24833h).j(itemGroupData);
            ((f3.d0) this.f24826a).p();
        } finally {
            ((f3.d0) this.f24826a).l();
        }
    }

    public d() {
        this.f24826a = new w6.j();
        this.f24827b = new w6.j();
        this.f24828c = new w6.j();
        this.f24829d = new w6.j();
        this.f24830e = new w6.a(0.0f);
        this.f24831f = new w6.a(0.0f);
        this.f24832g = new w6.a(0.0f);
        this.f24833h = new w6.a(0.0f);
        this.f24834i = k9.a.t();
        this.f24835j = k9.a.t();
        this.f24836k = k9.a.t();
        this.f24837l = k9.a.t();
    }

    public d(w6.k kVar) {
        this.f24826a = new w6.j();
        this.f24827b = new w6.j();
        this.f24828c = new w6.j();
        this.f24829d = new w6.j();
        this.f24830e = new w6.a(0.0f);
        this.f24831f = new w6.a(0.0f);
        this.f24832g = new w6.a(0.0f);
        this.f24833h = new w6.a(0.0f);
        this.f24834i = k9.a.t();
        this.f24835j = k9.a.t();
        this.f24836k = k9.a.t();
        this.f24837l = k9.a.t();
        this.f24826a = kVar.f24726a;
        this.f24827b = kVar.f24727b;
        this.f24828c = kVar.f24728c;
        this.f24829d = kVar.f24729d;
        this.f24830e = kVar.f24730e;
        this.f24831f = kVar.f24731f;
        this.f24832g = kVar.f24732g;
        this.f24833h = kVar.f24733h;
        this.f24834i = kVar.f24734i;
        this.f24835j = kVar.f24735j;
        this.f24836k = kVar.f24736k;
        this.f24837l = kVar.f24737l;
    }
}
