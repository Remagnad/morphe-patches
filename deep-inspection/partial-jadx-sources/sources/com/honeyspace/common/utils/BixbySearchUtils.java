package com.honeyspace.common.utils;

import android.content.ComponentName;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.Process;
import android.os.UserHandle;
import android.util.Log;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.source.entity.ComponentKey;
import gi.k;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import k9.c;

/* JADX INFO: loaded from: classes.dex */
public final class BixbySearchUtils {
    private static final String GALAXY_FINDER_URI = "content://com.samsung.android.app.galaxyfinder.applications/search/";
    public static final BixbySearchUtils INSTANCE = new BixbySearchUtils();
    private static final String TAG = "HoneySpace.BixbySearchUtils";

    public static final class NotSupportFinderSearchException extends IllegalArgumentException {
        public NotSupportFinderSearchException() {
            super(HoneySpaceConstants.MSG_NOT_SUPPORT_FINDER_SEARCH);
        }
    }

    private BixbySearchUtils() {
    }

    private final ArrayList<String> query(Context context, String str) {
        Log.i(TAG, "bixby search request for query : " + str.length());
        Uri uri = Uri.parse(GALAXY_FINDER_URI + Uri.encode(str));
        k.l(uri, "parse(GALAXY_FINDER_URI + Uri.encode(keyword))");
        ArrayList<String> arrayList = new ArrayList<>();
        try {
            Cursor cursorQuery = context.getContentResolver().query(uri, null, null, null, null);
            if (cursorQuery != null) {
                try {
                    if (cursorQuery.getCount() > 0) {
                        int columnIndex = cursorQuery.getColumnIndex(ParserConstants.ATTR_PACKAGE_NAME);
                        while (cursorQuery.moveToNext()) {
                            arrayList.add(cursorQuery.getString(columnIndex));
                        }
                    }
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        c.l(cursorQuery, th2);
                        throw th3;
                    }
                }
            }
            Log.i(TAG, "search result returned by bixby : " + arrayList);
            c.l(cursorQuery, null);
            return arrayList;
        } catch (Exception unused) {
            throw new NotSupportFinderSearchException();
        }
    }

    public final List<ComponentKey> getSearchResult(Context context, String str) {
        k.m(context, "context");
        k.m(str, "word");
        CopyOnWriteArrayList copyOnWriteArrayList = new CopyOnWriteArrayList();
        try {
            ArrayList<String> arrayListQuery = query(context, str);
            if (arrayListQuery.isEmpty()) {
                return copyOnWriteArrayList;
            }
            for (String str2 : arrayListQuery) {
                ComponentName componentName = new ComponentName(str2, str2 + ".");
                UserHandle userHandleMyUserHandle = Process.myUserHandle();
                k.l(userHandleMyUserHandle, "myUserHandle()");
                copyOnWriteArrayList.add(new ComponentKey(componentName, userHandleMyUserHandle));
            }
        } catch (NotSupportFinderSearchException e3) {
            Log.w(TAG, "getSearchResult : " + e3);
        }
        return copyOnWriteArrayList;
    }
}
