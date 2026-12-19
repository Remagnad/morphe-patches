package com.samsung.app.honeyspace.edge.settings;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.UriMatcher;
import android.database.Cursor;
import android.database.MatrixCursor;
import android.icu.text.SimpleDateFormat;
import android.net.Uri;
import com.honeyspace.common.constants.ParserConstants;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingId;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingUtils;
import hi.a;
import hk.d;
import hk.j;
import hk.t;
import java.util.Date;
import k9.c;

/* JADX INFO: loaded from: classes2.dex */
public class EdgeSettingProvider extends ContentProvider {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Uri f8066e = Uri.parse("content://com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider/handler_area");

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final Uri f8067h = Uri.parse("content://com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider/handler_pos");

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final Uri f8068i = Uri.parse("content://com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider/handler_size");

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final Uri f8069j = Uri.parse("content://com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider/handler_transparency");

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final Uri f8070k = Uri.parse("content://com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider/handler_long_press");

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final Uri f8071l = Uri.parse("content://com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider/handler_vibration");

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final Uri f8072m = Uri.parse("content://com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider/handler_recently_used_color");

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final Uri f8073n = Uri.parse("content://com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider/handler_color");

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final Uri f8074o = Uri.parse("content://com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider/handler_color_index");

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final Uri f8075p = Uri.parse("content://com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider/handler_default_size_index");

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final Uri f8076q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final Uri f8077r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final Uri f8078s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final UriMatcher f8079t;

    static {
        Uri.parse("content://com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider/handler_custom_color_key");
        f8076q = Uri.parse("content://com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider/handler_width_key");
        f8077r = Uri.parse("content://com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider/edge_first_use_key");
        f8078s = Uri.parse("content://com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider/edge_show_screen_key");
        UriMatcher uriMatcher = new UriMatcher(-1);
        f8079t = uriMatcher;
        uriMatcher.addURI("com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider", "handler_area", 1);
        uriMatcher.addURI("com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider", "handler_pos", 2);
        uriMatcher.addURI("com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider", "handler_size", 3);
        uriMatcher.addURI("com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider", "handler_transparency", 4);
        uriMatcher.addURI("com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider", "handler_long_press", 5);
        uriMatcher.addURI("com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider", "handler_vibration", 6);
        uriMatcher.addURI("com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider", "handler_recently_used_color", 7);
        uriMatcher.addURI("com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider", "handler_color", 8);
        uriMatcher.addURI("com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider", "handler_color_index", 9);
        uriMatcher.addURI("com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider", "handler_default_size_index", 10);
        uriMatcher.addURI("com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider", "handler_custom_color_key", 11);
        uriMatcher.addURI("com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider", "handler_width_key", 12);
        uriMatcher.addURI("com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider", "edge_first_use_key", 13);
        uriMatcher.addURI("com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider", "edge_show_screen_key", 14);
    }

    @Override // android.content.ContentProvider
    public final int delete(Uri uri, String str, String[] strArr) {
        return 0;
    }

    @Override // android.content.ContentProvider
    public final String getType(Uri uri) {
        return null;
    }

    @Override // android.content.ContentProvider
    public final Uri insert(Uri uri, ContentValues contentValues) {
        int iMatch = f8079t.match(uri);
        if (iMatch == 12) {
            Object obj = contentValues.get("handler_width_key");
            if (!(obj instanceof Integer)) {
                return null;
            }
            c.M0(getContext(), ((Integer) obj).intValue());
            return null;
        }
        if (iMatch == 14) {
            Object obj2 = contentValues.get("edge_show_screen_key");
            if (!(obj2 instanceof Integer)) {
                return null;
            }
            d.a().c(getContext().getContentResolver(), 2, "edge_show_screen", ((Integer) obj2).intValue());
            return null;
        }
        switch (iMatch) {
            case 1:
                Object obj3 = contentValues.get("handler_area");
                if (obj3 instanceof Integer) {
                    d.a().c(getContext().getContentResolver(), 2, "active_edge_area", ((Integer) obj3).intValue());
                }
                break;
            case 2:
                Object obj4 = contentValues.get("handler_pos");
                if (obj4 instanceof Float) {
                    c.I0(getContext(), ((Float) obj4).floatValue());
                    c.P0(getContext());
                }
                break;
            case 3:
                Object obj5 = contentValues.get("handler_size");
                if (obj5 instanceof Float) {
                    c.J0(getContext(), ((Float) obj5).floatValue());
                }
                break;
            case 4:
                Object obj6 = contentValues.get("handler_transparency");
                if (obj6 instanceof Integer) {
                    Context context = getContext();
                    Integer num = (Integer) obj6;
                    int iIntValue = num.intValue();
                    String callingPackage = getCallingPackage();
                    SharedPreferences.Editor editorQ = a.Q(context);
                    editorQ.putString("handler_transparency", "\n\nHandler transparency - " + new SimpleDateFormat("MM-dd HH:mm:ss.SSS").format(new Date()) + "\nfrom " + c.O(context) + " to " + iIntValue + " by " + callingPackage + ParserConstants.NEW_LINE);
                    editorQ.apply();
                    c.K0(getContext(), num.intValue());
                }
                break;
            case 5:
                Object obj7 = contentValues.get("handler_long_press");
                if (obj7 instanceof Boolean) {
                    c.H0(getContext(), ((Boolean) obj7).booleanValue());
                }
                break;
            case 6:
                Object obj8 = contentValues.get("handler_vibration");
                if (obj8 instanceof Boolean) {
                    Boolean bool = (Boolean) obj8;
                    SALoggingUtils.sendEventLog(getContext(), SALoggingId.EdgeHandleSettings.SCREEN_ID, SALoggingId.EdgeHandleSettings.VIBRATION, bool.booleanValue() ? "1" : "0");
                    c.L0(getContext(), bool.booleanValue());
                }
                break;
            case 7:
                Object obj9 = contentValues.get("handler_recently_used_color");
                if (obj9 instanceof Integer) {
                    t.f(getContext(), ((Integer) obj9).intValue());
                }
                break;
            case 8:
                Object obj10 = contentValues.get("handler_color");
                Object obj11 = contentValues.get("handler_color_index");
                if ((obj10 instanceof Integer) && (obj11 instanceof Integer)) {
                    t.e(getContext(), ((Integer) obj11).intValue(), ((Integer) obj10).intValue());
                    break;
                }
                break;
        }
        return null;
    }

