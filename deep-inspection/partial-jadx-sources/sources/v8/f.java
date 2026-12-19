package v8;

import android.database.Cursor;
import android.database.sqlite.SQLiteBlobTooBigException;
import android.graphics.Bitmap;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.data.db.SpaceDB;
import com.honeyspace.sdk.HoneyPositionData;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.entity.MultiDisplayPosition;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.samsung.android.gtscell.data.FieldName;
import f3.l0;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ i f24270e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(i iVar, Continuation continuation) {
        super(2, continuation);
        this.f24270e = iVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f(this.f24270e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) throws Throwable {
        f fVar = (f) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        fVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) throws Throwable {
        l0 l0Var;
        Object objN;
        Object next;
        Object objN2;
        mm.n nVar = mm.n.f17980a;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        i iVar = this.f24270e;
        LogTagBuildersKt.info(iVar, "data cache init start");
        w8.c0 c0VarS = iVar.f24288e.s();
        Object obj2 = c0VarS.f24813e;
        l0 l0VarY = l0.Y(0, "SELECT * FROM item_group");
        f3.d0 d0Var = (f3.d0) c0VarS.f24809a;
        d0Var.b();
        Cursor cursorT = zn.a.T(d0Var, l0VarY);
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
            l0Var = l0VarY;
            try {
                int iU13 = xn.s.u(cursorT, "angle");
                int iU14 = xn.s.u(cursorT, "reference_package_name");
                int iU15 = xn.s.u(cursorT, "extend_style");
                int i6 = iU12;
                ArrayList arrayList = new ArrayList(cursorT.getCount());
                while (true) {
                    if (!cursorT.moveToNext()) {
                        break;
                    }
                    int i10 = cursorT.getInt(iU);
                    String string = cursorT.isNull(iU2) ? null : cursorT.getString(iU2);
                    int i11 = cursorT.getInt(iU3);
                    String string2 = cursorT.isNull(iU4) ? null : cursorT.getString(iU4);
                    ((w8.y) obj2).getClass();
                    HoneyPositionData honeyPositionDataD = w8.y.d(string2);
                    int i12 = cursorT.getInt(iU5);
                    int i13 = cursorT.getInt(iU6);
                    int i14 = cursorT.getInt(iU7);
                    int i15 = cursorT.getInt(iU8);
                    ((w8.y) obj2).getClass();
                    DisplayType displayTypeF = w8.y.f(i15);
                    byte[] blob = cursorT.isNull(iU9) ? null : cursorT.getBlob(iU9);
                    ((oc.a) c0VarS.f24814f).getClass();
                    Bitmap bitmapA = oc.a.A(blob);
                    int i16 = cursorT.getInt(iU10);
                    float f10 = cursorT.getFloat(iU11);
                    int i17 = i6;
                    float f11 = cursorT.getFloat(i17);
                    int i18 = iU13;
                    float f12 = cursorT.getFloat(i18);
                    w8.c0 c0Var = c0VarS;
                    int i19 = iU14;
                    String string3 = cursorT.isNull(i19) ? null : cursorT.getString(i19);
                    iU14 = i19;
                    int i20 = iU15;
                    iU15 = i20;
                    arrayList.add(new ItemGroupData(i10, string, i11, honeyPositionDataD, i12, i13, i14, displayTypeF, bitmapA, i16, f10, f11, f12, string3, cursorT.getInt(i20)));
                    i6 = i17;
                    c0VarS = c0Var;
                    iU8 = iU8;
                    iU13 = i18;
                }
                cursorT.close();
                l0Var.Z();
                ArrayList arrayListX0 = nm.m.X0(arrayList);
                iVar.f24294m = arrayListX0;
                Iterator it = arrayListX0.iterator();
                while (it.hasNext()) {
                    LogTagBuildersKt.info(iVar, "init itemGroups : " + ((ItemGroupData) it.next()));
                }
                try {
                    i.a(iVar);
                    objN = nVar;
                } catch (Throwable th2) {
                    objN = uh.a.n(th2);
                }
                Throwable thA = mm.h.a(objN);
                SpaceDB spaceDB = iVar.f24288e;
                if (thA != null) {
                    LogTagBuildersKt.errorInfo(iVar, "occurred exception during load data cache " + thA);
                    iVar.f24293l = new ArrayList();
                    if (thA instanceof SQLiteBlobTooBigException) {
                        LogTagBuildersKt.infoToFile$default(iVar, iVar.f24291j, iVar.f24289h, "update item with 1M icon", null, 8, null);
                        w8.c0 c0VarS2 = spaceDB.s();
                        c0VarS2.getClass();
                        l0 l0VarY2 = l0.Y(0, "SELECT id || ' - ' || component AS A FROM item WHERE length(icon) > (1024*1024)");
                        f3.d0 d0Var2 = (f3.d0) c0VarS2.f24809a;
                        d0Var2.b();
                        Cursor cursorT2 = zn.a.T(d0Var2, l0VarY2);
                        try {
                            ArrayList arrayList2 = new ArrayList(cursorT2.getCount());
                            while (cursorT2.moveToNext()) {
                                arrayList2.add(cursorT2.isNull(0) ? null : cursorT2.getString(0));
                            }
                            cursorT2.close();
                            l0VarY2.Z();
                            Iterator it2 = arrayList2.iterator();
                            while (it2.hasNext()) {
                                LogTagBuildersKt.infoToFile$default(iVar, iVar.f24291j, iVar.f24289h, android.support.v4.media.e.q("update big icon item : ", (String) it2.next()), null, 8, null);
                            }
                            w8.c0 c0VarS3 = spaceDB.s();
                            Object obj3 = c0VarS3.f24809a;
                            f3.d0 d0Var3 = (f3.d0) obj3;
                            d0Var3.b();
                            k.d dVar = (k.d) c0VarS3.f24824p;
                            k3.j jVarC = dVar.c();
                            d0Var3.c();
                            try {
                                jVarC.l();
                                ((f3.d0) obj3).p();
                                d0Var3.l();
                                dVar.h(jVarC);
                                try {
                                    LogTagBuildersKt.info(iVar, "reload items");
                                    i.a(iVar);
                                    objN2 = nVar;
                                } catch (Throwable th3) {
                                    objN2 = uh.a.n(th3);
                                }
                                Throwable thA2 = mm.h.a(objN2);
                                if (thA2 != null) {
                                    LogTagBuildersKt.infoToFile$default(iVar, iVar.f24291j, iVar.f24289h, "occurred exception again " + thA2, null, 8, null);
                                    w8.c0 c0VarS4 = spaceDB.s();
                                    Object obj4 = c0VarS4.f24809a;
                                    f3.d0 d0Var4 = (f3.d0) obj4;
                                    d0Var4.b();
                                    k.d dVar2 = (k.d) c0VarS4.f24825q;
                                    k3.j jVarC2 = dVar2.c();
                                    d0Var4.c();
                                    try {
                                        jVarC2.l();
                                        ((f3.d0) obj4).p();
                                        d0Var4.l();
                                        dVar2.h(jVarC2);
                                        i.a(iVar);
                                    } catch (Throwable th4) {
                                        d0Var4.l();
                                        dVar2.h(jVarC2);
                                        throw th4;
                                    }
                                }
                            } catch (Throwable th5) {
                                d0Var3.l();
                                dVar.h(jVarC);
                                throw th5;
                            }
                        } catch (Throwable th6) {
                            cursorT2.close();
                            l0VarY2.Z();
                            throw th6;
                        }
                    } else {
                        LogTagBuildersKt.infoToFile$default(iVar, iVar.f24291j, iVar.f24289h, "need handle this exception ".concat(k9.c.S0(thA)), null, 8, null);
                    }
                }
                w8.c0 c0VarS5 = spaceDB.s();
                Object obj5 = c0VarS5.f24813e;
                l0 l0VarY3 = l0.Y(0, "SELECT * FROM multi_display_position");
                f3.d0 d0Var5 = (f3.d0) c0VarS5.f24809a;
                d0Var5.b();
                Cursor cursorT3 = zn.a.T(d0Var5, l0VarY3);
                try {
                    int iU16 = xn.s.u(cursorT3, "id");
                    int iU17 = xn.s.u(cursorT3, "item_id");
                    int iU18 = xn.s.u(cursorT3, "display_type");
                    int iU19 = xn.s.u(cursorT3, "container_type");
                    int iU20 = xn.s.u(cursorT3, "container_id");
                    int iU21 = xn.s.u(cursorT3, "position_x");
                    int iU22 = xn.s.u(cursorT3, "position_y");
                    int iU23 = xn.s.u(cursorT3, ExternalMethodEvent.RANK);
                    ArrayList arrayList3 = new ArrayList(cursorT3.getCount());
                    while (cursorT3.moveToNext()) {
                        int i21 = cursorT3.getInt(iU16);
                        int i22 = cursorT3.getInt(iU17);
                        int i23 = cursorT3.getInt(iU18);
                        ((w8.y) obj5).getClass();
                        DisplayType displayTypeF2 = w8.y.f(i23);
                        int i24 = cursorT3.getInt(iU19);
                        ((w8.y) obj5).getClass();
                        arrayList3.add(new MultiDisplayPosition(i21, i22, displayTypeF2, w8.y.e(i24), cursorT3.getInt(iU20), cursorT3.getInt(iU21), cursorT3.getInt(iU22), cursorT3.getInt(iU23)));
                    }
                    cursorT3.close();
                    l0VarY3.Z();
                    ArrayList arrayListX1 = nm.m.X0(arrayList3);
                    iVar.f24295n = arrayListX1;
                    Iterator it3 = arrayListX1.iterator();
                    while (it3.hasNext()) {
                        LogTagBuildersKt.info(iVar, "init multiPositions : " + ((MultiDisplayPosition) it3.next()));
                    }
                    List list = iVar.f24293l;
                    if (list == null) {
                        gi.k.Z(FieldName.ITEMS);
                        throw null;
                    }
                    if (!list.isEmpty()) {
                        List list2 = iVar.f24293l;
                        if (list2 == null) {
                            gi.k.Z(FieldName.ITEMS);
                            throw null;
                        }
                        iVar.f24296o.f24240a = ((ItemData) nm.m.N0(list2)).getId();
                    }
                    List list3 = iVar.f24294m;
                    if (list3 == null) {
                        gi.k.Z("itemGroups");
                        throw null;
                    }
                    if (!list3.isEmpty()) {
                        List list4 = iVar.f24294m;
                        if (list4 == null) {
                            gi.k.Z("itemGroups");
                            throw null;
                        }
                        iVar.f24297p.f24240a = ((ItemGroupData) nm.m.N0(list4)).getId();
                    }
                    List list5 = iVar.f24295n;
                    if (list5 == null) {
                        gi.k.Z("multiPositions");
                        throw null;
                    }
                    LogTagBuildersKt.info(iVar, "multiPositions SIZE : " + list5.size());
                    List list6 = iVar.f24295n;
                    if (list6 == null) {
                        gi.k.Z("multiPositions");
                        throw null;
                    }
                    if (!list6.isEmpty()) {
                        List list7 = iVar.f24295n;
                        if (list7 == null) {
                            gi.k.Z("multiPositions");
                            throw null;
                        }
                        iVar.f24298q.f24240a = ((MultiDisplayPosition) nm.m.N0(list7)).getId();
                        List<ItemData> list8 = iVar.f24293l;
                        if (list8 == null) {
                            gi.k.Z(FieldName.ITEMS);
                            throw null;
                        }
                        for (ItemData itemData : list8) {
                            List list9 = iVar.f24295n;
                            if (list9 == null) {
                                gi.k.Z("multiPositions");
                                throw null;
                            }
                            Iterator it4 = list9.iterator();
                            do {
                                if (!it4.hasNext()) {
                                    next = null;
                                    break;
                                }
                                next = it4.next();
                            } while (!(itemData.getId() == ((MultiDisplayPosition) next).getItemId()));
                            itemData.setMultiDisplayPosition((MultiDisplayPosition) next);
                            LogTagBuildersKt.info(iVar, itemData.getId() + " with multiDisplayPosition : " + itemData.getMultiDisplayPosition());
                        }
                    }
                    LogTagBuildersKt.info(iVar, "data cache init end");
                    return nVar;
                } catch (Throwable th7) {
                    cursorT3.close();
                    l0VarY3.Z();
                    throw th7;
                }
            } catch (Throwable th8) {
                th = th8;
                cursorT.close();
                l0Var.Z();
                throw th;
            }
        } catch (Throwable th9) {
            th = th9;
            l0Var = l0VarY;
        }
    }
}
