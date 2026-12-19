package f3;

import android.database.Cursor;
import android.database.sqlite.SQLiteException;
import android.util.Log;
import com.honeyspace.data.db.IconDB_Impl;
import com.honeyspace.data.db.PostPositionDB_Impl;
import com.honeyspace.data.db.SpaceDB_Impl;
import com.honeyspace.data.db.SpaceListDB_Impl;
import com.honeyspace.search.datamodel.repository.SuggestionDatabase_Impl;
import com.honeyspace.ui.honeypots.tasklist.data.db.TaskLockDB_Impl;
import com.samsung.app.honeyspace.edge.appsedge.data.db.AppsEdgeDatabase_Impl;
import com.samsung.app.honeyspace.edge.fromrecent.database.MostUsedAppsDatabase_Impl;
import f.u0;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;

/* JADX INFO: loaded from: classes.dex */
public final class k0 extends i0 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public k f10243b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final i0 f10244c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f10245d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f10246e;

    public k0(k kVar, w8.i iVar, String str, String str2) {
        super(iVar.f10221a);
        this.f10243b = kVar;
        this.f10244c = iVar;
        this.f10245d = str;
        this.f10246e = str2;
    }

    @Override // f3.i0
    public final void c(l3.c cVar) {
    }

    @Override // f3.i0
    public final void d(l3.c cVar) {
        Cursor cursorN = cVar.N("SELECT count(*) FROM sqlite_master WHERE name != 'android_metadata'");
        try {
            int i6 = 0;
            boolean z2 = cursorN.moveToFirst() && cursorN.getInt(0) == 0;
            k9.c.l(cursorN, null);
            i0 i0Var = this.f10244c;
            i0Var.a(cVar);
            if (!z2) {
                j0 j0VarH = i0Var.h(cVar);
                if (!j0VarH.f10226c) {
                    throw new IllegalStateException("Pre-packaged database has an invalid schema: " + j0VarH.f10225b);
                }
            }
            i(cVar);
            w8.i iVar = (w8.i) i0Var;
            int i10 = iVar.f24864b;
            d0 d0Var = iVar.f24865c;
            switch (i10) {
                case 0:
                    IconDB_Impl iconDB_Impl = (IconDB_Impl) d0Var;
                    List list = iconDB_Impl.f10176g;
                    if (list != null) {
                        int size = list.size();
                        while (i6 < size) {
                            ((c0) iconDB_Impl.f10176g.get(i6)).a(cVar);
                            i6++;
                        }
                        return;
                    }
                    return;
                case 1:
                    PostPositionDB_Impl postPositionDB_Impl = (PostPositionDB_Impl) d0Var;
                    List list2 = postPositionDB_Impl.f10176g;
                    if (list2 != null) {
                        int size2 = list2.size();
                        while (i6 < size2) {
                            ((c0) postPositionDB_Impl.f10176g.get(i6)).a(cVar);
                            i6++;
                        }
                        return;
                    }
                    return;
                case 2:
                    SpaceDB_Impl spaceDB_Impl = (SpaceDB_Impl) d0Var;
                    List list3 = spaceDB_Impl.f10176g;
                    if (list3 != null) {
                        int size3 = list3.size();
                        while (i6 < size3) {
                            ((c0) spaceDB_Impl.f10176g.get(i6)).a(cVar);
                            i6++;
                        }
                        return;
                    }
                    return;
                case 3:
                    SpaceListDB_Impl spaceListDB_Impl = (SpaceListDB_Impl) d0Var;
                    List list4 = spaceListDB_Impl.f10176g;
                    if (list4 != null) {
                        int size4 = list4.size();
                        while (i6 < size4) {
                            ((c0) spaceListDB_Impl.f10176g.get(i6)).a(cVar);
                            i6++;
                        }
                        return;
                    }
                    return;
                case 4:
                    SuggestionDatabase_Impl suggestionDatabase_Impl = (SuggestionDatabase_Impl) d0Var;
                    List list5 = suggestionDatabase_Impl.f10176g;
                    if (list5 != null) {
                        int size5 = list5.size();
                        while (i6 < size5) {
                            ((c0) suggestionDatabase_Impl.f10176g.get(i6)).a(cVar);
                            i6++;
                        }
                        return;
                    }
                    return;
                case 5:
                    TaskLockDB_Impl taskLockDB_Impl = (TaskLockDB_Impl) d0Var;
                    List list6 = taskLockDB_Impl.f10176g;
                    if (list6 != null) {
                        int size6 = list6.size();
                        while (i6 < size6) {
                            ((c0) taskLockDB_Impl.f10176g.get(i6)).a(cVar);
                            i6++;
                        }
                        return;
                    }
                    return;
                case 6:
                    AppsEdgeDatabase_Impl appsEdgeDatabase_Impl = (AppsEdgeDatabase_Impl) d0Var;
                    List list7 = appsEdgeDatabase_Impl.f10176g;
                    if (list7 != null) {
                        int size7 = list7.size();
                        while (i6 < size7) {
                            ((c0) appsEdgeDatabase_Impl.f10176g.get(i6)).a(cVar);
                            i6++;
                        }
                        return;
                    }
                    return;
                default:
                    MostUsedAppsDatabase_Impl mostUsedAppsDatabase_Impl = (MostUsedAppsDatabase_Impl) d0Var;
                    List list8 = mostUsedAppsDatabase_Impl.f10176g;
                    if (list8 != null) {
                        int size8 = list8.size();
                        while (i6 < size8) {
                            ((c0) mostUsedAppsDatabase_Impl.f10176g.get(i6)).a(cVar);
                            i6++;
                        }
                        return;
                    }
                    return;
            }
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                k9.c.l(cursorN, th2);
                throw th3;
            }
        }
    }

    @Override // f3.i0
    public final void e(l3.c cVar, int i6, int i10) {
        g(cVar, i6, i10);
    }

    @Override // f3.i0
    public final void f(l3.c cVar) {
        Cursor cursorN = cVar.N("SELECT 1 FROM sqlite_master WHERE type = 'table' AND name='room_master_table'");
        try {
            int i6 = 0;
            boolean z2 = cursorN.moveToFirst() && cursorN.getInt(0) != 0;
            k9.c.l(cursorN, null);
            if (z2) {
                Cursor cursorV = cVar.v(new k3.a("SELECT identity_hash FROM room_master_table WHERE id = 42 LIMIT 1"));
                try {
                    String string = cursorV.moveToFirst() ? cursorV.getString(0) : null;
                    k9.c.l(cursorV, null);
                    String str = this.f10245d;
                    if (!gi.k.d(str, string) && !gi.k.d(this.f10246e, string)) {
                        throw new IllegalStateException("Room cannot verify the data integrity. Looks like you've changed schema but forgot to update the version number. You can simply fix this by increasing the version number. Expected identity hash: " + str + ", found: " + string);
                    }
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        k9.c.l(cursorV, th2);
                        throw th3;
                    }
                }
            } else {
                j0 j0VarH = this.f10244c.h(cVar);
                if (!j0VarH.f10226c) {
                    throw new IllegalStateException("Pre-packaged database has an invalid schema: " + j0VarH.f10225b);
                }
                i(cVar);
            }
            w8.i iVar = (w8.i) this.f10244c;
            switch (iVar.f24864b) {
                case 0:
                    ((IconDB_Impl) iVar.f24865c).f10170a = cVar;
                    ((IconDB_Impl) iVar.f24865c).m(cVar);
                    List list = ((IconDB_Impl) iVar.f24865c).f10176g;
                    if (list != null) {
                        int size = list.size();
                        while (i6 < size) {
                            ((c0) ((IconDB_Impl) iVar.f24865c).f10176g.get(i6)).getClass();
                            i6++;
                        }
                    }
                    break;
                case 1:
                    ((PostPositionDB_Impl) iVar.f24865c).f10170a = cVar;
                    ((PostPositionDB_Impl) iVar.f24865c).m(cVar);
                    List list2 = ((PostPositionDB_Impl) iVar.f24865c).f10176g;
                    if (list2 != null) {
                        int size2 = list2.size();
                        while (i6 < size2) {
                            ((c0) ((PostPositionDB_Impl) iVar.f24865c).f10176g.get(i6)).getClass();
                            i6++;
                        }
                    }
                    break;
                case 2:
                    ((SpaceDB_Impl) iVar.f24865c).f10170a = cVar;
                    cVar.h("PRAGMA foreign_keys = ON");
                    ((SpaceDB_Impl) iVar.f24865c).m(cVar);
                    List list3 = ((SpaceDB_Impl) iVar.f24865c).f10176g;
                    if (list3 != null) {
                        int size3 = list3.size();
                        while (i6 < size3) {
                            ((c0) ((SpaceDB_Impl) iVar.f24865c).f10176g.get(i6)).getClass();
                            i6++;
                        }
                    }
                    break;
                case 3:
                    ((SpaceListDB_Impl) iVar.f24865c).f10170a = cVar;
                    ((SpaceListDB_Impl) iVar.f24865c).m(cVar);
                    List list4 = ((SpaceListDB_Impl) iVar.f24865c).f10176g;
                    if (list4 != null) {
                        int size4 = list4.size();
                        while (i6 < size4) {
                            ((c0) ((SpaceListDB_Impl) iVar.f24865c).f10176g.get(i6)).getClass();
                            i6++;
                        }
                    }
                    break;
                case 4:
                    ((SuggestionDatabase_Impl) iVar.f24865c).f10170a = cVar;
                    ((SuggestionDatabase_Impl) iVar.f24865c).m(cVar);
                    List list5 = ((SuggestionDatabase_Impl) iVar.f24865c).f10176g;
                    if (list5 != null) {
                        int size5 = list5.size();
                        while (i6 < size5) {
                            ((c0) ((SuggestionDatabase_Impl) iVar.f24865c).f10176g.get(i6)).getClass();
                            i6++;
                        }
                    }
                    break;
                case 5:
                    ((TaskLockDB_Impl) iVar.f24865c).f10170a = cVar;
                    ((TaskLockDB_Impl) iVar.f24865c).m(cVar);
                    List list6 = ((TaskLockDB_Impl) iVar.f24865c).f10176g;
                    if (list6 != null) {
                        int size6 = list6.size();
                        while (i6 < size6) {
                            ((c0) ((TaskLockDB_Impl) iVar.f24865c).f10176g.get(i6)).getClass();
                            i6++;
                        }
                    }
                    break;
                case 6:
                    ((AppsEdgeDatabase_Impl) iVar.f24865c).f10170a = cVar;
                    ((AppsEdgeDatabase_Impl) iVar.f24865c).m(cVar);
                    List list7 = ((AppsEdgeDatabase_Impl) iVar.f24865c).f10176g;
                    if (list7 != null) {
                        int size7 = list7.size();
                        while (i6 < size7) {
                            ((c0) ((AppsEdgeDatabase_Impl) iVar.f24865c).f10176g.get(i6)).getClass();
                            i6++;
                        }
                    }
                    break;
                default:
                    ((MostUsedAppsDatabase_Impl) iVar.f24865c).f10170a = cVar;
                    ((MostUsedAppsDatabase_Impl) iVar.f24865c).m(cVar);
                    List list8 = ((MostUsedAppsDatabase_Impl) iVar.f24865c).f10176g;
                    if (list8 != null) {
                        int size8 = list8.size();
                        while (i6 < size8) {
                            ((c0) ((MostUsedAppsDatabase_Impl) iVar.f24865c).f10176g.get(i6)).getClass();
                            i6++;
                        }
                    }
                    break;
            }
            this.f10243b = null;
        } catch (Throwable th4) {
            try {
                throw th4;
            } catch (Throwable th5) {
                k9.c.l(cursorN, th4);
                throw th5;
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:36:0x0073  */
    /* JADX WARN: Code duplicated, block: B:37:0x0075  */
    /* JADX WARN: Code duplicated, block: B:69:0x00fe  */
    @Override // f3.i0
    public final void g(l3.c cVar, int i6, int i10) {
        boolean z2;
        Iterable iterable;
        boolean z3;
        boolean z9;
        k kVar = this.f10243b;
        i0 i0Var = this.f10244c;
        int i11 = 0;
        if (kVar != null) {
            u0 u0Var = kVar.f10230d;
            u0Var.getClass();
            z2 = true;
            if (i6 != i10) {
                boolean z10 = i10 > i6;
                ArrayList arrayList = new ArrayList();
                int iIntValue = i6;
                while (true) {
                    if (!(!z10 ? iIntValue <= i10 : iIntValue >= i10)) {
                        iterable = arrayList;
                        break;
                    }
                    TreeMap treeMap = (TreeMap) ((Map) u0Var.f10108h).get(Integer.valueOf(iIntValue));
                    if (treeMap != null) {
                        Iterator it = (z10 ? treeMap.descendingKeySet() : treeMap.keySet()).iterator();
                        while (true) {
                            if (!it.hasNext()) {
                                z3 = false;
                                break;
                            }
                            Integer num = (Integer) it.next();
                            if (z10) {
                                int i12 = iIntValue + 1;
                                gi.k.l(num, "targetVersion");
                                int iIntValue2 = num.intValue();
                                if (i12 > iIntValue2 || iIntValue2 > i10) {
                                    z9 = false;
                                } else {
                                    z9 = true;
                                }
                            } else {
                                gi.k.l(num, "targetVersion");
                                int iIntValue3 = num.intValue();
                                if (i10 > iIntValue3 || iIntValue3 >= iIntValue) {
                                    z9 = false;
                                } else {
                                    z9 = true;
                                }
                            }
                            if (z9) {
                                Object obj = treeMap.get(num);
                                gi.k.j(obj);
                                arrayList.add(obj);
                                iIntValue = num.intValue();
                                z3 = true;
                                break;
                            }
                        }
                        if (!z3) {
                        }
                    }
                    iterable = null;
                    break;
                }
            }
            iterable = nm.o.f18313e;
            if (iterable != null) {
                switch (((w8.i) i0Var).f24864b) {
                    case 0:
                        zn.a.m(cVar);
                        break;
                    case 1:
                        zn.a.m(cVar);
                        break;
                    case 2:
                        zn.a.m(cVar);
                        break;
                    case 3:
                        zn.a.m(cVar);
                        break;
                    case 4:
                        zn.a.m(cVar);
                        break;
                    case 5:
                        zn.a.m(cVar);
                        break;
                    case 6:
                        zn.a.m(cVar);
                        break;
                    default:
                        zn.a.m(cVar);
                        break;
                }
                Iterator it2 = iterable.iterator();
                while (it2.hasNext()) {
                    ((vi.a) it2.next()).getClass();
                    try {
                        cVar.h("ALTER TABLE item RENAME COLUMN custom_color TO options");
                    } catch (SQLiteException e3) {
                        Log.e("AppsEdge.DataModule", e3.toString());
                    }
                }
                j0 j0VarH = i0Var.h(cVar);
                if (!j0VarH.f10226c) {
                    throw new IllegalStateException("Migration didn't properly handle: " + j0VarH.f10225b);
                }
                i(cVar);
            } else {
                z2 = false;
            }
        } else {
            z2 = false;
        }
        if (z2) {
            return;
        }
        k kVar2 = this.f10243b;
        if (kVar2 == null || kVar2.a(i6, i10)) {
            throw new IllegalStateException(android.support.v4.media.e.n("A migration from ", i6, " to ", i10, " was required but not found. Please provide the necessary Migration path via RoomDatabase.Builder.addMigration(Migration ...) or allow for destructive migrations via one of the RoomDatabase.Builder.fallbackToDestructiveMigration* methods."));
        }
        w8.i iVar = (w8.i) i0Var;
        int i13 = iVar.f24864b;
        d0 d0Var = iVar.f24865c;
        switch (i13) {
            case 0:
                cVar.h("DROP TABLE IF EXISTS `icon`");
                cVar.h("DROP TABLE IF EXISTS `denylist`");
                IconDB_Impl iconDB_Impl = (IconDB_Impl) d0Var;
                List list = iconDB_Impl.f10176g;
                if (list != null) {
                    int size = list.size();
                    while (i11 < size) {
                        ((c0) iconDB_Impl.f10176g.get(i11)).getClass();
                        i11++;
                    }
                }
                break;
            case 1:
                cVar.h("DROP TABLE IF EXISTS `home`");
                cVar.h("DROP TABLE IF EXISTS `apps`");
                cVar.h("DROP TABLE IF EXISTS `frontHome`");
                PostPositionDB_Impl postPositionDB_Impl = (PostPositionDB_Impl) d0Var;
                List list2 = postPositionDB_Impl.f10176g;
                if (list2 != null) {
                    int size2 = list2.size();
                    while (i11 < size2) {
                        ((c0) postPositionDB_Impl.f10176g.get(i11)).getClass();
                        i11++;
                    }
                }
                break;
            case 2:
                cVar.h("DROP TABLE IF EXISTS `item`");
                cVar.h("DROP TABLE IF EXISTS `item_group`");
                cVar.h("DROP TABLE IF EXISTS `item_style`");
                cVar.h("DROP TABLE IF EXISTS `item_group_style`");
                cVar.h("DROP TABLE IF EXISTS `multi_display_position`");
                SpaceDB_Impl spaceDB_Impl = (SpaceDB_Impl) d0Var;
                List list3 = spaceDB_Impl.f10176g;
                if (list3 != null) {
                    int size3 = list3.size();
                    while (i11 < size3) {
                        ((c0) spaceDB_Impl.f10176g.get(i11)).getClass();
                        i11++;
                    }
                }
                break;
            case 3:
                cVar.h("DROP TABLE IF EXISTS `space`");
                SpaceListDB_Impl spaceListDB_Impl = (SpaceListDB_Impl) d0Var;
                List list4 = spaceListDB_Impl.f10176g;
                if (list4 != null) {
                    int size4 = list4.size();
                    while (i11 < size4) {
                        ((c0) spaceListDB_Impl.f10176g.get(i11)).getClass();
                        i11++;
                    }
                }
                break;
            case 4:
                cVar.h("DROP TABLE IF EXISTS `suggestion`");
                cVar.h("DROP TABLE IF EXISTS `request_time`");
                SuggestionDatabase_Impl suggestionDatabase_Impl = (SuggestionDatabase_Impl) d0Var;
                List list5 = suggestionDatabase_Impl.f10176g;
                if (list5 != null) {
                    int size5 = list5.size();
                    while (i11 < size5) {
                        ((c0) suggestionDatabase_Impl.f10176g.get(i11)).getClass();
                        i11++;
                    }
                }
                break;
            case 5:
                cVar.h("DROP TABLE IF EXISTS `tasklock`");
                TaskLockDB_Impl taskLockDB_Impl = (TaskLockDB_Impl) d0Var;
                List list6 = taskLockDB_Impl.f10176g;
                if (list6 != null) {
                    int size6 = list6.size();
                    while (i11 < size6) {
                        ((c0) taskLockDB_Impl.f10176g.get(i11)).getClass();
                        i11++;
                    }
                }
                break;
            case 6:
                cVar.h("DROP TABLE IF EXISTS `item`");
                AppsEdgeDatabase_Impl appsEdgeDatabase_Impl = (AppsEdgeDatabase_Impl) d0Var;
                List list7 = appsEdgeDatabase_Impl.f10176g;
                if (list7 != null) {
                    int size7 = list7.size();
                    while (i11 < size7) {
                        ((c0) appsEdgeDatabase_Impl.f10176g.get(i11)).getClass();
                        i11++;
                    }
                }
                break;
            default:
                cVar.h("DROP TABLE IF EXISTS `apps`");
                MostUsedAppsDatabase_Impl mostUsedAppsDatabase_Impl = (MostUsedAppsDatabase_Impl) d0Var;
                List list8 = mostUsedAppsDatabase_Impl.f10176g;
                if (list8 != null) {
                    int size8 = list8.size();
                    while (i11 < size8) {
                        ((c0) mostUsedAppsDatabase_Impl.f10176g.get(i11)).getClass();
                        i11++;
                    }
                }
                break;
        }
        i0Var.a(cVar);
    }

    public final void i(l3.c cVar) {
        cVar.h("CREATE TABLE IF NOT EXISTS room_master_table (id INTEGER PRIMARY KEY,identity_hash TEXT)");
        String str = this.f10245d;
        gi.k.m(str, "hash");
        cVar.h("INSERT OR REPLACE INTO room_master_table (id,identity_hash) VALUES(42, '" + str + "')");
    }
}