    @Override // android.content.ContentProvider
    public final boolean onCreate() {
        return false;
    }

    @Override // android.content.ContentProvider
    public final Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        int[] iArr;
        switch (f8079t.match(uri)) {
            case 2:
                MatrixCursor matrixCursor = new MatrixCursor(new String[]{"handler_pos"});
                matrixCursor.addRow(new Float[]{Float.valueOf(c.L(getContext()))});
                return matrixCursor;
            case 3:
                MatrixCursor matrixCursor2 = new MatrixCursor(new String[]{"handler_size"});
                matrixCursor2.addRow(new Float[]{Float.valueOf(c.M(getContext()))});
                return matrixCursor2;
            case 4:
                MatrixCursor matrixCursor3 = new MatrixCursor(new String[]{"handler_transparency"});
                matrixCursor3.addRow(new Integer[]{Integer.valueOf(c.O(getContext()))});
                return matrixCursor3;
            case 5:
                MatrixCursor matrixCursor4 = new MatrixCursor(new String[]{"handler_long_press"});
                matrixCursor4.addRow(new Integer[]{Integer.valueOf(c.o0(getContext()) ? 1 : 0)});
                return matrixCursor4;
            case 6:
                MatrixCursor matrixCursor5 = new MatrixCursor(new String[]{"handler_vibration"});
                matrixCursor5.addRow(new Integer[]{Integer.valueOf(c.p0(getContext()) ? 1 : 0)});
                return matrixCursor5;
            case 7:
                MatrixCursor matrixCursor6 = new MatrixCursor(new String[]{"handler_recently_used_color"});
                String string = t.c(getContext()).getString("edge_handler_recently_used_color", null);
                if (string == null || string.isEmpty()) {
                    iArr = new int[0];
                } else {
                    String[] strArrSplit = string.split(";");
                    iArr = new int[strArrSplit.length];
                    for (int i6 = 0; i6 < strArrSplit.length; i6++) {
                        iArr[i6] = Integer.parseInt(strArrSplit[i6]);
                    }
                }
                for (int i10 : iArr) {
                    matrixCursor6.addRow(new Integer[]{Integer.valueOf(i10)});
                }
                return matrixCursor6;
            case 8:
                MatrixCursor matrixCursor7 = new MatrixCursor(new String[]{"handler_color"});
                matrixCursor7.addRow(new Integer[]{Integer.valueOf(t.a(getContext()))});
                return matrixCursor7;
            case 9:
                MatrixCursor matrixCursor8 = new MatrixCursor(new String[]{"handler_color_index"});
                matrixCursor8.addRow(new Integer[]{Integer.valueOf(t.c(getContext()).getInt("edge_handler_color_index", 12))});
                return matrixCursor8;
            case 10:
                MatrixCursor matrixCursor9 = new MatrixCursor(new String[]{"handler_default_size_index"});
                if (strArr2 == null || strArr2.length <= 0) {
                    return matrixCursor9;
                }
                String str3 = strArr2[0];
                str3.getClass();
                switch (str3) {
                    case "smallest":
                        matrixCursor9.addRow(new Float[]{Float.valueOf(c.N(getContext()))});
                        return matrixCursor9;
                    case "largest":
                        matrixCursor9.addRow(new Float[]{Float.valueOf(c.K(getContext()))});
                        return matrixCursor9;
                    case "default":
                        matrixCursor9.addRow(new Float[]{Float.valueOf(c.I(getContext()))});
                        return matrixCursor9;
                    default:
                        return matrixCursor9;
                }
            case 11:
                MatrixCursor matrixCursor10 = new MatrixCursor(new String[]{"handler_custom_color_key"});
                matrixCursor10.addRow(new Integer[]{Integer.valueOf(t.b(getContext()))});
                return matrixCursor10;
            case 12:
                MatrixCursor matrixCursor11 = new MatrixCursor(new String[]{"handler_width_key"});
                matrixCursor11.addRow(new Integer[]{Integer.valueOf(c.P(getContext()))});
                return matrixCursor11;
            case 13:
                MatrixCursor matrixCursor12 = new MatrixCursor(new String[]{"edge_first_use_key"});
                matrixCursor12.addRow(new Integer[]{Integer.valueOf(j.h(getContext()) ? 1 : 0)});
                return matrixCursor12;
            case 14:
                MatrixCursor matrixCursor13 = new MatrixCursor(new String[]{"edge_show_screen_key"});
                matrixCursor13.addRow(new Integer[]{Integer.valueOf(c.G(getContext()))});
                return matrixCursor13;
            default:
                return null;
        }
    }

    @Override // android.content.ContentProvider
    public final int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        return 0;
    }
}
