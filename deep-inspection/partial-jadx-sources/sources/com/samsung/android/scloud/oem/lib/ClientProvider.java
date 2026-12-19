package com.samsung.android.scloud.oem.lib;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.res.XmlResourceParser;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.os.ParcelFileDescriptor;
import android.support.v4.media.e;
import android.text.TextUtils;
import ch.a;
import ch.b;
import ch.c;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.util.HashMap;
import java.util.Locale;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes2.dex */
public class ClientProvider extends ContentProvider {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final HashMap f7653h = new HashMap();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final Object f7654i = new Object();

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final HashMap f7655j = new HashMap();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Context f7656e;

    public static void a(Context context) {
        try {
            c.c("ClientProvider", "register");
            ApplicationInfo applicationInfo = context.getPackageManager().getApplicationInfo(context.getPackageName(), 128);
            if (applicationInfo == null) {
                c.c("ClientProvider", "failed to get ApplicationInfo with meta-data");
                throw new Exception("failed to get ApplicationInfo with meta-data");
            }
            Bundle bundle = applicationInfo.metaData;
            if (bundle == null) {
                c.c("ClientProvider", "<meta> tag is empty");
                throw new Exception("failed to get <meta> tag in Manifest.xml");
            }
            boolean zContainsKey = bundle.containsKey("backup_name");
            HashMap map = f7653h;
            int i6 = 3;
            int i10 = 2;
            if (zContainsKey && bundle.containsKey("backup_content_uri")) {
                XmlResourceParser xml = context.getResources().getXml(bundle.getInt("backup_name"));
                try {
                    c.a("ClientProvider", "register - xml1 : " + xml.getName());
                    xml.next();
                    c.a("ClientProvider", "register - xml2 : " + xml.getName());
                    xml.next();
                    c.a("ClientProvider", "register - xml3 : " + xml.getName());
                    if (xml.getName().equals("backup_items")) {
                        while (true) {
                            if (xml.next() == i6 && xml.getName().equals("backup_items")) {
                                break;
                            }
                            c.a("ClientProvider", "register - xml4 : " + xml.getName());
                            if (xml.getName().equals("backup_item") && xml.getEventType() == i10) {
                                String attributeValue = xml.getAttributeValue(null, "interface");
                                if (attributeValue == null) {
                                    try {
                                        ((a) ((b) map.get("ISCloudBNRClient"))).a(context, xml);
                                    } catch (Exception e3) {
                                        c.b("ClientProvider", "backup interfaceName is incorrect, " + attributeValue, e3);
                                    }
                                } else {
                                    ((a) ((b) map.get(attributeValue))).a(context, xml);
                                }
                            }
                            i6 = 3;
                            i10 = 2;
                        }
                    }
                } catch (IOException | XmlPullParserException e10) {
                    e10.printStackTrace();
                }
            }
            if (!bundle.containsKey("scloud_support_authority") && !bundle.containsKey("scloud_lib_provider_authority")) {
                return;
            }
            XmlResourceParser xmlResourceParserOpenXmlResourceParser = context.getResources().getAssets().openXmlResourceParser("res/xml/sync_item.xml");
            c.a("ClientProvider", "register - xml1 : " + xmlResourceParserOpenXmlResourceParser.getName());
            xmlResourceParserOpenXmlResourceParser.next();
            c.a("ClientProvider", "register - xml2 : " + xmlResourceParserOpenXmlResourceParser.getName());
            xmlResourceParserOpenXmlResourceParser.next();
            c.a("ClientProvider", "register - xml3 : " + xmlResourceParserOpenXmlResourceParser.getName());
            if (!xmlResourceParserOpenXmlResourceParser.getName().equals("sync_items")) {
                return;
            }
            while (true) {
                if (xmlResourceParserOpenXmlResourceParser.next() == 3 && xmlResourceParserOpenXmlResourceParser.getName().equals("sync_items")) {
                    return;
                }
                c.a("ClientProvider", "register - xml4 : " + xmlResourceParserOpenXmlResourceParser.getName());
                if (xmlResourceParserOpenXmlResourceParser.getName().equals("sync_item") && xmlResourceParserOpenXmlResourceParser.getEventType() == 2) {
                    String attributeValue2 = xmlResourceParserOpenXmlResourceParser.getAttributeValue(null, "interface");
                    c.a("ClientProvider", "register - interface : " + attributeValue2);
                    if (attributeValue2 == null) {
                        try {
                            ((a) ((b) map.get("IFileSyncClient"))).a(context, xmlResourceParserOpenXmlResourceParser);
                        } catch (Exception e11) {
                            c.b("ClientProvider", "sync interfaceName is incorrect, " + attributeValue2, e11);
                        }
                    } else {
                        ((a) ((b) map.get(attributeValue2))).a(context, xmlResourceParserOpenXmlResourceParser);
                    }
                }
            }
        } catch (Exception e12) {
            e12.printStackTrace();
        }
    }

