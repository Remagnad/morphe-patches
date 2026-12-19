package com.samsung.context.sdk.samsunganalytics.internal.sender.buffering;

import android.content.Context;
import com.samsung.context.sdk.samsunganalytics.Configuration;
import com.samsung.context.sdk.samsunganalytics.DBOpenHelper;
import com.samsung.context.sdk.samsunganalytics.internal.policy.Constants;
import com.samsung.context.sdk.samsunganalytics.internal.policy.PolicyUtils;
import com.samsung.context.sdk.samsunganalytics.internal.sender.LogType;
import com.samsung.context.sdk.samsunganalytics.internal.sender.SimpleLog;
import com.samsung.context.sdk.samsunganalytics.internal.sender.buffering.database.DbManager;
import com.samsung.context.sdk.samsunganalytics.internal.sender.buffering.queue.QueueManager;
import com.samsung.context.sdk.samsunganalytics.internal.util.Debug;
import com.samsung.context.sdk.samsunganalytics.internal.util.Preferences;
import com.samsung.context.sdk.samsunganalytics.internal.util.Utils;
import java.util.Iterator;
import java.util.List;
import java.util.Queue;

/* JADX INFO: loaded from: classes2.dex */
public class Manager {
    private static Manager instance;
    private DbManager dbManager;
    private QueueManager queueManager;
    private boolean useDatabase;

    private Manager(Context context, boolean z2) {
        if (z2) {
            this.dbManager = new DbManager(context);
        }
        this.queueManager = new QueueManager();
        this.useDatabase = z2;
    }

    public static Manager getInstance(Context context, Configuration configuration) {
        if (instance == null) {
            synchronized (Manager.class) {
                if (instance == null) {
                    if (PolicyUtils.getSenderType() == 0 && Preferences.getPreferences(context).getString(Constants.KEY_LOG_TYPE, "").equals(Constants.VALUE_LOG_TYPE_MIX)) {
                        DBOpenHelper dbOpenHelper = configuration.getDbOpenHelper();
                        if (dbOpenHelper != null) {
                            instance = new Manager(dbOpenHelper);
                        } else {
                            instance = new Manager(context, true);
                        }
                    } else {
                        instance = new Manager(context, false);
                    }
                }
            }
        }
        return instance;
    }

    private void mergeQueueToDb() {
        if (this.queueManager.getAll().isEmpty()) {
            return;
        }
        Iterator<SimpleLog> it = this.queueManager.getAll().iterator();
        while (it.hasNext()) {
            this.dbManager.insert(it.next());
        }
        this.queueManager.getAll().clear();
    }

    public void delete() {
        if (this.useDatabase) {
            this.dbManager.delete(Utils.getDaysAgo(5));
        }
    }

    public void disableDatabaseBuffering() {
        this.useDatabase = false;
    }

    public void enableDatabaseBuffering(Context context) {
        enableDatabaseBuffering(new DbManager(context));
    }

    public Queue<SimpleLog> get() {
        return get(0);
    }

    public long getDataSize() {
        return this.useDatabase ? this.dbManager.getDataSize() : this.queueManager.getDataSize();
    }

    public void insert(SimpleLog simpleLog) {
        if (this.useDatabase) {
            this.dbManager.insert(simpleLog);
        } else {
            this.queueManager.insert(simpleLog);
        }
    }

    public boolean isEmpty() {
        return this.useDatabase ? this.dbManager.isEmpty() : this.queueManager.isEmpty();
    }

    public boolean isEnabledDatabaseBuffering() {
        return this.useDatabase;
    }

    public void remove(String str) {
        if (this.useDatabase) {
            this.dbManager.delete(str);
        }
    }

    public void enableDatabaseBuffering(DbManager dbManager) {
        this.useDatabase = true;
        this.dbManager = dbManager;
        mergeQueueToDb();
    }

    public Queue<SimpleLog> get(int i6) {
        Queue<SimpleLog> all;
        if (this.useDatabase) {
            delete();
            all = i6 <= 0 ? this.dbManager.selectAll() : this.dbManager.selectSome(i6);
        } else {
            all = this.queueManager.getAll();
        }
        if (!all.isEmpty()) {
            StringBuilder sb2 = new StringBuilder("get log from ");
            sb2.append(this.useDatabase ? "Database " : "Queue ");
            sb2.append("(");
            sb2.append(all.size());
            sb2.append(")");
            Debug.LogENG(sb2.toString());
        }
        return all;
    }

    public void remove(List<String> list) {
        if (!list.isEmpty() && this.useDatabase) {
            this.dbManager.delete(list);
        }
    }

    public void insert(long j10, String str, LogType logType) {
        insert(new SimpleLog(j10, str, logType));
    }

    private Manager(DBOpenHelper dBOpenHelper) {
        this.dbManager = new DbManager(dBOpenHelper);
        this.queueManager = new QueueManager();
        this.useDatabase = true;
    }
}
