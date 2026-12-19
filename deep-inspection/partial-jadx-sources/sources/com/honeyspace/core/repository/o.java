package com.honeyspace.core.repository;

import android.content.Context;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.data.db.IconDB;
import com.honeyspace.sdk.database.DenyIconDataSource;
import com.honeyspace.sdk.database.entity.DenyIconData;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.samsung.android.gtscell.data.FieldName;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.List;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes.dex */
public final class o implements DenyIconDataSource, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final IconDB f6033e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineScope f6034h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final CoroutineDispatcher f6035i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Context f6036j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f6037k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public List f6038l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final Job f6039m;

    @Inject
    public o(IconDB iconDB, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, @ApplicationContext Context context) {
        gi.k.m(iconDB, "database");
        gi.k.m(coroutineScope, "scope");
        gi.k.m(coroutineDispatcher, "ioDispatcher");
        gi.k.m(context, "context");
        this.f6033e = iconDB;
        this.f6034h = coroutineScope;
        this.f6035i = coroutineDispatcher;
        this.f6036j = context;
        this.f6037k = "DenyIconDataSourceImpl";
        this.f6039m = BuildersKt__Builders_commonKt.launch$default(coroutineScope, coroutineDispatcher, null, new m(this, null), 2, null);
    }

    public final void a() {
        if (this.f6039m.isCompleted()) {
            return;
        }
        BuildersKt__BuildersKt.runBlocking$default(null, new n(this, null), 1, null);
    }

    @Override // com.honeyspace.sdk.database.DenyIconDataSource
    public final void addDenyListIconToDb(DenyIconData denyIconData) {
        gi.k.m(denyIconData, "denyIconData");
        a();
        List list = this.f6038l;
        if (list == null) {
            gi.k.Z(FieldName.ITEMS);
            throw null;
        }
        synchronized (list) {
            List list2 = this.f6038l;
            if (list2 == null) {
                gi.k.Z(FieldName.ITEMS);
                throw null;
            }
            list2.add(denyIconData);
        }
        BuildersKt__Builders_commonKt.launch$default(this.f6034h, this.f6035i, null, new k(this, denyIconData, null), 2, null);
    }

    @Override // com.honeyspace.sdk.database.DenyIconDataSource
    public final void clearDenyListIconDb() {
        a();
        List list = this.f6038l;
        if (list == null) {
            gi.k.Z(FieldName.ITEMS);
            throw null;
        }
        synchronized (list) {
            List list2 = this.f6038l;
            if (list2 == null) {
                gi.k.Z(FieldName.ITEMS);
                throw null;
            }
            list2.clear();
        }
        BuildersKt__Builders_commonKt.launch$default(this.f6034h, this.f6035i, null, new l(this, null), 2, null);
    }

    @Override // com.honeyspace.sdk.database.DenyIconDataSource
    public final DenyIconData getDenyIconData(String str) {
        DenyIconData denyIconData;
        gi.k.m(str, ExternalMethodEvent.COMPONENT_NAME);
        a();
        List list = this.f6038l;
        Object obj = null;
        if (list == null) {
            gi.k.Z(FieldName.ITEMS);
            throw null;
        }
        synchronized (list) {
            List list2 = this.f6038l;
            if (list2 == null) {
                gi.k.Z(FieldName.ITEMS);
                throw null;
            }
            for (Object obj2 : list2) {
                if (gi.k.d(((DenyIconData) obj2).getComponentName(), str)) {
                    obj = obj2;
                    break;
                }
            }
            denyIconData = (DenyIconData) obj;
        }
        return denyIconData;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f6037k;
    }
}