    @Override // android.content.ContentProvider
    public final Bundle call(String str, String str2, Bundle bundle) {
        HashMap map;
        c.c("ClientProvider", "call: version: 2.4.0, method: " + str + ", arg: " + str2);
        try {
            synchronized (f7654i) {
                map = f7655j;
                if (map.get(str2) == null) {
                    a(this.f7656e);
                }
            }
            c.c("ClientProvider", "CLIENT_MAP " + map);
            return ((hh.a) map.get(str2)).c(this.f7656e, str, str2, bundle);
        } catch (Exception e3) {
            c.b("ClientProvider", "[content:" + str2 + "][" + str + "][STORAGE] Application Exception error", e3);
            Bundle bundle2 = new Bundle();
            bundle2.putSerializable("exception", e3);
            return bundle2;
        }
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
        return null;
    }

    @Override // android.content.ContentProvider
    public final boolean onCreate() {
        this.f7656e = getContext();
        HashMap map = f7653h;
        map.put("ISCloudBNRClient", new a(0));
        map.put("ISCloudQBNRClient", new a(1));
        map.put("IRecordClient", new a(2));
        map.put("IFileClient", new a(3));
        map.put("IRecordSyncClient", new a(4));
        map.put("IFileSyncClient", new a(5));
        map.put("IRecordDataClient", new a(6));
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:28:0x00c6  */
    @Override // android.content.ContentProvider
    public final ParcelFileDescriptor openFile(Uri uri, String str) {
        int i6;
        c.c("ClientProvider", "openFile: mode: " + str);
        Uri.Builder builderBuildUpon = uri.buildUpon();
        String path = uri.getPath();
        if (builderBuildUpon != null && builderBuildUpon.build().getQueryParameter("encode") != null && builderBuildUpon.build().getQueryParameter("encode").equals("path")) {
            path = builderBuildUpon.build().getEncodedPath();
        }
        c.a("ClientProvider", "openFile: uri: " + path);
        String[] strArrSplit = path.split("/");
        String str2 = strArrSplit[strArrSplit.length - 1];
        if (path.lastIndexOf("/") < 1) {
            path = this.f7656e.getFilesDir() + path;
        }
        File file = new File(path);
        if (str == null || !str.equals("restore")) {
            if (TextUtils.isEmpty(str2)) {
                throw new UnsupportedOperationException();
            }
        } else if (file.getParentFile() != null) {
            file.getParentFile().mkdirs();
        }
        StringBuilder sbT = e.t("openFile: real path: ", path, ", fileExist: ");
        sbT.append(file.exists());
        c.a("ClientProvider", sbT.toString());
        if (str != null) {
            try {
                if (str.equals("backup") || str.equals("sync")) {
                    i6 = 805306368;
                } else {
                    i6 = 939524096;
                }
            } catch (FileNotFoundException unused) {
                c.b("ClientProvider", "openFile: Unable to open file: " + path, null);
                return null;
            }
        } else {
            i6 = 939524096;
        }
        return ParcelFileDescriptor.open(new File(path), i6);
    }

    @Override // android.content.ContentProvider
    public final Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        String queryParameter = uri.getQueryParameter("command");
        if (TextUtils.isEmpty(queryParameter)) {
            c.c("ClientProvider", String.format(Locale.US, "query but command is null skip!! [%s]", uri));
            return null;
        }
        queryParameter.getClass();
        if (!queryParameter.equals("checkAndUpdateReuseDB")) {
            return null;
        }
        ((hh.a) f7655j.get(str)).c(this.f7656e, queryParameter, str, null);
        return dh.b.Y(this.f7656e).getReadableDatabase().query("reuse_files", null, "sourcekey = ?", new String[]{str}, null, null, null);
    }

    @Override // android.content.ContentProvider
    public final int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        return 0;
    }
}
