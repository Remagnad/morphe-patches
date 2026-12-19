package ti;

import android.content.ContentResolver;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteException;
import android.net.Uri;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.ItemKt;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;

/* JADX INFO: loaded from: classes2.dex */
public final class b0 implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f23081e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final e0 f23082h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final GlobalSettingsDataSource f23083i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f23084j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ArrayList f23085k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final z f23086l;

    @Inject
    public b0(@ApplicationContext Context context, e0 e0Var, GlobalSettingsDataSource globalSettingsDataSource) {
        gi.k.m(context, "context");
        gi.k.m(e0Var, "presetCreator");
        gi.k.m(globalSettingsDataSource, "globalSettingsDataSource");
        this.f23081e = context;
        this.f23082h = e0Var;
        this.f23083i = globalSettingsDataSource;
        this.f23084j = "AppsEdge.Migration";
        this.f23085k = new ArrayList();
        this.f23086l = new z();
    }

    public final void a(int i6, long j10) {
        ArrayList arrayList = this.f23085k;
        if (i6 != 2) {
            if (i6 != 4) {
                arrayList.add(d(i6, j10));
                return;
            } else {
                b(j10, -1, -1);
                return;
            }
        }
        Context context = this.f23081e;
        ui.i iVar = new ui.i(0, 2, 0, (String) null, 0, (String) null, 0, 0, (String) null, 1019);
        z zVar = this.f23086l;
        int i10 = zVar.f23227a + 1;
        zVar.f23227a = i10;
        iVar.f24123a = i10;
        try {
            Cursor cursorQuery = context.getContentResolver().query(y.f23226a, null, null, null, null);
            if (cursorQuery != null) {
                try {
                    if (cursorQuery.getCount() <= 0) {
                        k9.c.l(cursorQuery, null);
                    } else {
                        cursorQuery.moveToFirst();
                        do {
                            if (cursorQuery.getInt(cursorQuery.getColumnIndex("id")) == j10) {
                                String string = cursorQuery.getString(cursorQuery.getColumnIndex(SharedDataConstants.STACKED_WIDGET_LABEL_KEY));
                                gi.k.l(string, "cursor.getString(\n      …                        )");
                                iVar.f24129g = string;
                                int i11 = cursorQuery.getInt(cursorQuery.getColumnIndex(ParserConstants.ATTR_COLOR));
                                iVar.f24130h = i11;
                                if (i11 == 5) {
                                    iVar.f24131i = 8;
                                    iVar.f24130h = cursorQuery.getInt(cursorQuery.getColumnIndex("custom_color"));
                                }
                            }
                        } while (cursorQuery.moveToNext());
                        k9.c.l(cursorQuery, null);
                    }
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        k9.c.l(cursorQuery, th2);
                        throw th3;
                    }
                }
            } else {
                k9.c.l(cursorQuery, null);
            }
        } catch (SQLiteException e3) {
            LogTagBuildersKt.errorInfo(this, e3.toString());
        }
        ArrayList arrayList2 = new ArrayList();
        try {
            Cursor cursorQuery2 = context.getContentResolver().query(a.f23074a, null, null, null, null);
            if (cursorQuery2 != null) {
                try {
                    if (cursorQuery2.getCount() <= 0) {
                        k9.c.l(cursorQuery2, null);
                    } else {
                        cursorQuery2.moveToFirst();
                        do {
                            if (cursorQuery2.getLong(cursorQuery2.getColumnIndex("folder_id")) == j10) {
                                arrayList2.add(Long.valueOf(cursorQuery2.getLong(cursorQuery2.getColumnIndex("apps_id"))));
                            }
                        } while (cursorQuery2.moveToNext());
                        k9.c.l(cursorQuery2, null);
                    }
                } catch (Throwable th4) {
                    try {
                        throw th4;
                    } catch (Throwable th5) {
                        k9.c.l(cursorQuery2, th4);
                        throw th5;
                    }
                }
            } else {
                k9.c.l(cursorQuery2, null);
            }
        } catch (SQLiteException e10) {
            LogTagBuildersKt.errorInfo(this, e10.toString());
        }
        int i12 = 0;
        for (Object obj : arrayList2) {
            int i13 = i12 + 1;
            if (i12 < 0) {
                uh.a.k0();
                throw null;
            }
            long jLongValue = ((Number) obj).longValue();
            if (Integer.parseInt((String) dn.n.D0(e(jLongValue), new String[]{ItemKt.OLD_TYPE_DELIMITER}).get(0)) == 4) {
                b(jLongValue, iVar.f24123a, i12);
            } else {
                ui.i iVarD = d(0, jLongValue);
                int i14 = zVar.f23227a + 1;
                zVar.f23227a = i14;
                iVarD.f24123a = i14;
                iVarD.f24126d = i12;
                iVarD.f24124b = iVar.f24123a;
                arrayList.add(iVarD);
            }
            i12 = i13;
        }
        arrayList.add(iVar);
    }

    public final void b(long j10, int i6, int i10) {
        String strC;
        List listD0 = dn.n.D0(e(j10), new String[]{ItemKt.OLD_TYPE_DELIMITER});
        if (!listD0.isEmpty() && Integer.parseInt((String) listD0.get(0)) == 4) {
            try {
                List listD1 = dn.n.D0((CharSequence) listD0.get(1), new String[]{";"});
                if (listD1.size() >= 6) {
                    strC = c((String) listD0.get(1));
                } else {
                    if (listD1.size() != 4) {
                        return;
                    }
                    strC = dn.n.y0("2;3;0.0;0.0;" + listD1.get(2) + ";" + listD1.get(3), ":0&", PairAppsItem.DELIMITER_USER_ID);
                }
                ui.i iVar = new ui.i(0, 4, 0, (String) null, 0, (String) null, 0, 0, (String) null, 1019);
                z zVar = this.f23086l;
                int i11 = zVar.f23227a + 1;
                zVar.f23227a = i11;
                iVar.f24123a = i11;
                iVar.f24132j = strC;
                if (i6 != -1) {
                    iVar.f24124b = i6;
                    iVar.f24126d = i10;
                }
                this.f23085k.add(iVar);
            } catch (ArrayIndexOutOfBoundsException e3) {
                LogTagBuildersKt.warn(this, "migration error " + e3);
            } catch (NumberFormatException e10) {
                LogTagBuildersKt.warn(this, "migration error " + e10);
            }
        }
    }

    public final String c(String str) {
        ArrayList arrayListX0 = nm.m.X0(dn.n.D0(dn.n.y0(str, ":0&", PairAppsItem.DELIMITER_USER_ID), new String[]{";"}));
        PairAppsItem.PairInfo pairInfo = PairAppsItem.PairInfo.COUNT;
        if (gi.k.d(arrayListX0.get(pairInfo.getType()), "3")) {
            PairAppsItem.PairInfo pairInfo2 = PairAppsItem.PairInfo.COMPONENT1;
            String str2 = (String) arrayListX0.get(pairInfo2.getType());
            int type = pairInfo2.getType();
            PairAppsItem.PairInfo pairInfo3 = PairAppsItem.PairInfo.COMPONENT2;
            arrayListX0.set(type, arrayListX0.get(pairInfo3.getType()));
            arrayListX0.set(pairInfo3.getType(), str2);
        } else if (gi.k.d(arrayListX0.get(pairInfo.getType()), "13")) {
            arrayListX0.set(pairInfo.getType(), "3");
        } else {
            PairAppsItem.PairInfo pairInfo4 = PairAppsItem.PairInfo.ORIENTATION;
            String str3 = (String) arrayListX0.get(pairInfo4.getType());
            if (gi.k.d(str3, "1")) {
                arrayListX0.set(pairInfo4.getType(), "3");
            } else if (gi.k.d(str3, "0")) {
                arrayListX0.set(pairInfo4.getType(), "2");
            }
        }
        return nm.m.M0(arrayListX0, ";", null, null, null, 62);
    }

    public final ui.i d(int i6, long j10) {
        List listD0 = dn.n.D0(e(j10), new String[]{ItemKt.OLD_TYPE_DELIMITER, ItemKt.OLD_DELIMITER_USER_ID});
        z zVar = this.f23086l;
        int i10 = zVar.f23227a + 1;
        zVar.f23227a = i10;
        return new ui.i(i10, i6, 0, (String) listD0.get(1), Integer.parseInt((String) listD0.get(2)), (String) null, 0, 0, (String) null, 970);
    }

    public final synchronized String e(long j10) {
        try {
            ContentResolver contentResolver = this.f23081e.getContentResolver();
            Uri uri = b.f23080a;
            Cursor cursorQuery = contentResolver.query(b.f23080a, null, null, null, null);
            if (cursorQuery != null) {
                try {
                    if (cursorQuery.getCount() > 0) {
                        cursorQuery.moveToFirst();
                        do {
                            if (cursorQuery.getLong(cursorQuery.getColumnIndex("id")) == j10) {
                                String string = cursorQuery.getString(cursorQuery.getColumnIndex("info"));
                                gi.k.l(string, "cursor.getString(cursor.…x(Apps.COLUMN_APPS_INFO))");
                                k9.c.l(cursorQuery, null);
                                return string;
                            }
                        } while (cursorQuery.moveToNext());
                        k9.c.l(cursorQuery, null);
                        return "";
                    }
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        k9.c.l(cursorQuery, th2);
                        throw th3;
                    }
                }
            }
            k9.c.l(cursorQuery, null);
            return "";
        } catch (SQLiteException e3) {
            LogTagBuildersKt.errorInfo(this, e3.toString());
        }
    }

    /* JADX WARN: Code duplicated, block: B:51:0x0117  */
    /* JADX WARN: Code duplicated, block: B:53:0x0123  */
    /* JADX WARN: Code duplicated, block: B:59:0x0134  */
    /* JADX WARN: Code duplicated, block: B:61:0x013c A[LOOP:1: B:57:0x012e->B:61:0x013c, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:66:0x0154 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:74:0x012a A[EDGE_INSN: B:74:0x012a->B:56:0x012a BREAK  A[LOOP:0: B:49:0x0110->B:76:0x0110], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:75:0x0126 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:77:0x0110 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0019  */
    /* JADX WARN: Code duplicated, block: B:80:0x0142 A[SYNTHETIC] */
    public final Object f(w wVar, Continuation continuation) {
        a0 a0Var;
        ArrayList arrayList;
        Iterator it;
        int i6;
        ArrayList arrayList2;
        int i10;
        Object next;
        b0 b0Var = this;
        w wVar2 = wVar;
        if (continuation instanceof a0) {
            a0Var = (a0) continuation;
            int i11 = a0Var.f23079k;
            if ((i11 & Integer.MIN_VALUE) != 0) {
                a0Var.f23079k = i11 - Integer.MIN_VALUE;
            } else {
                a0Var = new a0(b0Var, continuation);
            }
        } else {
            a0Var = new a0(b0Var, continuation);
        }
        Object obj = a0Var.f23077i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i12 = a0Var.f23079k;
        mm.n nVar = mm.n.f17980a;
        if (i12 == 0) {
            uh.a.l0(obj);
            LogTagBuildersKt.info(b0Var, "restore");
            SettingsKey settingsKey = ki.a.f16546g;
            GlobalSettingsDataSource globalSettingsDataSource = b0Var.f23083i;
            globalSettingsDataSource.put(settingsKey, globalSettingsDataSource.get(settingsKey).getValue());
            SettingsKey settingsKey2 = ki.a.f16547h;
            globalSettingsDataSource.put(settingsKey2, globalSettingsDataSource.get(settingsKey2).getValue());
            SettingsKey settingsKey3 = ki.a.f16548i;
            globalSettingsDataSource.put(settingsKey3, globalSettingsDataSource.get(settingsKey3).getValue());
            SettingsKey settingsKey4 = ki.a.f16545f;
            globalSettingsDataSource.put(settingsKey4, globalSettingsDataSource.get(settingsKey4).getValue());
            try {
                Cursor cursorQuery = b0Var.f23081e.getContentResolver().query(c0.f23092a, null, null, null, null);
                if (cursorQuery != null) {
                    try {
                        int columnIndex = cursorQuery.getColumnIndex(SALogging.Constants.Detail.KEY_TYPE);
                        int columnIndex2 = cursorQuery.getColumnIndex("id_by_type");
                        while (cursorQuery.moveToNext()) {
                            b0Var.a(cursorQuery.getInt(columnIndex), cursorQuery.getInt(columnIndex2));
                        }
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            k9.c.l(cursorQuery, th2);
                            throw th3;
                        }
                    }
                }
                k9.c.l(cursorQuery, null);
            } catch (SQLiteException e3) {
                LogTagBuildersKt.errorInfo(b0Var, e3.toString());
            } catch (NullPointerException e10) {
                LogTagBuildersKt.errorInfo(b0Var, e10.toString());
            }
            if (b0Var.f23085k.isEmpty()) {
                a0Var.f23079k = 1;
                return b0Var.f23082h.a(wVar2, a0Var) == coroutine_suspended ? coroutine_suspended : nVar;
            }
            a0Var.f23075e = b0Var;
            a0Var.f23076h = wVar2;
            a0Var.f23079k = 2;
            if (wVar2.g(a0Var) == coroutine_suspended) {
                return coroutine_suspended;
            }
            ArrayList arrayList3 = b0Var.f23085k;
            arrayList = new ArrayList();
            it = arrayList3.iterator();
            while (true) {
                i6 = 0;
                if (it.hasNext()) {
                    break;
                    break;
                }
                next = it.next();
                if ((((ui.i) next).f24124b == -1 ? 1 : 0) != 0) {
                    arrayList.add(next);
                }
            }
            for (Object obj2 : arrayList) {
                i10 = i6 + 1;
                if (i6 >= 0) {
                    uh.a.k0();
                    throw null;
                }
                ((ui.i) obj2).f24126d = i6;
                i6 = i10;
            }
            arrayList2 = b0Var.f23085k;
            a0Var.f23075e = b0Var;
            a0Var.f23076h = null;
            a0Var.f23079k = 3;
            if (wVar2.o(arrayList2, a0Var) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i12 == 1) {
                uh.a.l0(obj);
            }
            if (i12 == 2) {
                w wVar3 = a0Var.f23076h;
                b0 b0Var2 = a0Var.f23075e;
                uh.a.l0(obj);
                wVar2 = wVar3;
                b0Var = b0Var2;
                ArrayList arrayList4 = b0Var.f23085k;
                arrayList = new ArrayList();
                it = arrayList4.iterator();
                while (true) {
                    i6 = 0;
                    if (it.hasNext()) {
                        break;
                    }
                    next = it.next();
                    if ((((ui.i) next).f24124b == -1 ? 1 : 0) != 0) {
                        arrayList.add(next);
                    }
                }
                while (r0.hasNext()) {
                    i10 = i6 + 1;
                    if (i6 >= 0) {
                        uh.a.k0();
                        throw null;
                    }
                    ((ui.i) obj2).f24126d = i6;
                    i6 = i10;
                }
                arrayList2 = b0Var.f23085k;
                a0Var.f23075e = b0Var;
                a0Var.f23076h = null;
                a0Var.f23079k = 3;
                if (wVar2.o(arrayList2, a0Var) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i12 != 3) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                b0Var = a0Var.f23075e;
                uh.a.l0(obj);
            }
        }
        b0Var.f23081e.getContentResolver().delete(Uri.parse("content://com.samsung.android.app.appsedge.data.AppsEdgeDataProvider/clearDB"), null, null);
        return nVar;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f23084j;
    }
}
