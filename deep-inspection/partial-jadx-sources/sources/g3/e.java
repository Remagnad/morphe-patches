package g3;

import android.database.Cursor;
import com.android.systemui.flags.FlagManager;
import com.honeyspace.common.log.SALogging;
import gi.k;
import java.util.AbstractSet;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import nm.j;
import nm.m;
import nm.p;
import om.f;
import om.i;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f11577a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Map f11578b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Set f11579c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Set f11580d;

    public e(String str, Map map, AbstractSet abstractSet, AbstractSet abstractSet2) {
        this.f11577a = str;
        this.f11578b = map;
        this.f11579c = abstractSet;
        this.f11580d = abstractSet2;
    }

    public static final e a(l3.c cVar, String str) {
        Map map;
        List listA1;
        i iVar;
        int i6;
        String str2;
        int i10;
        Throwable th2;
        d dVar;
        l3.c cVar2 = cVar;
        StringBuilder sb2 = new StringBuilder("PRAGMA table_info(`");
        sb2.append(str);
        String str3 = "`)";
        sb2.append("`)");
        Cursor cursorN = cVar2.N(sb2.toString());
        try {
            int columnCount = cursorN.getColumnCount();
            String str4 = FlagManager.EXTRA_NAME;
            if (columnCount <= 0) {
                map = p.f18314e;
                k9.c.l(cursorN, null);
            } else {
                int columnIndex = cursorN.getColumnIndex(FlagManager.EXTRA_NAME);
                int columnIndex2 = cursorN.getColumnIndex(SALogging.Constants.Detail.KEY_TYPE);
                int columnIndex3 = cursorN.getColumnIndex("notnull");
                int columnIndex4 = cursorN.getColumnIndex("pk");
                int columnIndex5 = cursorN.getColumnIndex("dflt_value");
                f fVar = new f();
                while (cursorN.moveToNext()) {
                    String string = cursorN.getString(columnIndex);
                    String string2 = cursorN.getString(columnIndex2);
                    boolean z2 = cursorN.getInt(columnIndex3) != 0;
                    int i11 = cursorN.getInt(columnIndex4);
                    String string3 = cursorN.getString(columnIndex5);
                    k.l(string, FlagManager.EXTRA_NAME);
                    k.l(string2, SALogging.Constants.Detail.KEY_TYPE);
                    fVar.put(string, new a(string, string2, z2, i11, string3, 2));
                    columnIndex = columnIndex;
                }
                fVar.b();
                fVar.f19537r = true;
                k9.c.l(cursorN, null);
                map = fVar;
            }
            Cursor cursorN2 = cVar2.N("PRAGMA foreign_key_list(`" + str + "`)");
            try {
                int columnIndex6 = cursorN2.getColumnIndex("id");
                int columnIndex7 = cursorN2.getColumnIndex("seq");
                int columnIndex8 = cursorN2.getColumnIndex("table");
                int columnIndex9 = cursorN2.getColumnIndex("on_delete");
                int columnIndex10 = cursorN2.getColumnIndex("on_update");
                int columnIndex11 = cursorN2.getColumnIndex("id");
                int columnIndex12 = cursorN2.getColumnIndex("seq");
                int columnIndex13 = cursorN2.getColumnIndex("from");
                int columnIndex14 = cursorN2.getColumnIndex("to");
                om.b bVar = new om.b();
                while (cursorN2.moveToNext()) {
                    String str5 = str4;
                    int i12 = cursorN2.getInt(columnIndex11);
                    int i13 = columnIndex11;
                    int i14 = cursorN2.getInt(columnIndex12);
                    int i15 = columnIndex12;
                    String string4 = cursorN2.getString(columnIndex13);
                    int i16 = columnIndex13;
                    k.l(string4, "cursor.getString(fromColumnIndex)");
                    String string5 = cursorN2.getString(columnIndex14);
                    k.l(string5, "cursor.getString(toColumnIndex)");
                    bVar.add(new c(string4, i12, i14, string5));
                    map = map;
                    str4 = str5;
                    columnIndex11 = i13;
                    columnIndex12 = i15;
                    columnIndex13 = i16;
                    columnIndex14 = columnIndex14;
                }
                Map map2 = map;
                String str6 = str4;
                om.b bVarG = uh.a.g(bVar);
                if (bVarG.f19516i <= 1) {
                    listA1 = m.W0(bVarG);
                } else {
                    Object[] array = bVarG.toArray(new Comparable[0]);
                    Comparable[] comparableArr = (Comparable[]) array;
                    if (comparableArr.length > 1) {
                        Arrays.sort(comparableArr);
                    }
                    listA1 = j.a1(array);
                }
                cursorN2.moveToPosition(-1);
                i iVar2 = new i();
                while (cursorN2.moveToNext()) {
                    if (cursorN2.getInt(columnIndex7) == 0) {
                        int i17 = cursorN2.getInt(columnIndex6);
                        ArrayList arrayList = new ArrayList();
                        ArrayList arrayList2 = new ArrayList();
                        ArrayList<c> arrayList3 = new ArrayList();
                        for (Object obj : listA1) {
                            List list = listA1;
                            if (((c) obj).f11569e == i17) {
                                arrayList3.add(obj);
                            }
                            listA1 = list;
                        }
                        List list2 = listA1;
                        for (c cVar3 : arrayList3) {
                            arrayList.add(cVar3.f11571i);
                            arrayList2.add(cVar3.f11572j);
                        }
                        String string6 = cursorN2.getString(columnIndex8);
                        k.l(string6, "cursor.getString(tableColumnIndex)");
                        String string7 = cursorN2.getString(columnIndex9);
                        k.l(string7, "cursor.getString(onDeleteColumnIndex)");
                        String string8 = cursorN2.getString(columnIndex10);
                        k.l(string8, "cursor.getString(onUpdateColumnIndex)");
                        iVar2.add(new b(string6, string7, string8, arrayList, arrayList2));
                        columnIndex6 = columnIndex6;
                        listA1 = list2;
                    }
                }
                tm.a.c(iVar2);
                k9.c.l(cursorN2, null);
                Cursor cursorN3 = cVar2.N("PRAGMA index_list(`" + str + "`)");
                String str7 = str6;
                try {
                    int columnIndex15 = cursorN3.getColumnIndex(str7);
                    int columnIndex16 = cursorN3.getColumnIndex("origin");
                    int columnIndex17 = cursorN3.getColumnIndex("unique");
                    if (columnIndex15 == -1 || columnIndex16 == -1 || columnIndex17 == -1) {
                        k9.c.l(cursorN3, null);
                        iVar = null;
                    } else {
                        i iVar3 = new i();
                        while (cursorN3.moveToNext()) {
                            if (k.d("c", cursorN3.getString(columnIndex16))) {
                                String string9 = cursorN3.getString(columnIndex15);
                                boolean z3 = cursorN3.getInt(columnIndex17) == 1;
                                k.l(string9, str7);
                                Cursor cursorN4 = cVar2.N("PRAGMA index_xinfo(`" + string9 + str3);
                                try {
                                    int columnIndex18 = cursorN4.getColumnIndex("seqno");
                                    int columnIndex19 = cursorN4.getColumnIndex("cid");
                                    int columnIndex20 = cursorN4.getColumnIndex(str7);
                                    int columnIndex21 = cursorN4.getColumnIndex("desc");
                                    String str8 = str7;
                                    if (columnIndex18 == -1 || columnIndex19 == -1 || columnIndex20 == -1 || columnIndex21 == -1) {
                                        i6 = columnIndex16;
                                        str2 = str3;
                                        i10 = columnIndex17;
                                        th2 = null;
                                        k9.c.l(cursorN4, null);
                                        dVar = null;
                                    } else {
                                        TreeMap treeMap = new TreeMap();
                                        TreeMap treeMap2 = new TreeMap();
                                        while (cursorN4.moveToNext()) {
                                            if (cursorN4.getInt(columnIndex19) >= 0) {
                                                int i18 = cursorN4.getInt(columnIndex18);
                                                int i19 = columnIndex16;
                                                String string10 = cursorN4.getString(columnIndex20);
                                                int i20 = columnIndex21;
                                                String str9 = cursorN4.getInt(columnIndex21) > 0 ? "DESC" : "ASC";
                                                String str10 = str3;
                                                Integer numValueOf = Integer.valueOf(i18);
                                                k.l(string10, "columnName");
                                                treeMap.put(numValueOf, string10);
                                                treeMap2.put(Integer.valueOf(i18), str9);
                                                columnIndex16 = i19;
                                                str3 = str10;
                                                columnIndex21 = i20;
                                                columnIndex17 = columnIndex17;
                                            }
                                        }
                                        i6 = columnIndex16;
                                        str2 = str3;
                                        i10 = columnIndex17;
                                        Collection collectionValues = treeMap.values();
                                        k.l(collectionValues, "columnsMap.values");
                                        List listW0 = m.W0(collectionValues);
                                        Collection collectionValues2 = treeMap2.values();
                                        k.l(collectionValues2, "ordersMap.values");
                                        dVar = new d(string9, z3, listW0, m.W0(collectionValues2));
                                        k9.c.l(cursorN4, null);
                                        th2 = null;
                                    }
                                    if (dVar == null) {
                                        k9.c.l(cursorN3, th2);
                                        iVar = null;
                                    } else {
                                        iVar3.add(dVar);
                                        cVar2 = cVar;
                                        str7 = str8;
                                        columnIndex15 = columnIndex15;
                                        columnIndex16 = i6;
                                        str3 = str2;
                                        columnIndex17 = i10;
                                    }
                                } catch (Throwable th3) {
                                    try {
                                        throw th3;
                                    } catch (Throwable th4) {
                                        k9.c.l(cursorN4, th3);
                                        throw th4;
                                    }
                                }
                            }
                        }
                        tm.a.c(iVar3);
                        k9.c.l(cursorN3, null);
                        iVar = iVar3;
                    }
                    return new e(str, map2, iVar2, iVar);
                } catch (Throwable th5) {
                    try {
                        throw th5;
                    } catch (Throwable th6) {
                        k9.c.l(cursorN3, th5);
                        throw th6;
                    }
                }
            } catch (Throwable th7) {
                try {
                    throw th7;
                } catch (Throwable th8) {
                    k9.c.l(cursorN2, th7);
                    throw th8;
                }
            }
        } catch (Throwable th9) {
            try {
                throw th9;
            } catch (Throwable th10) {
                k9.c.l(cursorN, th9);
                throw th10;
            }
        }
    }

    public final boolean equals(Object obj) {
        Set set;
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof e)) {
            return false;
        }
        e eVar = (e) obj;
        if (!k.d(this.f11577a, eVar.f11577a) || !k.d(this.f11578b, eVar.f11578b) || !k.d(this.f11579c, eVar.f11579c)) {
            return false;
        }
        Set set2 = this.f11580d;
        if (set2 == null || (set = eVar.f11580d) == null) {
            return true;
        }
        return k.d(set2, set);
    }

    public final int hashCode() {
        return this.f11579c.hashCode() + ((this.f11578b.hashCode() + (this.f11577a.hashCode() * 31)) * 31);
    }

    public final String toString() {
        return "TableInfo{name='" + this.f11577a + "', columns=" + this.f11578b + ", foreignKeys=" + this.f11579c + ", indices=" + this.f11580d + '}';
    }
}
