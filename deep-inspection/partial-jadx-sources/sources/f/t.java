package f;

import android.content.ComponentName;
import android.content.Context;
import android.util.Log;
import android.util.Xml;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.util.Objects;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class t implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f10104e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Context f10105h;

    public /* synthetic */ t(Context context, int i6) {
        this.f10104e = i6;
        this.f10105h = context;
    }

    /* JADX WARN: Code duplicated, block: B:65:0x008b A[EXC_TOP_SPLITTER, PHI: r4
      0x008b: PHI (r4v3 java.lang.String) = (r4v0 java.lang.String), (r4v5 java.lang.String) binds: [B:34:0x0089, B:29:0x007f] A[DONT_GENERATE, DONT_INLINE], SYNTHETIC] */
    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f10104e;
        Context context = this.f10105h;
        switch (i6) {
            case 0:
                ComponentName componentName = new ComponentName(context, "androidx.appcompat.app.AppLocalesMetadataHolderService");
                if (context.getPackageManager().getComponentEnabledSetting(componentName) != 1) {
                    w.f10115l = context;
                    Object objB = w.b();
                    if (((u0.l) (objB != null ? new u0.j(new u0.l(v.a(objB))) : u0.j.f23486b).f23487a).f23488a.isEmpty()) {
                        String attributeValue = "";
                        try {
                            FileInputStream fileInputStreamOpenFileInput = context.openFileInput("androidx.appcompat.app.AppCompatDelegate.application_locales_record_file");
                            try {
                                try {
                                    XmlPullParser xmlPullParserNewPullParser = Xml.newPullParser();
                                    xmlPullParserNewPullParser.setInput(fileInputStreamOpenFileInput, "UTF-8");
                                    int depth = xmlPullParserNewPullParser.getDepth();
                                    while (true) {
                                        int next = xmlPullParserNewPullParser.next();
                                        if (next != 1 && (next != 3 || xmlPullParserNewPullParser.getDepth() > depth)) {
                                            if (next != 3 && next != 4 && xmlPullParserNewPullParser.getName().equals("locales")) {
                                                attributeValue = xmlPullParserNewPullParser.getAttributeValue(null, "application_locales");
                                            }
                                            break;
                                        }
                                    }
                                    if (fileInputStreamOpenFileInput != null) {
                                        try {
                                            fileInputStreamOpenFileInput.close();
                                            break;
                                        } catch (IOException unused) {
                                        }
                                    }
                                } catch (IOException | XmlPullParserException unused2) {
                                    Log.w("AppLocalesStorageHelper", "Reading app Locales : Unable to parse through file :androidx.appcompat.app.AppCompatDelegate.application_locales_record_file");
                                    if (fileInputStreamOpenFileInput != null) {
                                        fileInputStreamOpenFileInput.close();
                                    }
                                    break;
                                }
                                if (attributeValue.isEmpty()) {
                                    context.deleteFile("androidx.appcompat.app.AppCompatDelegate.application_locales_record_file");
                                } else {
                                    Log.d("AppLocalesStorageHelper", "Reading app Locales : Locales read from file: androidx.appcompat.app.AppCompatDelegate.application_locales_record_file , appLocales: ".concat(attributeValue));
                                }
                            } catch (Throwable th2) {
                                if (fileInputStreamOpenFileInput != null) {
                                    try {
                                        fileInputStreamOpenFileInput.close();
                                        break;
                                    } catch (IOException unused3) {
                                    }
                                }
                                throw th2;
                            }
                        } catch (FileNotFoundException unused4) {
                            Log.w("AppLocalesStorageHelper", "Reading app Locales : Locales record file not found: androidx.appcompat.app.AppCompatDelegate.application_locales_record_file");
                        }
                        u0.j jVarA = u0.j.a(attributeValue);
                        Objects.requireNonNull(jVarA);
                        Object objB2 = w.b();
                        if (objB2 != null) {
                            v.b(objB2, u.a(((u0.l) jVarA.f23487a).f23488a.toLanguageTags()));
                        }
                    }
                    context.getPackageManager().setComponentEnabledSetting(componentName, 1, 1);
                }
                w.f10113j = true;
                return;
            default:
                if (w.e(context) && !w.f10113j) {
                    w.f10110e.execute(new t(context, 0));
                    return;
                }
                return;
        }
    }
}
