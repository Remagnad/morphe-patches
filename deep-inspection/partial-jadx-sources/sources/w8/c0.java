package w8;

import android.database.Cursor;
import android.graphics.Bitmap;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatButton;
import androidx.appcompat.widget.AppCompatRadioButton;
import androidx.appcompat.widget.Toolbar;
import com.airbnb.lottie.LottieAnimationView;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HoneyPositionData;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import f3.l0;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class c0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f24809a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f24810b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object f24811c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Object f24812d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Object f24813e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Object f24814f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final Object f24815g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f24816h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Object f24817i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Object f24818j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Object f24819k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Object f24820l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final Object f24821m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final Object f24822n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final Object f24823o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final Object f24824p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final Object f24825q;

    public c0(f3.d0 d0Var) {
        this.f24813e = new y();
        this.f24814f = new oc.a();
        this.f24809a = d0Var;
        int i6 = 0;
        this.f24810b = new a0(this, d0Var, i6);
        int i10 = 1;
        this.f24811c = new a0(this, d0Var, i10);
        int i11 = 2;
        this.f24812d = new a0(this, d0Var, i11);
        this.f24815g = new b0(this, d0Var, i6);
        this.f24816h = new b0(this, d0Var, i10);
        this.f24817i = new b0(this, d0Var, i11);
        this.f24818j = new b0(this, d0Var, 3);
        this.f24819k = new b0(this, d0Var, 4);
        this.f24820l = new b0(this, d0Var, 5);
        this.f24821m = new z(d0Var, 0);
        this.f24822n = new z(d0Var, 1);
        this.f24823o = new z(d0Var, 2);
        this.f24824p = new z(d0Var, 3);
        this.f24825q = new z(d0Var, 4);
    }

    public final ArrayList a(String str) throws Throwable {
        l0 l0Var;
        c0 c0Var = this;
        Object obj = c0Var.f24813e;
        l0 l0VarY = l0.Y(1, "SELECT * FROM item WHERE type = ?");
        if (str == null) {
            l0VarY.L(1);
        } else {
            l0VarY.i(1, str);
        }
        f3.d0 d0Var = (f3.d0) c0Var.f24809a;
        d0Var.b();
        Cursor cursorT = zn.a.T(d0Var, l0VarY);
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
            l0Var = l0VarY;
            try {
                int iU13 = xn.s.u(cursorT, "restored");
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
                int i6 = iU12;
                ArrayList arrayList = new ArrayList(cursorT.getCount());
                while (cursorT.moveToNext()) {
                    int i10 = cursorT.getInt(iU);
                    String string = cursorT.isNull(iU2) ? null : cursorT.getString(iU2);
                    ((y) obj).getClass();
                    ItemType itemTypeH = y.h(string);
                    String string2 = cursorT.isNull(iU3) ? null : cursorT.getString(iU3);
                    String string3 = cursorT.isNull(iU4) ? null : cursorT.getString(iU4);
                    String string4 = cursorT.isNull(iU5) ? null : cursorT.getString(iU5);
                    int i11 = cursorT.getInt(iU6);
                    byte[] blob = cursorT.isNull(iU7) ? null : cursorT.getBlob(iU7);
                    ((oc.a) c0Var.f24814f).getClass();
                    Bitmap bitmapA = oc.a.A(blob);
                    String string5 = cursorT.isNull(iU8) ? null : cursorT.getString(iU8);
                    String string6 = cursorT.isNull(iU9) ? null : cursorT.getString(iU9);
                    int i12 = cursorT.getInt(iU10);
                    int i13 = cursorT.getInt(iU11);
                    int i14 = i6;
                    int i15 = cursorT.getInt(i14);
                    int i16 = iU13;
                    int i17 = cursorT.getInt(i16);
                    int i18 = iU14;
                    int i19 = cursorT.getInt(i18);
                    ((y) obj).getClass();
                    HiddenType hiddenTypeG = y.g(i19);
                    iU14 = i18;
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
                    ((y) obj).getClass();
                    HoneyPositionData honeyPositionDataD = y.d(string7);
                    iU18 = i26;
                    int i27 = iU19;
                    int i28 = cursorT.getInt(i27);
                    iU19 = i27;
                    int i29 = iU20;
                    int i30 = cursorT.getInt(i29);
                    iU20 = i29;
                    int i31 = iU21;
                    int i32 = cursorT.getInt(i31);
                    ((y) obj).getClass();
                    ContainerType containerTypeE = y.e(i32);
                    iU21 = i31;
                    int i33 = iU22;
                    int i34 = cursorT.getInt(i33);
                    iU22 = i33;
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
                    arrayList.add(new ItemData(i10, itemTypeH, string2, string3, string4, i11, bitmapA, string5, string6, i12, i13, i15, i17, hiddenTypeG, i21, i23, i25, honeyPositionDataD, i28, i30, containerTypeE, i34, f10, f11, f12, string8, i38));
                    c0Var = this;
                    i6 = i14;
                    iU13 = i16;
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

    public c0(LinearLayout linearLayout, LinearLayout linearLayout2, AppCompatButton appCompatButton, LinearLayout linearLayout3, TextView textView, TextView textView2, LinearLayout linearLayout4, LinearLayout linearLayout5, AppCompatRadioButton appCompatRadioButton, TextView textView3, LinearLayout linearLayout6, AppCompatRadioButton appCompatRadioButton2, TextView textView4, LinearLayout linearLayout7, LottieAnimationView lottieAnimationView, Toolbar toolbar, ScrollView scrollView) {
        this.f24809a = linearLayout;
        this.f24810b = linearLayout2;
        this.f24811c = appCompatButton;
        this.f24812d = linearLayout3;
        this.f24813e = textView;
        this.f24814f = textView2;
        this.f24815g = linearLayout4;
        this.f24816h = linearLayout5;
        this.f24817i = appCompatRadioButton;
        this.f24818j = textView3;
        this.f24819k = linearLayout6;
        this.f24820l = appCompatRadioButton2;
        this.f24821m = textView4;
        this.f24822n = linearLayout7;
        this.f24823o = lottieAnimationView;
        this.f24824p = toolbar;
        this.f24825q = scrollView;
    }
}
