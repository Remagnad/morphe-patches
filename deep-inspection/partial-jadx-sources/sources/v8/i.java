package v8;

import android.content.Context;
import android.database.Cursor;
import android.graphics.Bitmap;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.data.db.SpaceDB;
import com.honeyspace.sdk.HoneyPositionData;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.entity.MultiDisplayPosition;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import dagger.hilt.android.qualifiers.ApplicationContext;
import f3.l0;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Optional;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.ExecutorCoroutineDispatcher;
import kotlinx.coroutines.Job;
import u4.o0;

/* JADX INFO: loaded from: classes.dex */
public final class i implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final SpaceDB f24288e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineScope f24289h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ExecutorCoroutineDispatcher f24290i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Context f24291j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f24292k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public List f24293l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public List f24294m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public List f24295n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final a f24296o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final a f24297p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final a f24298q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final Job f24299r;

    @Inject
    public i(SpaceDB spaceDB, CoroutineScope coroutineScope, ExecutorCoroutineDispatcher executorCoroutineDispatcher, @ApplicationContext Context context) {
        gi.k.m(spaceDB, "spaceDB");
        gi.k.m(coroutineScope, "scope");
        gi.k.m(executorCoroutineDispatcher, "dispatcher");
        gi.k.m(context, "context");
        this.f24288e = spaceDB;
        this.f24289h = coroutineScope;
        this.f24290i = executorCoroutineDispatcher;
        this.f24291j = context;
        this.f24292k = "DataCache";
        this.f24296o = new a();
        this.f24297p = new a();
        this.f24298q = new a();
        this.f24299r = BuildersKt__Builders_commonKt.launch$default(coroutineScope, executorCoroutineDispatcher, null, new f(this, null), 2, null);
    }

    public static final void a(i iVar) {
        l0 l0Var;
        w8.c0 c0VarS = iVar.f24288e.s();
        Object obj = c0VarS.f24813e;
        l0 l0VarY = l0.Y(0, "SELECT * FROM item");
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
                    ((w8.y) obj).getClass();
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
                    i6 = i14;
                    int i18 = iU14;
                    int i19 = cursorT.getInt(i18);
                    ((w8.y) obj).getClass();
                    HiddenType hiddenTypeG = w8.y.g(i19);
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
                    ((w8.y) obj).getClass();
                    HoneyPositionData honeyPositionDataD = w8.y.d(string7);
                    iU18 = i26;
                    int i27 = iU19;
                    int i28 = cursorT.getInt(i27);
                    iU19 = i27;
                    int i29 = iU20;
                    int i30 = cursorT.getInt(i29);
                    iU20 = i29;
                    int i31 = iU21;
                    int i32 = cursorT.getInt(i31);
                    ((w8.y) obj).getClass();
                    ContainerType containerTypeE = w8.y.e(i32);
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
                    iU13 = i16;
                    iU = iU;
                }
                cursorT.close();
                l0Var.Z();
                ArrayList arrayListX0 = nm.m.X0(arrayList);
                iVar.f24293l = arrayListX0;
                Iterator it = arrayListX0.iterator();
                while (it.hasNext()) {
                    LogTagBuildersKt.info(iVar, "init items : " + ((ItemData) it.next()));
                }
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

    public final ItemGroupData b(int i6) {
        ItemGroupData itemGroupData;
        g();
        List list = this.f24294m;
        Object obj = null;
        if (list == null) {
            gi.k.Z("itemGroups");
            throw null;
        }
        synchronized (list) {
            List list2 = this.f24294m;
            if (list2 == null) {
                gi.k.Z("itemGroups");
                throw null;
            }
            for (Object obj2 : list2) {
                if (((ItemGroupData) obj2).getId() == i6) {
                    obj = obj2;
                    break;
                }
            }
            itemGroupData = (ItemGroupData) obj;
        }
        return itemGroupData;
    }

    public final List c(int i6, DisplayType displayType) {
        List listW0;
        gi.k.m(displayType, "displayType");
        g();
        List list = this.f24294m;
        if (list == null) {
            gi.k.Z("itemGroups");
            throw null;
        }
        synchronized (list) {
            List list2 = this.f24294m;
            if (list2 == null) {
                gi.k.Z("itemGroups");
                throw null;
            }
            ArrayList arrayList = new ArrayList();
            for (Object obj : list2) {
                ItemGroupData itemGroupData = (ItemGroupData) obj;
                if (itemGroupData.getContainerId() == i6 && itemGroupData.getDisplayType() == displayType) {
                    arrayList.add(obj);
                }
            }
            listW0 = nm.m.W0(arrayList);
        }
        return listW0;
    }

    public final List d(String str, DisplayType displayType) {
        List listW0;
        gi.k.m(str, SALogging.Constants.Detail.KEY_TYPE);
        gi.k.m(displayType, "displayType");
        g();
        List list = this.f24294m;
        if (list == null) {
            gi.k.Z("itemGroups");
            throw null;
        }
        synchronized (list) {
            List list2 = this.f24294m;
            if (list2 == null) {
                gi.k.Z("itemGroups");
                throw null;
            }
            ArrayList arrayList = new ArrayList();
            for (Object obj : list2) {
                ItemGroupData itemGroupData = (ItemGroupData) obj;
                if (gi.k.d(itemGroupData.getType(), str) && itemGroupData.getDisplayType() == displayType) {
                    arrayList.add(obj);
                }
            }
            listW0 = nm.m.W0(arrayList);
        }
        return listW0;
    }

    public final void e(int i6, String str, int i10, um.a aVar) {
        BuildersKt__Builders_commonKt.launch$default(this.f24289h, this.f24290i, null, new g(this, str, i6, i10, aVar, null), 2, null);
    }

    public final void f(MultiDisplayPosition multiDisplayPosition) {
        gi.k.m(multiDisplayPosition, "multiDisplayPosition");
        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            g();
            List list = this.f24295n;
            if (list == null) {
                gi.k.Z("multiPositions");
                throw null;
            }
            synchronized (list) {
                LogTagBuildersKt.info(this, "updateMultiDisplayPosition : " + multiDisplayPosition);
                List list2 = this.f24295n;
                if (list2 == null) {
                    gi.k.Z("multiPositions");
                    throw null;
                }
                Optional optionalFindFirst = list2.stream().filter(new o0(14, new androidx.compose.ui.platform.e(21, multiDisplayPosition))).findFirst();
                gi.k.l(optionalFindFirst, "multiDisplayPosition: Mu…             .findFirst()");
                Object objOrElse = optionalFindFirst.orElse(null);
                uh.a.d(list2);
                list2.remove(objOrElse);
                List list3 = this.f24295n;
                if (list3 == null) {
                    gi.k.Z("multiPositions");
                    throw null;
                }
                list3.add(multiDisplayPosition);
                this.f24298q.a(multiDisplayPosition.getId());
            }
            e(2, "multi_display_position", multiDisplayPosition.getId(), new e(this, multiDisplayPosition, 1));
        }
    }

    public final void g() {
        if (this.f24299r.isCompleted()) {
            return;
        }
        BuildersKt__BuildersKt.runBlocking$default(null, new h(this, null), 1, null);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f24292k;
    }
}
