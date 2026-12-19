package com.samsung.android.honeyboard.plugins.board.wrapper;

import android.os.Bundle;
import android.view.View;
import com.samsung.android.honeyboard.plugins.annotations.Since;
import com.samsung.android.honeyboard.plugins.board.PluginSearchCallback;
import java.lang.reflect.Method;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public class PluginSearchCallbackWrapper implements PluginSearchCallback {
    private final Map<Method, Integer> mApiVersionMap = new HashMap();
    private final PluginSearchCallback mBase;

    public PluginSearchCallbackWrapper(PluginSearchCallback pluginSearchCallback) {
        this.mBase = pluginSearchCallback;
    }

    private int getSinceVersion(Method method) {
        Integer orDefault = this.mApiVersionMap.getOrDefault(method, 0);
        if (orDefault != null && orDefault.intValue() > 0) {
            return orDefault.intValue();
        }
        Since since = (Since) method.getDeclaredAnnotation(Since.class);
        if (since == null) {
            return -1;
        }
        this.mApiVersionMap.put(method, Integer.valueOf(since.value()));
        return since.value();
    }

    private boolean predicate(int i6) {
        return i6 <= this.mBase.getApiVersion();
    }

    @Override // com.samsung.android.honeyboard.plugins.board.PluginSearchCallback
    public int getApiVersion() {
        return this.mBase.getApiVersion();
    }

    @Override // com.samsung.android.honeyboard.plugins.board.PluginSearchCallback
    public void responseSearchKeywords(List<String> list, Bundle bundle) {
        this.mBase.responseSearchKeywords(list, bundle);
    }

    @Override // com.samsung.android.honeyboard.plugins.board.PluginSearchCallback
    public void responseSearchPreview(View view, Bundle bundle) {
        this.mBase.responseSearchPreview(view, bundle);
    }
}
