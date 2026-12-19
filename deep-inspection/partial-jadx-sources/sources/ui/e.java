package ui;

import android.database.Cursor;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.ui.common.data.SharedDataConstants;
import f3.d0;
import f3.l0;
import java.util.ArrayList;
import java.util.concurrent.Callable;
import xn.s;

/* JADX INFO: loaded from: classes2.dex */
public final class e implements Callable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24110a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ l0 f24111b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ h f24112c;

    public /* synthetic */ e(h hVar, l0 l0Var, int i6) {
        this.f24110a = i6;
        this.f24112c = hVar;
        this.f24111b = l0Var;
    }

    public final ArrayList a() {
        int i6 = this.f24110a;
        l0 l0Var = this.f24111b;
        h hVar = this.f24112c;
        switch (i6) {
            case 0:
                Cursor cursorT = zn.a.T(hVar.f24117a, l0Var);
                try {
                    int iU = s.u(cursorT, "id");
                    int iU2 = s.u(cursorT, "container_id");
                    int iU3 = s.u(cursorT, SALogging.Constants.Detail.KEY_TYPE);
                    int iU4 = s.u(cursorT, SALoggingUtils.SA_POSITION);
                    int iU5 = s.u(cursorT, "component_name");
                    int iU6 = s.u(cursorT, "user_id");
                    int iU7 = s.u(cursorT, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
                    int iU8 = s.u(cursorT, "color_index");
                    int iU9 = s.u(cursorT, ParserConstants.ATTR_OPTIONS);
                    int iU10 = s.u(cursorT, "intent");
                    ArrayList arrayList = new ArrayList(cursorT.getCount());
                    while (cursorT.moveToNext()) {
                        arrayList.add(new i(cursorT.getInt(iU), cursorT.getInt(iU2), cursorT.getInt(iU3), cursorT.getInt(iU4), cursorT.isNull(iU5) ? null : cursorT.getString(iU5), cursorT.getInt(iU6), cursorT.isNull(iU7) ? null : cursorT.getString(iU7), cursorT.getInt(iU8), cursorT.getInt(iU9), cursorT.isNull(iU10) ? null : cursorT.getString(iU10)));
                        break;
                    }
                    return arrayList;
                } finally {
                    cursorT.close();
                }
            case 1:
                Cursor cursorT2 = zn.a.T(hVar.f24117a, l0Var);
                try {
                    int iU11 = s.u(cursorT2, "id");
                    int iU12 = s.u(cursorT2, "container_id");
                    int iU13 = s.u(cursorT2, SALogging.Constants.Detail.KEY_TYPE);
                    int iU14 = s.u(cursorT2, SALoggingUtils.SA_POSITION);
                    int iU15 = s.u(cursorT2, "component_name");
                    int iU16 = s.u(cursorT2, "user_id");
                    int iU17 = s.u(cursorT2, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
                    int iU18 = s.u(cursorT2, "color_index");
                    int iU19 = s.u(cursorT2, ParserConstants.ATTR_OPTIONS);
                    int iU20 = s.u(cursorT2, "intent");
                    ArrayList arrayList2 = new ArrayList(cursorT2.getCount());
                    while (cursorT2.moveToNext()) {
                        arrayList2.add(new i(cursorT2.getInt(iU11), cursorT2.getInt(iU12), cursorT2.getInt(iU13), cursorT2.getInt(iU14), cursorT2.isNull(iU15) ? null : cursorT2.getString(iU15), cursorT2.getInt(iU16), cursorT2.isNull(iU17) ? null : cursorT2.getString(iU17), cursorT2.getInt(iU18), cursorT2.getInt(iU19), cursorT2.isNull(iU20) ? null : cursorT2.getString(iU20)));
                        break;
                    }
                    return arrayList2;
                } finally {
                    cursorT2.close();
                    l0Var.Z();
                }
            case 2:
                Cursor cursorT3 = zn.a.T(hVar.f24117a, l0Var);
                try {
                    int iU21 = s.u(cursorT3, "id");
                    int iU22 = s.u(cursorT3, "container_id");
                    int iU23 = s.u(cursorT3, SALogging.Constants.Detail.KEY_TYPE);
                    int iU24 = s.u(cursorT3, SALoggingUtils.SA_POSITION);
                    int iU25 = s.u(cursorT3, "component_name");
                    int iU26 = s.u(cursorT3, "user_id");
                    int iU27 = s.u(cursorT3, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
                    int iU28 = s.u(cursorT3, "color_index");
                    int iU29 = s.u(cursorT3, ParserConstants.ATTR_OPTIONS);
                    int iU30 = s.u(cursorT3, "intent");
                    ArrayList arrayList3 = new ArrayList(cursorT3.getCount());
                    while (cursorT3.moveToNext()) {
                        arrayList3.add(new i(cursorT3.getInt(iU21), cursorT3.getInt(iU22), cursorT3.getInt(iU23), cursorT3.getInt(iU24), cursorT3.isNull(iU25) ? null : cursorT3.getString(iU25), cursorT3.getInt(iU26), cursorT3.isNull(iU27) ? null : cursorT3.getString(iU27), cursorT3.getInt(iU28), cursorT3.getInt(iU29), cursorT3.isNull(iU30) ? null : cursorT3.getString(iU30)));
                        break;
                    }
                    return arrayList3;
                } finally {
                    cursorT3.close();
                    l0Var.Z();
                }
            case 3:
                Cursor cursorT4 = zn.a.T(hVar.f24117a, l0Var);
                try {
                    int iU31 = s.u(cursorT4, "id");
                    int iU32 = s.u(cursorT4, "container_id");
                    int iU33 = s.u(cursorT4, SALogging.Constants.Detail.KEY_TYPE);
                    int iU34 = s.u(cursorT4, SALoggingUtils.SA_POSITION);
                    int iU35 = s.u(cursorT4, "component_name");
                    int iU36 = s.u(cursorT4, "user_id");
                    int iU37 = s.u(cursorT4, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
                    int iU38 = s.u(cursorT4, "color_index");
                    int iU39 = s.u(cursorT4, ParserConstants.ATTR_OPTIONS);
                    int iU40 = s.u(cursorT4, "intent");
                    ArrayList arrayList4 = new ArrayList(cursorT4.getCount());
                    while (cursorT4.moveToNext()) {
                        arrayList4.add(new i(cursorT4.getInt(iU31), cursorT4.getInt(iU32), cursorT4.getInt(iU33), cursorT4.getInt(iU34), cursorT4.isNull(iU35) ? null : cursorT4.getString(iU35), cursorT4.getInt(iU36), cursorT4.isNull(iU37) ? null : cursorT4.getString(iU37), cursorT4.getInt(iU38), cursorT4.getInt(iU39), cursorT4.isNull(iU40) ? null : cursorT4.getString(iU40)));
                        break;
                    }
                    return arrayList4;
                } finally {
                    cursorT4.close();
                    l0Var.Z();
                }
            case 4:
            default:
                Cursor cursorT5 = zn.a.T(hVar.f24117a, l0Var);
                try {
                    int iU41 = s.u(cursorT5, "id");
                    int iU42 = s.u(cursorT5, "container_id");
                    int iU43 = s.u(cursorT5, SALogging.Constants.Detail.KEY_TYPE);
                    int iU44 = s.u(cursorT5, SALoggingUtils.SA_POSITION);
                    int iU45 = s.u(cursorT5, "component_name");
                    int iU46 = s.u(cursorT5, "user_id");
                    int iU47 = s.u(cursorT5, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
                    int iU48 = s.u(cursorT5, "color_index");
                    int iU49 = s.u(cursorT5, ParserConstants.ATTR_OPTIONS);
                    int iU50 = s.u(cursorT5, "intent");
                    ArrayList arrayList5 = new ArrayList(cursorT5.getCount());
                    while (cursorT5.moveToNext()) {
                        arrayList5.add(new i(cursorT5.getInt(iU41), cursorT5.getInt(iU42), cursorT5.getInt(iU43), cursorT5.getInt(iU44), cursorT5.isNull(iU45) ? null : cursorT5.getString(iU45), cursorT5.getInt(iU46), cursorT5.isNull(iU47) ? null : cursorT5.getString(iU47), cursorT5.getInt(iU48), cursorT5.getInt(iU49), cursorT5.isNull(iU50) ? null : cursorT5.getString(iU50)));
                        break;
                    }
                    return arrayList5;
                } finally {
                    cursorT5.close();
                    l0Var.Z();
                }
            case 5:
                Cursor cursorT6 = zn.a.T(hVar.f24117a, l0Var);
                try {
                    int iU51 = s.u(cursorT6, "id");
                    int iU52 = s.u(cursorT6, "container_id");
                    int iU53 = s.u(cursorT6, SALogging.Constants.Detail.KEY_TYPE);
                    int iU54 = s.u(cursorT6, SALoggingUtils.SA_POSITION);
                    int iU55 = s.u(cursorT6, "component_name");
                    int iU56 = s.u(cursorT6, "user_id");
                    int iU57 = s.u(cursorT6, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
                    int iU58 = s.u(cursorT6, "color_index");
                    int iU59 = s.u(cursorT6, ParserConstants.ATTR_OPTIONS);
                    int iU60 = s.u(cursorT6, "intent");
                    ArrayList arrayList6 = new ArrayList(cursorT6.getCount());
                    while (cursorT6.moveToNext()) {
                        arrayList6.add(new i(cursorT6.getInt(iU51), cursorT6.getInt(iU52), cursorT6.getInt(iU53), cursorT6.getInt(iU54), cursorT6.isNull(iU55) ? null : cursorT6.getString(iU55), cursorT6.getInt(iU56), cursorT6.isNull(iU57) ? null : cursorT6.getString(iU57), cursorT6.getInt(iU58), cursorT6.getInt(iU59), cursorT6.isNull(iU60) ? null : cursorT6.getString(iU60)));
                        break;
                    }
                    return arrayList6;
                } finally {
                    cursorT6.close();
                    l0Var.Z();
                }
            case 6:
                Cursor cursorT7 = zn.a.T(hVar.f24117a, l0Var);
                try {
                    int iU61 = s.u(cursorT7, "id");
                    int iU62 = s.u(cursorT7, "container_id");
                    int iU63 = s.u(cursorT7, SALogging.Constants.Detail.KEY_TYPE);
                    int iU64 = s.u(cursorT7, SALoggingUtils.SA_POSITION);
                    int iU65 = s.u(cursorT7, "component_name");
                    int iU66 = s.u(cursorT7, "user_id");
                    int iU67 = s.u(cursorT7, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
                    int iU68 = s.u(cursorT7, "color_index");
                    int iU69 = s.u(cursorT7, ParserConstants.ATTR_OPTIONS);
                    int iU70 = s.u(cursorT7, "intent");
                    ArrayList arrayList7 = new ArrayList(cursorT7.getCount());
                    while (cursorT7.moveToNext()) {
                        arrayList7.add(new i(cursorT7.getInt(iU61), cursorT7.getInt(iU62), cursorT7.getInt(iU63), cursorT7.getInt(iU64), cursorT7.isNull(iU65) ? null : cursorT7.getString(iU65), cursorT7.getInt(iU66), cursorT7.isNull(iU67) ? null : cursorT7.getString(iU67), cursorT7.getInt(iU68), cursorT7.getInt(iU69), cursorT7.isNull(iU70) ? null : cursorT7.getString(iU70)));
                        break;
                    }
                    return arrayList7;
                } finally {
                    cursorT7.close();
                }
        }
    }

    public final i b() {
        int i6 = this.f24110a;
        i iVar = null;
        i iVar2 = null;
        i iVar3 = null;
        i iVar4 = null;
        i iVar5 = null;
        l0 l0Var = this.f24111b;
        h hVar = this.f24112c;
        switch (i6) {
            case 4:
                Cursor cursorT = zn.a.T(hVar.f24117a, l0Var);
                try {
                    int iU = s.u(cursorT, "id");
                    int iU2 = s.u(cursorT, "container_id");
                    int iU3 = s.u(cursorT, SALogging.Constants.Detail.KEY_TYPE);
                    int iU4 = s.u(cursorT, SALoggingUtils.SA_POSITION);
                    int iU5 = s.u(cursorT, "component_name");
                    int iU6 = s.u(cursorT, "user_id");
                    int iU7 = s.u(cursorT, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
                    int iU8 = s.u(cursorT, "color_index");
                    int iU9 = s.u(cursorT, ParserConstants.ATTR_OPTIONS);
                    int iU10 = s.u(cursorT, "intent");
                    if (cursorT.moveToFirst()) {
                        iVar5 = new i(cursorT.getInt(iU), cursorT.getInt(iU2), cursorT.getInt(iU3), cursorT.getInt(iU4), cursorT.isNull(iU5) ? null : cursorT.getString(iU5), cursorT.getInt(iU6), cursorT.isNull(iU7) ? null : cursorT.getString(iU7), cursorT.getInt(iU8), cursorT.getInt(iU9), cursorT.isNull(iU10) ? null : cursorT.getString(iU10));
                        break;
                    }
                    return iVar5;
                } finally {
                    cursorT.close();
                }
            case 8:
                Cursor cursorT2 = zn.a.T(hVar.f24117a, l0Var);
                try {
                    int iU11 = s.u(cursorT2, "id");
                    int iU12 = s.u(cursorT2, "container_id");
                    int iU13 = s.u(cursorT2, SALogging.Constants.Detail.KEY_TYPE);
                    int iU14 = s.u(cursorT2, SALoggingUtils.SA_POSITION);
                    int iU15 = s.u(cursorT2, "component_name");
                    int iU16 = s.u(cursorT2, "user_id");
                    int iU17 = s.u(cursorT2, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
                    int iU18 = s.u(cursorT2, "color_index");
                    int iU19 = s.u(cursorT2, ParserConstants.ATTR_OPTIONS);
                    int iU20 = s.u(cursorT2, "intent");
                    if (cursorT2.moveToFirst()) {
                        iVar4 = new i(cursorT2.getInt(iU11), cursorT2.getInt(iU12), cursorT2.getInt(iU13), cursorT2.getInt(iU14), cursorT2.isNull(iU15) ? null : cursorT2.getString(iU15), cursorT2.getInt(iU16), cursorT2.isNull(iU17) ? null : cursorT2.getString(iU17), cursorT2.getInt(iU18), cursorT2.getInt(iU19), cursorT2.isNull(iU20) ? null : cursorT2.getString(iU20));
                        break;
                    }
                    return iVar4;
                } finally {
                    cursorT2.close();
                    l0Var.Z();
                }
            case 10:
                Cursor cursorT3 = zn.a.T(hVar.f24117a, l0Var);
                try {
                    int iU21 = s.u(cursorT3, "id");
                    int iU22 = s.u(cursorT3, "container_id");
                    int iU23 = s.u(cursorT3, SALogging.Constants.Detail.KEY_TYPE);
                    int iU24 = s.u(cursorT3, SALoggingUtils.SA_POSITION);
                    int iU25 = s.u(cursorT3, "component_name");
                    int iU26 = s.u(cursorT3, "user_id");
                    int iU27 = s.u(cursorT3, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
                    int iU28 = s.u(cursorT3, "color_index");
                    int iU29 = s.u(cursorT3, ParserConstants.ATTR_OPTIONS);
                    int iU30 = s.u(cursorT3, "intent");
                    if (cursorT3.moveToFirst()) {
                        iVar3 = new i(cursorT3.getInt(iU21), cursorT3.getInt(iU22), cursorT3.getInt(iU23), cursorT3.getInt(iU24), cursorT3.isNull(iU25) ? null : cursorT3.getString(iU25), cursorT3.getInt(iU26), cursorT3.isNull(iU27) ? null : cursorT3.getString(iU27), cursorT3.getInt(iU28), cursorT3.getInt(iU29), cursorT3.isNull(iU30) ? null : cursorT3.getString(iU30));
                        break;
                    }
                    return iVar3;
                } finally {
                    cursorT3.close();
                    l0Var.Z();
                }
            case 11:
                Cursor cursorT4 = zn.a.T(hVar.f24117a, l0Var);
                try {
                    int iU31 = s.u(cursorT4, "id");
                    int iU32 = s.u(cursorT4, "container_id");
                    int iU33 = s.u(cursorT4, SALogging.Constants.Detail.KEY_TYPE);
                    int iU34 = s.u(cursorT4, SALoggingUtils.SA_POSITION);
                    int iU35 = s.u(cursorT4, "component_name");
                    int iU36 = s.u(cursorT4, "user_id");
                    int iU37 = s.u(cursorT4, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
                    int iU38 = s.u(cursorT4, "color_index");
                    int iU39 = s.u(cursorT4, ParserConstants.ATTR_OPTIONS);
                    int iU40 = s.u(cursorT4, "intent");
                    if (cursorT4.moveToFirst()) {
                        iVar2 = new i(cursorT4.getInt(iU31), cursorT4.getInt(iU32), cursorT4.getInt(iU33), cursorT4.getInt(iU34), cursorT4.isNull(iU35) ? null : cursorT4.getString(iU35), cursorT4.getInt(iU36), cursorT4.isNull(iU37) ? null : cursorT4.getString(iU37), cursorT4.getInt(iU38), cursorT4.getInt(iU39), cursorT4.isNull(iU40) ? null : cursorT4.getString(iU40));
                        break;
                    }
                    return iVar2;
                } finally {
                    cursorT4.close();
                    l0Var.Z();
                }
            default:
                Cursor cursorT5 = zn.a.T(hVar.f24117a, l0Var);
                try {
                    int iU41 = s.u(cursorT5, "id");
                    int iU42 = s.u(cursorT5, "container_id");
                    int iU43 = s.u(cursorT5, SALogging.Constants.Detail.KEY_TYPE);
                    int iU44 = s.u(cursorT5, SALoggingUtils.SA_POSITION);
                    int iU45 = s.u(cursorT5, "component_name");
                    int iU46 = s.u(cursorT5, "user_id");
                    int iU47 = s.u(cursorT5, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
                    int iU48 = s.u(cursorT5, "color_index");
                    int iU49 = s.u(cursorT5, ParserConstants.ATTR_OPTIONS);
                    int iU50 = s.u(cursorT5, "intent");
                    if (cursorT5.moveToFirst()) {
                        iVar = new i(cursorT5.getInt(iU41), cursorT5.getInt(iU42), cursorT5.getInt(iU43), cursorT5.getInt(iU44), cursorT5.isNull(iU45) ? null : cursorT5.getString(iU45), cursorT5.getInt(iU46), cursorT5.isNull(iU47) ? null : cursorT5.getString(iU47), cursorT5.getInt(iU48), cursorT5.getInt(iU49), cursorT5.isNull(iU50) ? null : cursorT5.getString(iU50));
                        break;
                    }
                    return iVar;
                } finally {
                    cursorT5.close();
                    l0Var.Z();
                }
        }
    }

    @Override // java.util.concurrent.Callable
    public final Object call() {
        Integer numValueOf;
        switch (this.f24110a) {
            case 0:
                return a();
            case 1:
                return a();
            case 2:
                return a();
            case 3:
                return a();
            case 4:
                return b();
            case 5:
                return a();
            case 6:
                return a();
            case 7:
                d0 d0Var = this.f24112c.f24117a;
                l0 l0Var = this.f24111b;
                Cursor cursorT = zn.a.T(d0Var, l0Var);
                try {
                    if (cursorT.moveToFirst() && !cursorT.isNull(0)) {
                        numValueOf = Integer.valueOf(cursorT.getInt(0));
                        break;
                    } else {
                        numValueOf = null;
                    }
                    return numValueOf;
                } finally {
                    cursorT.close();
                    l0Var.Z();
                }
            case 8:
                return b();
            case 9:
                return a();
            case 10:
                return b();
            case 11:
                return b();
            default:
                return b();
        }
    }

    public final void finalize() throws Throwable {
        int i6 = this.f24110a;
        l0 l0Var = this.f24111b;
        switch (i6) {
            case 0:
                l0Var.Z();
                break;
            case 4:
                l0Var.Z();
                break;
            case 6:
                l0Var.Z();
                break;
            default:
                super.finalize();
                break;
        }
    }
}
