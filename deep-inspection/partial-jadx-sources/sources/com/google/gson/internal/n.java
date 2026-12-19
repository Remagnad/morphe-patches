package com.google.gson.internal;

import java.lang.reflect.AccessibleObject;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
public final class n extends p {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Method f5747b;

    public n(Method method) {
        this.f5747b = method;
    }

    @Override // com.google.gson.internal.p
    public final boolean a(Object obj, AccessibleObject accessibleObject) {
        try {
            return ((Boolean) this.f5747b.invoke(accessibleObject, obj)).booleanValue();
        } catch (Exception e3) {
            throw new RuntimeException("Failed invoking canAccess", e3);
        }
    }
}
