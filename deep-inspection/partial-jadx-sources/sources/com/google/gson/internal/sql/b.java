package com.google.gson.internal.sql;

import com.google.gson.b0;
import java.sql.Date;
import java.sql.Timestamp;

/* JADX INFO: loaded from: classes.dex */
public abstract class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final boolean f5760a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final a f5761b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final a f5762c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final b0 f5763d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final b0 f5764e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final b0 f5765f;

    static {
        boolean z2;
        try {
            Class.forName("java.sql.Date");
            z2 = true;
        } catch (ClassNotFoundException unused) {
            z2 = false;
        }
        f5760a = z2;
        if (z2) {
            f5761b = new a(Date.class, 0);
            f5762c = new a(Timestamp.class, 1);
            f5763d = SqlDateTypeAdapter.f5753b;
            f5764e = SqlTimeTypeAdapter.f5755b;
            f5765f = SqlTimestampTypeAdapter.f5757b;
            return;
        }
        f5761b = null;
        f5762c = null;
        f5763d = null;
        f5764e = null;
        f5765f = null;
    }
}
