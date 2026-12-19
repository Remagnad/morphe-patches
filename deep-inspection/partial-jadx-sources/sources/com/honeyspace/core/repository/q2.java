package com.honeyspace.core.repository;

import android.database.Cursor;
import android.graphics.Bitmap;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HoneyPositionData;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class q2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ r2 f6084e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q2(r2 r2Var, Continuation continuation) {
        super(2, continuation);
        this.f6084e = r2Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new q2(this.f6084e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((q2) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) throws Throwable {
        f3.l0 l0Var;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        r2 r2Var = this.f6084e;
        List listE0 = nm.m.E0(r2Var.f6102i.getHiddenAppList());
        w8.c0 c0VarS = r2Var.f6101h.s();
        Object obj2 = c0VarS.f24813e;
        f3.l0 l0VarY = f3.l0.Y(0, "SELECT * FROM item WHERE hidden != 0");
        f3.d0 d0Var = (f3.d0) c0VarS.f24809a;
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
                    ((w8.y) obj2).getClass();
                    ItemType itemTypeH = w8.y.h(string);
                    String string2 = cursorT.isNull(iU3) ? null : cursorT.getString(iU3);
                    String string3 = cursorT.isNull(iU4) ? null : cursorT.getString(iU4);
                    String string4 = cursorT.isNull(iU5) ? null : cursorT.getString(iU5);
                    int i11 = cursorT.getInt(iU6);
                    byte[] blob = cursorT.isNull(iU7) ? null : cursorT.getBlob(iU7);
                    ((oc.a) c0VarS.f24814f).getClass();
                    Bitmap bitmapA = oc.a.A(blob);
                    String string5 = cursorT.isNull(iU8) ? null : cursorT.getString(iU8);
                    String string6 = cursorT.isNull(iU9) ? null : cursorT.getString(iU9);
                    int i12 = cursorT.getInt(iU10);
                    int i13 = cursorT.getInt(iU11);
                    int i14 = i6;
                    int i15 = cursorT.getInt(i14);
                    int i16 = iU13;
                    int i17 = cursorT.getInt(i16);
                    int i18 = iU11;
                    int i19 = iU14;
                    int i20 = cursorT.getInt(i19);
                    ((w8.y) obj2).getClass();
                    HiddenType hiddenTypeG = w8.y.g(i20);
                    iU14 = i19;
                    int i21 = iU15;
                    int i22 = cursorT.getInt(i21);
                    iU15 = i21;
                    int i23 = iU16;
                    int i24 = cursorT.getInt(i23);
                    iU16 = i23;
                    int i25 = iU17;
                    int i26 = cursorT.getInt(i25);
                    iU17 = i25;
                    int i27 = iU18;
                    String string7 = cursorT.isNull(i27) ? null : cursorT.getString(i27);
                    ((w8.y) obj2).getClass();
                    HoneyPositionData honeyPositionDataD = w8.y.d(string7);
                    iU18 = i27;
                    int i28 = iU19;
                    int i29 = cursorT.getInt(i28);
                    iU19 = i28;
                    int i30 = iU20;
                    int i31 = cursorT.getInt(i30);
                    iU20 = i30;
                    int i32 = iU21;
                    int i33 = cursorT.getInt(i32);
                    ((w8.y) obj2).getClass();
                    ContainerType containerTypeE = w8.y.e(i33);
                    iU21 = i32;
                    int i34 = iU22;
                    int i35 = cursorT.getInt(i34);
                    iU22 = i34;
                    int i36 = iU23;
                    float f10 = cursorT.getFloat(i36);
                    iU23 = i36;
                    int i37 = iU24;
                    float f11 = cursorT.getFloat(i37);
                    iU24 = i37;
                    int i38 = iU25;
                    float f12 = cursorT.getFloat(i38);
                    iU25 = i38;
                    iU26 = iU26;
                    String string8 = cursorT.isNull(iU26) ? null : cursorT.getString(iU26);
                    int i39 = cursorT.getInt(iU27);
                    iU27 = iU27;
                    arrayList.add(new ItemData(i10, itemTypeH, string2, string3, string4, i11, bitmapA, string5, string6, i12, i13, i15, i17, hiddenTypeG, i22, i24, i26, honeyPositionDataD, i29, i31, containerTypeE, i35, f10, f11, f12, string8, i39));
                    i6 = i14;
                    iU11 = i18;
                    iU13 = i16;
                    iU = iU;
                }
                cursorT.close();
                l0Var.Z();
                List listE1 = nm.m.E0(arrayList);
                if (listE0.isEmpty() && listE1.isEmpty()) {
                    return Boxing.boxBoolean(false);
                }
                LogTagBuildersKt.info(r2Var, "cache size " + listE0.size() + " db size " + listE1.size());
                if (listE0.size() != listE1.size()) {
                    return Boxing.boxBoolean(true);
                }
                ArrayList arrayList2 = new ArrayList(cn.n.u0(listE0, 10));
                Iterator it = listE0.iterator();
                while (it.hasNext()) {
                    arrayList2.add(Boxing.boxInt(((ItemData) it.next()).getId()));
                }
                ArrayList arrayList3 = new ArrayList(cn.n.u0(listE1, 10));
                Iterator it2 = listE1.iterator();
                while (it2.hasNext()) {
                    arrayList3.add(Boxing.boxInt(((ItemData) it2.next()).getId()));
                }
                return Boxing.boxBoolean(!arrayList2.containsAll(arrayList3));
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
}
