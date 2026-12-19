package com.honeyspace.common.plugin;

import android.content.Context;
import android.content.SharedPreferences;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.jvm.internal.f;
import mm.d;
import um.c;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class HPlugInAutoBackup implements LogTag {
    public static final Companion Companion = new Companion(null);
    private static final int DATE_MILLIS = 86400000;
    private static final String ENABLED = "homeup_autobackup_enabled";
    private static final String FREQUENCY = "homeup_autobackup_frequency";
    private static final int FREQUENCY_DAY = 1;
    private static final int FREQUENCY_NONE = 0;
    private static final int FREQUENCY_WEEK = 2;
    private static final String LAST_BACKUP = "homeup_autobackup_last_date";
    private static final String PREFS_FILE_NAME = "com.sec.android.app.launcher.prefs";
    private c backupCallback;
    private boolean enabled;
    private int frequency;
    private String path;
    private final d sharedPreferences$delegate;
    private final String tag;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    @Inject
    public HPlugInAutoBackup(@ApplicationContext Context context) {
        k.m(context, "context");
        this.tag = "HPlugInAutoBackup";
        this.path = "/storage/emulated/0/Android/data/com.sec.android.app.launcher/files/.AutoBackup";
        this.sharedPreferences$delegate = k.G(new HPlugInAutoBackup$sharedPreferences$2(context));
        this.enabled = getSharedPreferences().getBoolean(ENABLED, false);
        this.frequency = getSharedPreferences().getInt(FREQUENCY, 0);
    }

    private final SharedPreferences getSharedPreferences() {
        return (SharedPreferences) this.sharedPreferences$delegate.getValue();
    }

    public final c getBackupCallback() {
        return this.backupCallback;
    }

    public final boolean getEnabled() {
        return this.enabled;
    }

    public final int getFrequency() {
        return this.frequency;
    }

    public final String getPath() {
        return this.path;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void run(String str, String str2) {
        k.m(str, "date");
        k.m(str2, "dateFormat");
        if (!this.enabled || this.frequency == 0 || this.backupCallback == null) {
            return;
        }
        try {
            Calendar calendar = Calendar.getInstance();
            SimpleDateFormat simpleDateFormat = new SimpleDateFormat(str2);
            String string = getSharedPreferences().getString(LAST_BACKUP, str);
            if (string != null && getSharedPreferences().contains(LAST_BACKUP)) {
                Date date = simpleDateFormat.parse(string);
                if (date == null) {
                    return;
                }
                long time = (calendar.getTime().getTime() - date.getTime()) / ((long) DATE_MILLIS);
                int i6 = this.frequency;
                if ((i6 != 1 || time < 1) && (i6 != 2 || time < 7)) {
                    return;
                }
                c cVar = this.backupCallback;
                if (cVar != null) {
                    cVar.invoke(this.path);
                }
                getSharedPreferences().edit().putString(LAST_BACKUP, str).apply();
                LogTagBuildersKt.info(this, "Backup finished : " + str + ", " + time);
                return;
            }
            getSharedPreferences().edit().putString(LAST_BACKUP, str).apply();
        } catch (Exception e3) {
            LogTagBuildersKt.warn(this, "while doing auto backup : " + e3);
        }
    }

    public final void save() {
        SharedPreferences.Editor editorEdit = getSharedPreferences().edit();
        editorEdit.putBoolean(ENABLED, this.enabled);
        editorEdit.putInt(FREQUENCY, this.frequency);
        editorEdit.apply();
    }

    public final void setBackupCallback(c cVar) {
        this.backupCallback = cVar;
    }

    public final void setEnabled(boolean z2) {
        this.enabled = z2;
    }

    public final void setFrequency(int i6) {
        this.frequency = i6;
    }

    public final void setPath(String str) {
        k.m(str, "<set-?>");
        this.path = str;
    }
}
