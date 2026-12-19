package com.honeyspace.common.reflection;

import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class ViewReflection extends AbstractBaseReflection {
    @Override // com.honeyspace.common.reflection.AbstractBaseReflection
    public String getBaseClassName() {
        return "android.view.View";
    }

    public final Object getViewRootImpl(Object obj) {
        Object objInvokeNormalMethod = invokeNormalMethod(obj, "getViewRootImpl");
        k.l(objInvokeNormalMethod, "invokeNormalMethod(view, \"getViewRootImpl\")");
        return objInvokeNormalMethod;
    }
}
