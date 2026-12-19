package com.honeyspace.core.repository;

import android.database.Cursor;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.data.db.PostPositionDB;
import com.honeyspace.sdk.database.PostPositionDataSource;
import com.honeyspace.sdk.database.entity.PostPositionAppsData;
import com.honeyspace.sdk.database.entity.PostPositionFrontHomeData;
import com.honeyspace.sdk.database.entity.PostPositionHomeData;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.samsung.android.gtscell.data.FieldName;
import java.util.ArrayList;
import java.util.List;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class f2 implements PostPositionDataSource {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final CoroutineScope f5933a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final CoroutineDispatcher f5934b;

    @Inject
    public PostPositionDB database;

    @Inject
    public f2(CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher) {
        gi.k.m(coroutineScope, "scope");
        gi.k.m(coroutineDispatcher, "ioDispatcher");
        this.f5933a = coroutineScope;
        this.f5934b = coroutineDispatcher;
    }

    public final PostPositionDB a() {
        PostPositionDB postPositionDB = this.database;
        if (postPositionDB != null) {
            return postPositionDB;
        }
        gi.k.Z("database");
        throw null;
    }

    @Override // com.honeyspace.sdk.database.PostPositionDataSource
    public final void deleteAllOnApps() {
        BuildersKt__Builders_commonKt.launch$default(this.f5933a, this.f5934b, null, new t1(this, null), 2, null);
    }

    @Override // com.honeyspace.sdk.database.PostPositionDataSource
    public final void deleteAllOnFrontHome() {
        BuildersKt__Builders_commonKt.launch$default(this.f5933a, this.f5934b, null, new u1(this, null), 2, null);
    }

    @Override // com.honeyspace.sdk.database.PostPositionDataSource
    public final void deleteAllOnHome() {
        BuildersKt__Builders_commonKt.launch$default(this.f5933a, this.f5934b, null, new v1(this, null), 2, null);
    }

    @Override // com.honeyspace.sdk.database.PostPositionDataSource
    public final void deleteFromApps(String str) {
        gi.k.m(str, ExternalMethodEvent.COMPONENT_NAME);
        BuildersKt__Builders_commonKt.launch$default(this.f5933a, this.f5934b, null, new w1(this, str, null), 2, null);
    }

    @Override // com.honeyspace.sdk.database.PostPositionDataSource
    public final void deleteFromFrontHome(String str) {
        gi.k.m(str, ExternalMethodEvent.COMPONENT_NAME);
        BuildersKt__Builders_commonKt.launch$default(this.f5933a, this.f5934b, null, new x1(this, str, null), 2, null);
    }

    @Override // com.honeyspace.sdk.database.PostPositionDataSource
    public final void deleteFromHome(String str) {
        gi.k.m(str, ExternalMethodEvent.COMPONENT_NAME);
        BuildersKt__Builders_commonKt.launch$default(this.f5933a, this.f5934b, null, new y1(this, str, null), 2, null);
    }

    @Override // com.honeyspace.sdk.database.PostPositionDataSource
    public final PostPositionAppsData getAppsItem(String str) {
        gi.k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        w8.x xVarR = a().r();
        xVarR.getClass();
        f3.l0 l0VarY = f3.l0.Y(1, "SELECT * FROM apps WHERE component_name LIKE ? || '/%'");
        l0VarY.i(1, str);
        f3.d0 d0Var = xVarR.f24900a;
        d0Var.b();
        Cursor cursorT = zn.a.T(d0Var, l0VarY);
        try {
            int iU = xn.s.u(cursorT, "component_name");
            int iU2 = xn.s.u(cursorT, "is_preloaded_folder");
            int iU3 = xn.s.u(cursorT, "folder_name");
            int iU4 = xn.s.u(cursorT, "page_index");
            int iU5 = xn.s.u(cursorT, "result_state");
            PostPositionAppsData postPositionAppsData = null;
            if (cursorT.moveToFirst()) {
                postPositionAppsData = new PostPositionAppsData(cursorT.isNull(iU) ? null : cursorT.getString(iU), cursorT.getInt(iU2) != 0, cursorT.isNull(iU3) ? null : cursorT.getString(iU3), cursorT.getInt(iU4), cursorT.getInt(iU5) != 0);
            }
            return postPositionAppsData;
        } finally {
            cursorT.close();
            l0VarY.Z();
        }
    }

    @Override // com.honeyspace.sdk.database.PostPositionDataSource
    public final List getFrontHomeItems(String str) throws Throwable {
        f3.l0 l0Var;
        gi.k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        w8.x xVarR = a().r();
        xVarR.getClass();
        f3.l0 l0VarY = f3.l0.Y(1, "SELECT * FROM frontHome WHERE component_name LIKE ? || '/%'");
        l0VarY.i(1, str);
        f3.d0 d0Var = xVarR.f24900a;
        d0Var.b();
        Cursor cursorT = zn.a.T(d0Var, l0VarY);
        try {
            int iU = xn.s.u(cursorT, "component_name");
            int iU2 = xn.s.u(cursorT, FieldName.ITEM_TYPE);
            int iU3 = xn.s.u(cursorT, "is_preloaded_folder");
            int iU4 = xn.s.u(cursorT, "folder_name");
            int iU5 = xn.s.u(cursorT, "is_new_page_needed");
            int iU6 = xn.s.u(cursorT, "is_replaceable");
            int iU7 = xn.s.u(cursorT, "page_index");
            int iU8 = xn.s.u(cursorT, "cell_x");
            int iU9 = xn.s.u(cursorT, "cell_y");
            int iU10 = xn.s.u(cursorT, "span_x");
            int iU11 = xn.s.u(cursorT, "span_y");
            int iU12 = xn.s.u(cursorT, "shortcut_title");
            int iU13 = xn.s.u(cursorT, "shortcut_icon");
            l0Var = l0VarY;
            try {
                int iU14 = xn.s.u(cursorT, "result_state");
                ArrayList arrayList = new ArrayList(cursorT.getCount());
                while (cursorT.moveToNext()) {
                    int i6 = iU14;
                    int i10 = iU;
                    arrayList.add(new PostPositionFrontHomeData(cursorT.isNull(iU) ? null : cursorT.getString(iU), cursorT.getInt(iU2), cursorT.getInt(iU3) != 0, cursorT.isNull(iU4) ? null : cursorT.getString(iU4), cursorT.getInt(iU5) != 0, cursorT.getInt(iU6) != 0, cursorT.getInt(iU7), cursorT.getInt(iU8), cursorT.getInt(iU9), cursorT.getInt(iU10), cursorT.getInt(iU11), cursorT.isNull(iU12) ? null : cursorT.getString(iU12), cursorT.isNull(iU13) ? null : cursorT.getBlob(iU13), cursorT.getInt(i6) != 0));
                    iU = i10;
                    iU14 = i6;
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

    @Override // com.honeyspace.sdk.database.PostPositionDataSource
    public final List getHomeItems(String str) throws Throwable {
        f3.l0 l0Var;
        gi.k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        w8.x xVarR = a().r();
        xVarR.getClass();
        f3.l0 l0VarY = f3.l0.Y(1, "SELECT * FROM home WHERE component_name LIKE ? || '/%'");
        l0VarY.i(1, str);
        f3.d0 d0Var = xVarR.f24900a;
        d0Var.b();
        Cursor cursorT = zn.a.T(d0Var, l0VarY);
        try {
            int iU = xn.s.u(cursorT, "component_name");
            int iU2 = xn.s.u(cursorT, FieldName.ITEM_TYPE);
            int iU3 = xn.s.u(cursorT, "is_preloaded_folder");
            int iU4 = xn.s.u(cursorT, "folder_name");
            int iU5 = xn.s.u(cursorT, "is_new_page_needed");
            int iU6 = xn.s.u(cursorT, "is_replaceable");
            int iU7 = xn.s.u(cursorT, "page_index");
            int iU8 = xn.s.u(cursorT, "cell_x");
            int iU9 = xn.s.u(cursorT, "cell_y");
            int iU10 = xn.s.u(cursorT, "span_x");
            int iU11 = xn.s.u(cursorT, "span_y");
            int iU12 = xn.s.u(cursorT, "shortcut_title");
            int iU13 = xn.s.u(cursorT, "shortcut_icon");
            l0Var = l0VarY;
            try {
                int iU14 = xn.s.u(cursorT, "result_state");
                ArrayList arrayList = new ArrayList(cursorT.getCount());
                while (cursorT.moveToNext()) {
                    int i6 = iU14;
                    int i10 = iU;
                    arrayList.add(new PostPositionHomeData(cursorT.isNull(iU) ? null : cursorT.getString(iU), cursorT.getInt(iU2), cursorT.getInt(iU3) != 0, cursorT.isNull(iU4) ? null : cursorT.getString(iU4), cursorT.getInt(iU5) != 0, cursorT.getInt(iU6) != 0, cursorT.getInt(iU7), cursorT.getInt(iU8), cursorT.getInt(iU9), cursorT.getInt(iU10), cursorT.getInt(iU11), cursorT.isNull(iU12) ? null : cursorT.getString(iU12), cursorT.isNull(iU13) ? null : cursorT.getBlob(iU13), cursorT.getInt(i6) != 0));
                    iU = i10;
                    iU14 = i6;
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

    @Override // com.honeyspace.sdk.database.PostPositionDataSource
    public final void insert(PostPositionHomeData postPositionHomeData) {
        gi.k.m(postPositionHomeData, ParserConstants.TAG_ITEM);
        BuildersKt__Builders_commonKt.launch$default(this.f5933a, this.f5934b, null, new z1(this, postPositionHomeData, null), 2, null);
    }

    @Override // com.honeyspace.sdk.database.PostPositionDataSource
    public final boolean isExistOnApps(String str) {
        gi.k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        w8.x xVarR = a().r();
        xVarR.getClass();
        f3.l0 l0VarY = f3.l0.Y(1, "SELECT COUNT(*) FROM apps WHERE component_name LIKE ? || '/%'");
        l0VarY.i(1, str);
        f3.d0 d0Var = xVarR.f24900a;
        d0Var.b();
        Cursor cursorT = zn.a.T(d0Var, l0VarY);
        try {
            int i6 = cursorT.moveToFirst() ? cursorT.getInt(0) : 0;
            cursorT.close();
            l0VarY.Z();
            return i6 > 0;
        } catch (Throwable th2) {
            cursorT.close();
            l0VarY.Z();
            throw th2;
        }
    }

    @Override // com.honeyspace.sdk.database.PostPositionDataSource
    public final boolean isExistOnFrontHome(String str) {
        gi.k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        w8.x xVarR = a().r();
        xVarR.getClass();
        f3.l0 l0VarY = f3.l0.Y(1, "SELECT COUNT(*) FROM frontHome WHERE component_name LIKE ? || '/%'");
        l0VarY.i(1, str);
        f3.d0 d0Var = xVarR.f24900a;
        d0Var.b();
        Cursor cursorT = zn.a.T(d0Var, l0VarY);
        try {
            int i6 = cursorT.moveToFirst() ? cursorT.getInt(0) : 0;
            cursorT.close();
            l0VarY.Z();
            return i6 > 0;
        } catch (Throwable th2) {
            cursorT.close();
            l0VarY.Z();
            throw th2;
        }
    }

    @Override // com.honeyspace.sdk.database.PostPositionDataSource
    public final boolean isExistOnHome(String str) {
        gi.k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        w8.x xVarR = a().r();
        xVarR.getClass();
        f3.l0 l0VarY = f3.l0.Y(1, "SELECT COUNT(*) FROM home WHERE component_name LIKE ? || '/%'");
        l0VarY.i(1, str);
        f3.d0 d0Var = xVarR.f24900a;
        d0Var.b();
        Cursor cursorT = zn.a.T(d0Var, l0VarY);
        try {
            int i6 = cursorT.moveToFirst() ? cursorT.getInt(0) : 0;
            cursorT.close();
            l0VarY.Z();
            return i6 > 0;
        } catch (Throwable th2) {
            cursorT.close();
            l0VarY.Z();
            throw th2;
        }
    }

    @Override // com.honeyspace.sdk.database.PostPositionDataSource
    public final boolean isItemExistOnApps() {
        w8.x xVarR = a().r();
        xVarR.getClass();
        boolean z2 = false;
        f3.l0 l0VarY = f3.l0.Y(0, "SELECT COUNT(*) FROM apps");
        f3.d0 d0Var = xVarR.f24900a;
        d0Var.b();
        Cursor cursorT = zn.a.T(d0Var, l0VarY);
        try {
            if (cursorT.moveToFirst() && cursorT.getInt(0) != 0) {
                z2 = true;
            }
            return z2;
        } finally {
            cursorT.close();
            l0VarY.Z();
        }
    }

    @Override // com.honeyspace.sdk.database.PostPositionDataSource
    public final boolean isItemExistOnFrontHome() {
        w8.x xVarR = a().r();
        xVarR.getClass();
        boolean z2 = false;
        f3.l0 l0VarY = f3.l0.Y(0, "SELECT COUNT(*) FROM frontHome");
        f3.d0 d0Var = xVarR.f24900a;
        d0Var.b();
        Cursor cursorT = zn.a.T(d0Var, l0VarY);
        try {
            if (cursorT.moveToFirst() && cursorT.getInt(0) != 0) {
                z2 = true;
            }
            return z2;
        } finally {
            cursorT.close();
            l0VarY.Z();
        }
    }

    @Override // com.honeyspace.sdk.database.PostPositionDataSource
    public final boolean isItemExistOnHome() {
        w8.x xVarR = a().r();
        xVarR.getClass();
        boolean z2 = false;
        f3.l0 l0VarY = f3.l0.Y(0, "SELECT COUNT(*) FROM home");
        f3.d0 d0Var = xVarR.f24900a;
        d0Var.b();
        Cursor cursorT = zn.a.T(d0Var, l0VarY);
        try {
            if (cursorT.moveToFirst() && cursorT.getInt(0) != 0) {
                z2 = true;
            }
            return z2;
        } finally {
            cursorT.close();
            l0VarY.Z();
        }
    }

    @Override // com.honeyspace.sdk.database.PostPositionDataSource
    public final void update(PostPositionHomeData postPositionHomeData) {
        gi.k.m(postPositionHomeData, ParserConstants.TAG_ITEM);
        BuildersKt__Builders_commonKt.launch$default(this.f5933a, this.f5934b, null, new c2(this, postPositionHomeData, null), 2, null);
    }

    @Override // com.honeyspace.sdk.database.PostPositionDataSource
    public final void insert(PostPositionAppsData postPositionAppsData) {
        gi.k.m(postPositionAppsData, ParserConstants.TAG_ITEM);
        BuildersKt__Builders_commonKt.launch$default(this.f5933a, this.f5934b, null, new a2(this, postPositionAppsData, null), 2, null);
    }

    @Override // com.honeyspace.sdk.database.PostPositionDataSource
    public final void update(PostPositionAppsData postPositionAppsData) {
        gi.k.m(postPositionAppsData, ParserConstants.TAG_ITEM);
        BuildersKt__Builders_commonKt.launch$default(this.f5933a, this.f5934b, null, new d2(this, postPositionAppsData, null), 2, null);
    }

    @Override // com.honeyspace.sdk.database.PostPositionDataSource
    public final void insert(PostPositionFrontHomeData postPositionFrontHomeData) {
        gi.k.m(postPositionFrontHomeData, ParserConstants.TAG_ITEM);
        BuildersKt__Builders_commonKt.launch$default(this.f5933a, this.f5934b, null, new b2(this, postPositionFrontHomeData, null), 2, null);
    }

    @Override // com.honeyspace.sdk.database.PostPositionDataSource
    public final void update(PostPositionFrontHomeData postPositionFrontHomeData) {
        gi.k.m(postPositionFrontHomeData, ParserConstants.TAG_ITEM);
        BuildersKt__Builders_commonKt.launch$default(this.f5933a, this.f5934b, null, new e2(this, postPositionFrontHomeData, null), 2, null);
    }
}
