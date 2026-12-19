package com.honeyspace.ui.common.parser;

import android.database.sqlite.SQLiteDatabase;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class LegacyDbMigrator$stackedWidgetDb$2 extends k implements um.a {
    final /* synthetic */ LegacyDbMigrator this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public LegacyDbMigrator$stackedWidgetDb$2(LegacyDbMigrator legacyDbMigrator) {
        super(0);
        this.this$0 = legacyDbMigrator;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final SQLiteDatabase mo181invoke() {
        return SQLiteDatabase.openDatabase(this.this$0.context.getDatabasePath("stacked_widget.db").getPath(), null, 0);
    }
}
